import Vapor

public struct QuestionDifficultyDTO: Content {
    public var id: UUID
    public var name: String
    public var difficultyOrder: Int
    
    public init(
        id: UUID,
        name: String,
        difficultyOrder: Int
    ) {
        self.id = id
        self.name = name
        self.difficultyOrder = difficultyOrder
    }
    
    public func toModel() -> QuestionDifficulty {
        return QuestionDifficulty(
            id: self.id,
            name: self.name,
            difficultyOrder: self.difficultyOrder
        )
    }
}
