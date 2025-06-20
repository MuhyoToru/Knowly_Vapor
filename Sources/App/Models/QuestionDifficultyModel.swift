import Vapor
import Fluent

final class QuestionDifficulty: Model, Content, @unchecked Sendable {
    static let schema = "question_difficultys"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String

    init() { }

    init(id: UUID? = nil, name: String) {
        self.id = id ?? UUID()
        self.name = name
    }
    
    func toDTO() -> QuestionDifficultyDTO {
        return QuestionDifficultyDTO(
            id: self.id ?? UUID(),
            name: self.name
        )
    }
}
