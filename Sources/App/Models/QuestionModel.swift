import Fluent
import Vapor

final public class Question: Model, @unchecked Sendable {
    public static let schema = "questions"
    
    @ID(key: .id)
    public var id: UUID?
    
    @Field(key: "statement")
    public var statement: String
    
    @Field(key: "response")
    public var response: String
    
    @Field(key: "creation_date")
    public var creationDate: Date?
    
    @Field(key: "is_deleted")
    public var isDeleted: Bool
    
    @Field(key: "is_shared")
    public var isShared: Bool
    
    @Field(key: "id_user")
    public var idUser: UUID
    
    @Field(key: "id_question_difficulty")
    public var idQuestionDifficulty: UUID
    
    @Field(key: "id_question_theme")
    public var idQuestionTheme: UUID
    
    public init() {}
    
    public init(
        id: UUID? = nil,
        statement: String,
        response: String,
        creationDate: Date? = nil,
        isDeleted: Bool,
        isShared: Bool,
        idUser : UUID,
        idQuestionDifficulty: UUID,
        idQuestionTheme: UUID
    ) {
        self.id = id ?? UUID()
        self.statement = statement
        self.response = response
        self.creationDate = creationDate
        self.isDeleted = isDeleted
        self.isShared = isShared
        self.idUser = idUser
        self.idQuestionDifficulty = idQuestionDifficulty
        self.idQuestionTheme = idQuestionTheme
    }
    
    public func toDTO(on db: Database) async throws -> QuestionDTO {
        let questionDifficulty = try await QuestionDifficulty.find(self.idQuestionDifficulty, on: db)
        let questionTheme = try await QuestionTheme.find(self.idQuestionTheme, on: db)
        let user = try await User.find(self.idUser, on: db)
        let numberFavorites = try await QuestionFavorite.query(on: db).filter(\.$idQuestion == self.id ?? UUID()).count()

        guard let questionDifficulty = questionDifficulty, let questionTheme = questionTheme, let user = user else {
            throw Abort(.notFound, reason: "Relations non trouvées")
        }
        
        return QuestionDTO(
            id: self.id ?? UUID(),
            statement: self.statement,
            response: self.response,
            numberFavorites: numberFavorites,
            creationDate: self.creationDate ?? Date(),
            nextResponseDate: nil,
            streak: nil,
            isShared: self.isShared,
            questionDifficulty: questionDifficulty.toDTO(),
            questionTheme: questionTheme.toDTO(),
            user: user.toShortDTO()
        )
    }
}
