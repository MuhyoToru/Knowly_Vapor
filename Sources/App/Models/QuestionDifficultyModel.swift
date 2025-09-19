import Vapor
import Fluent

final public class QuestionDifficulty: Model, Content, @unchecked Sendable {
    public static let schema = "question_difficultys"
    
    @ID(key: .id)
    public var id: UUID?

    @Field(key: "name")
    public var name: String
    
    @Field(key: "difficulty_order")
    public var difficultyOrder: Int

    public init() { }

    public init(
        id: UUID? = nil,
        name: String,
        difficultyOrder: Int
    ) {
        self.id = id ?? UUID()
        self.name = name
        self.difficultyOrder = difficultyOrder
    }
    
    public func toDTO() -> QuestionDifficultyDTO {
        return QuestionDifficultyDTO(
            id: self.id ?? UUID(),
            name: self.name,
            difficultyOrder: self.difficultyOrder
        )
    }
}
