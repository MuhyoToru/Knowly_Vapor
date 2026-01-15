import Fluent
import Vapor

public struct UserShortDTO: Content {
    public var id: UUID
    public var username: String
    public var dateCreationAccount: Date
    
    public init(
        id: UUID,
        username: String,
        dateCreationAccount: Date
    ) {
        self.id = id
        self.username = username
        self.dateCreationAccount = dateCreationAccount
    }
    
    public func toModel() -> User {
        return User(
            id: self.id,
            username: self.username,
            email: "No Email",
            password: "No Password",
            isDeleted: false,
            dateCreationAccount: Date.now
        )
    }
}
