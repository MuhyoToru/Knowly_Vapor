import Vapor
import Fluent

final class QuestionFavorite: Model, Content, @unchecked Sendable {
    static let schema = "question_favorites"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "streak")
    var streak: Int
    
    @Field(key: "bestStreak")
    var bestStreak: Int
    
    @Field(key: "next_response_date")
    var nextResponseDate: Date
    
    @Field(key: "id_user")
    var idUser: UUID
    
    @Field(key: "id_question")
    var idQuestion: UUID

    init() { }

    init(id: UUID? = nil, idUser: UUID, idQuestion: UUID) {
        self.id = id
        self.streak = 0
        self.bestStreak = self.streak
        self.nextResponseDate = Date.now
        self.idUser = idUser
        self.idQuestion = idQuestion
    }
}
