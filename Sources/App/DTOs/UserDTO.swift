import Fluent
import Vapor

public struct UserDTO: Content {
    public var id: UUID
    public var username: String
    public var email: String
    public var dateCreationAccount: Date
    public var questionFavorites: [Question]
    public var numberQuestionsCreated: Int
    public var bestStreak: Int
    
    public init(
        id: UUID,
        username: String,
        email: String,
        dateCreationAccount: Date,
        questionFavorites: [Question],
        numberQuestionsCreated: Int,
        bestStreak: Int
    ) {
        self.id = id
        self.username = username
        self.email = email
        self.dateCreationAccount = dateCreationAccount
        self.questionFavorites = questionFavorites
        self.numberQuestionsCreated = numberQuestionsCreated
        self.bestStreak = bestStreak
    }
    
    public func toModel() -> User {
        return User(id: self.id, username: self.username, email: self.email, password: "No Password", isDeleted: false, dateCreationAccount: Date.now)
    }
}
