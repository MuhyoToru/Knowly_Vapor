import Vapor

struct QuestionDifficultyDTO: Content {
    var id: UUID
    var name: String
    
    func toModel() -> QuestionDifficulty {
        return QuestionDifficulty(id: self.id, name: self.name)
    }
}
