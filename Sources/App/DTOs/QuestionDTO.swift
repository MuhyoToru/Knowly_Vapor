import Vapor

public struct QuestionDTO: Content {
    public var id: UUID
    public var statement: String
    public var response: String
    public var numberFavorites: Int
    public var creationDate: Date
    public var nextResponseDate: Date?
    public var streak: Int?
    public var isShared: Bool
    public var questionDifficulty: QuestionDifficultyDTO
    public var questionTheme: QuestionThemeDTO
    public var user: UserShortDTO
    
    public func toModel() -> Question {
        return Question(
            id: self.id,
            statement: self.statement,
            response: self.response,
            creationDate: self.creationDate,
            isDeleted: false,
            isShared: self.isShared,
            idUser: self.user.id,
            idQuestionDifficulty: self.questionDifficulty.id,
            idQuestionTheme: self.questionTheme.id)
    }
}
