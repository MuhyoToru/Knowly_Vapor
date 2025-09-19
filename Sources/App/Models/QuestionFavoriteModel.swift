import Vapor
import Fluent

final public class QuestionFavorite: Model, Content, @unchecked Sendable {
    public static let schema = "question_favorites"
    
    @ID(key: .id)
    public var id: UUID?

    @Field(key: "streak")
    public var streak: Int
    
    @Field(key: "bestStreak")
    public var bestStreak: Int
    
    @Field(key: "next_response_date")
    public var nextResponseDate: Date
    
    @Field(key: "id_user")
    public var idUser: UUID
    
    @Field(key: "id_question")
    public var idQuestion: UUID

    public init() {}

    public init(
        id: UUID? = nil,
        idUser: UUID,
        idQuestion: UUID
    ) {
        self.id = id
        self.streak = 0
        self.bestStreak = self.streak
        self.nextResponseDate = Date.now
        self.idUser = idUser
        self.idQuestion = idQuestion
    }
}
