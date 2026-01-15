import Fluent
import Vapor
import SQLKit

struct QuestionController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let questions = routes.grouped("questions")

        let protectedRoutes = questions.grouped(JWTMiddleware())

        protectedRoutes.get("communityQuestions", use: self.getCommunityQuestions)
        protectedRoutes.get("communityQuestions/filter", use: self.getCommunityQuestionsFiltered)
        protectedRoutes.get("favQuestions", use: self.getFavQuestions)
        protectedRoutes.get("userQuestions", use: self.getUserQuestions)
        protectedRoutes.get("todayQuestions", use: self.getTodayQuestions)
        protectedRoutes.post(use: self.create)
        protectedRoutes.post("updateStreak",":addOrSubstract", use: self.updateStreak)
        protectedRoutes.post("update", use: self.update)
        protectedRoutes.post("addToFav", ":questionID", use: self.addToFav)
        protectedRoutes.post("removeToFav", ":questionID", use: self.removeToFav)
        protectedRoutes.post("delete", ":questionID", use: self.delete)
    }

    @Sendable func getCommunityQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)

        if let sql = req.db as? SQLDatabase {
            let questions = try await sql.raw("""
                SELECT questions.*
                FROM questions
                LEFT JOIN question_favorites ON questions.id = question_favorites.id_question AND question_favorites.id_user = \(bind: idUser)
                WHERE questions.id_user != \(bind: idUser) AND question_favorites.id_question IS NULL
            """).all(decodingFluent: Question.self)

            return try await withThrowingTaskGroup(of: QuestionDTO.self) { group in
                for question in questions {
                    group.addTask {
                        return try await question.toDTO(on: req.db)
                    }
                }

                var dtos: [QuestionDTO] = []
                for try await dto in group {
                    dtos.append(dto)
                }

                return dtos
            }
        }

        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }

    @Sendable func getCommunityQuestionsFiltered(req: Request) async throws -> [QuestionDTO] {
        let questions = try await getCommunityQuestions(req: req)
        
        let filteredQuestions = questions
        
        return filteredQuestions
    }

    @Sendable func getFavQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)

        if let sql = req.db as? SQLDatabase {
            let rows = try await sql.raw("""
                SELECT questions.*, 
                       question_favorites.next_response_date, 
                       question_favorites.streak
                FROM questions
                JOIN question_favorites ON questions.id = question_favorites.id_question
                WHERE question_favorites.id_user = \(bind: idUser) AND questions.is_deleted = 0
            """).all()

            return try await withThrowingTaskGroup(of: QuestionDTO.self) { group in
                for row in rows {
                    group.addTask {
                        let question = try row.decode(fluentModel: Question.self)
                        let nextResponseDate: Date? = try row.decode(column: "next_response_date", as: Date?.self)
                        let streak: Int? = try row.decode(column: "streak", as: Int?.self)

                        var questionDTO = try await question.toDTO(on: req.db)
                        questionDTO.nextResponseDate = nextResponseDate
                        questionDTO.streak = streak
                        return questionDTO
                    }
                }

                var dtos: [QuestionDTO] = []
                for try await dto in group {
                    dtos.append(dto)
                }
                return dtos
            }
        }

        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }


    @Sendable func getUserQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)

        if let sql = req.db as? SQLDatabase {
            let questions = try await sql.raw("""
                SELECT * FROM questions
                WHERE id_user = \(bind: idUser) AND is_deleted = 0
            """).all(decodingFluent: Question.self)

            return try await withThrowingTaskGroup(of: QuestionDTO.self) { group in
                for question in questions {
                    group.addTask {
                        return try await question.toDTO(on: req.db)
                    }
                }

                var dtos: [QuestionDTO] = []
                for try await dto in group {
                    dtos.append(dto)
                }
                return dtos
            }
        }

        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }

    @Sendable func getTodayQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)

        if let sql = req.db as? SQLDatabase {
            var calendar = Calendar.current
            calendar.timeZone = TimeZone(identifier: "Europe/Paris")!

            let offset = calendar.timeZone.secondsFromGMT(for: Date())
            let today = calendar.startOfDay(for: Date()).addingTimeInterval(TimeInterval(offset))

            let rows = try await sql.raw("""
                SELECT questions.*, 
                       question_favorites.next_response_date, 
                       question_favorites.streak
                FROM questions
                JOIN question_favorites ON questions.id = question_favorites.id_question
                WHERE question_favorites.id_user = \(bind: idUser) AND questions.is_deleted = 0
            """).all()

            return try await withThrowingTaskGroup(of: QuestionDTO?.self) { group in
                for row in rows {
                    group.addTask {
                        let question = try row.decode(fluentModel: Question.self)
                        let nextResponseDate: Date? = try row.decode(column: "next_response_date", as: Date?.self)
                        let streak: Int? = try row.decode(column: "streak", as: Int?.self)

                        guard let nextResponseDate = nextResponseDate, let streak = streak else {
                            return nil
                        }

                        if nextResponseDate <= today {
                            var questionDTO = try await question.toDTO(on: req.db)
                            questionDTO.nextResponseDate = nextResponseDate
                            questionDTO.streak = streak
                            return questionDTO
                        }

                        return nil
                    }
                }

                var dtos: [QuestionDTO] = []

                for try await dto in group {
                    if let dto = dto {
                        dtos.append(dto)
                    }
                }

                return dtos
            }
        }

        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }

    @Sendable func create(req: Request) async throws -> QuestionDTO {
        let question = try req.content.decode(QuestionDTO.self).toModel()

        try await question.save(on: req.db)

        print("Question creates to Fav successfully")

        return try await question.toDTO(on: req.db)
    }

    @Sendable func addToFav(req: Request) async throws -> HTTPStatus {
        guard let question = try await Question.find(req.parameters.get("questionID"), on: req.db), let idQuestion = question.id else {
            throw Abort(.notFound, reason: "Question not found")
        }

        let payload = try req.auth.require(UserPayload.self)

        guard let user = try await User.find(payload.userId, on : req.db), let idUser = user.id else {
            throw Abort(.notFound, reason: "User not found")
        }

        let questionFavorite = QuestionFavorite(idUser: idUser, idQuestion: idQuestion)

        try await questionFavorite.save(on: req.db)

        print("Question added to Fav successfully")

        return .accepted
    }

    @Sendable func removeToFav(req: Request) async throws -> HTTPStatus {
        guard let question = try await Question.find(req.parameters.get("questionID"), on: req.db), let idQuestion = question.id else {
            throw Abort(.notFound, reason: "Question not found")
        }

        let payload = try req.auth.require(UserPayload.self)


        guard let user = try await User.find(payload.userId, on : req.db), let idUser = user.id else {
            throw Abort(.notFound, reason: "User not found")
        }

        guard let questionFavorite = try await QuestionFavorite.query(on: req.db)
            .filter(\.$idUser == idUser)
            .filter(\.$idQuestion == idQuestion)
            .first() else {
            throw Abort(.notFound, reason: "Favorite not found for this user and question")
        }

        try await questionFavorite.delete(on: req.db)

        print("Question removed to Fav successfully")

        return .accepted
    }

    @Sendable func delete(req: Request) async throws -> HTTPStatus {
        guard let question = try await Question.find(req.parameters.get("questionID"), on: req.db) else {
            throw Abort(.notFound)
        }

        let questionUpdate = question

        questionUpdate.isDeleted = true

        try await questionUpdate.save(on: req.db)

        print("Question deleted successfully")

        return .noContent
    }

    @Sendable func updateStreak(req: Request) async throws -> HTTPStatus {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)

        guard let addOrSubstract = req.parameters.get("addOrSubstract" as String) else {
            throw Abort(.notFound, reason: "addOrSubstract parameter is required")
        }

        let questionDTO = try req.content.decode(QuestionDTO.self)

        guard let questionFavoriteToUpdate = try await QuestionFavorite.query(on: req.db)
            .filter(\.$idQuestion == questionDTO.id)
            .filter(\.$idUser == idUser)
            .first()
        else {
            throw Abort(.notFound, reason: "QuestionFavorite not found")
        }

        let dayTimeInterval = 60 * 60 * 24

        if addOrSubstract == "add" {
            questionFavoriteToUpdate.streak += 1
            questionFavoriteToUpdate.nextResponseDate = Date().addingTimeInterval(TimeInterval(dayTimeInterval * (questionFavoriteToUpdate.streak + 1)))
            if questionFavoriteToUpdate.bestStreak <= questionFavoriteToUpdate.streak {
                questionFavoriteToUpdate.bestStreak = questionFavoriteToUpdate.streak
            }
        } else if addOrSubstract == "substract" {
            questionFavoriteToUpdate.streak = 0
            questionFavoriteToUpdate.nextResponseDate = Date().addingTimeInterval(TimeInterval(dayTimeInterval))
        }

        try await questionFavoriteToUpdate.save(on: req.db)

        print("Streak updated successfully")

        return .ok
    }

    @Sendable func update(req: Request) async throws -> HTTPStatus {
        let question = try req.content.decode(QuestionDTO.self).toModel()

        guard let questionToUpdate = try await Question.find(question.id, on: req.db) else {
            throw Abort(.notFound)
        }

        print(question)
        print(questionToUpdate)

        questionToUpdate.idQuestionDifficulty = question.idQuestionDifficulty
        questionToUpdate.idQuestionTheme = question.idQuestionTheme
        questionToUpdate.isShared = question.isShared
        questionToUpdate.response = question.response
        questionToUpdate.statement = question.statement

        try await questionToUpdate.save(on: req.db)

        print("Question updated successfully")

        return .ok
    }
}
