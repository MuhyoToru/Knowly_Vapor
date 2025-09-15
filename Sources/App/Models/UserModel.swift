import Foundation
import Fluent

final class User: Model, @unchecked Sendable {
    static let schema = "users"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "username")
    var username: String
    
    @Field(key: "email")
    var email: String
    
    @Field(key: "password")
    var password: String
    
    @Field(key: "is_deleted")
    var isDeleted: Bool?
    
    @Field(key: "date_creation_account")
    var dateCreationAccount: Date?

    init() { }

    init(id: UUID? = nil, username: String, email: String, password: String, isDeleted: Bool, dateCreationAccount: Date) {
        self.id = id ?? UUID()
        self.username = username
        self.email = email
        self.password = password
        self.isDeleted = isDeleted
        self.dateCreationAccount = dateCreationAccount
    }
    
    func toDTO(on db: Database) async throws -> UserDTO {
        let numberQuestionsCreated = try await Question.query(on: db).filter(\.$idUser == self.id ?? UUID()).count()
        let QuestionFavoriteWithBestStreak = try await QuestionFavorite.query(on: db).filter(\.$idUser == self.id ?? UUID()).sort(\.$bestStreak, .descending).first()
        
        return UserDTO(
            id: self.id ?? UUID(),
            username: self.username,
            email: self.email,
            dateCreationAccount: self.dateCreationAccount ?? Date.now,
            questionFavorites: [],
            numberQuestionsCreated: numberQuestionsCreated,
            bestStreak: QuestionFavoriteWithBestStreak?.bestStreak ?? 0
        )
    }
    
    func toShortDTO() -> UserShortDTO {
        return UserShortDTO(
            id: self.id ?? UUID(),
            username: self.username,
            dateCreationAccount: self.dateCreationAccount ?? Date.now
        )
    }
}
