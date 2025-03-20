//
//  UserController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor
import SQLKit

struct QuestionController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let questions = routes.grouped("questions")

        let protectedRoutes = questions.grouped(JWTMiddleware())
        
        protectedRoutes.get("communityQuestions", use: self.getCommunityQuestions)
        protectedRoutes.get("favQuestions", use: self.getFavQuestions)
        protectedRoutes.get("userQuestions", use: self.getUserQuestions)
        protectedRoutes.post(use: self.create)
        protectedRoutes.group(":questionID") { question in
            question.delete(use: self.delete)
        }
    }
    
    @Sendable func getCommunityQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)
        
        // Vérification si la base de données est de type SQLDatabase
        if let sql = req.db as? SQLDatabase {
            // Requête SQL brute pour récupérer les questions qui ne sont pas de l'utilisateur
            let questions = try await sql.raw("""
                SELECT * FROM questions
                WHERE id_user != UNHEX(REPLACE(\(bind: idUser), '-', ''))
            """).all(decodingFluent: Question.self)
            
            // Transformer les questions récupérées en DTO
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
        
        // Si la base de données n'est pas un SQLDatabase, on peut lancer une erreur ou gérer autrement
        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }

    
    @Sendable func getFavQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)
        
        // Vérification si la base de données est de type SQLDatabase
        if let sql = req.db as? SQLDatabase {
            // Requête SQL brute pour récupérer les questions mises en favoris par l'utilisateur
            let questions = try await sql.raw("""
                SELECT questions.* 
                FROM questions
                JOIN question_favorites ON questions.id = question_favorites.id_question
                WHERE question_favorites.id_user = UNHEX(REPLACE(\(bind: idUser), '-', ''))
            """).all(decodingFluent: Question.self)
            
            // Transformer les questions récupérées en DTO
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
        
        // Si la base de données n'est pas un SQLDatabase, on peut lancer une erreur ou gérer autrement
        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }
    
    @Sendable func getUserQuestions(req: Request) async throws -> [QuestionDTO] {
        let idUser = try await DecodeRequest().getIdFromJWT(req: req)
        
        // Vérification si la base de données est de type SQLDatabase
        if let sql = req.db as? SQLDatabase {
            // Requête SQL brute pour récupérer les questions qui ne sont pas de l'utilisateur
            let questions = try await sql.raw("""
                SELECT * FROM questions
                WHERE id_user = UNHEX(REPLACE(\(bind: idUser), '-', ''))
            """).all(decodingFluent: Question.self)
            
            // Transformer les questions récupérées en DTO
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
        
        // Si la base de données n'est pas un SQLDatabase, on peut lancer une erreur ou gérer autrement
        throw Abort(.internalServerError, reason: "La base de données n'est pas un SQLDatabase")
    }

    @Sendable func create(req: Request) async throws -> QuestionDTO {
        let question = try req.content.decode(QuestionDTO.self).toModel()

        try await question.save(on: req.db)
        return try await question.toDTO(on: req.db)
    }

    @Sendable func delete(req: Request) async throws -> HTTPStatus {
        guard let question = try await Question.find(req.parameters.get("questionID"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await question.delete(on: req.db)
        return .noContent
    }
}
