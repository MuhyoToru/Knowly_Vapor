import Fluent
import Vapor

struct UserDTO: Content {
    let id: UUID
    let username: String
    let email: String
    let dateCreationAccount: Date
    let questionFavorites: [Question]
    let numberQuestionsCreated: Int
    let bestStreak: Int
    
    func toModel() -> User {
        return User(id: self.id, username: self.username, email: self.email, password: "No Password", isDeleted: false, dateCreationAccount: Date.now)
    }
}
