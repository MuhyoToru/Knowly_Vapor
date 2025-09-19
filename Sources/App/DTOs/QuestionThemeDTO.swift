import Vapor

public struct QuestionThemeDTO: Content {
    public var id: UUID
    public var name: String
    
    public init(
        id: UUID,
        name: String
    ) {
        self.id = id
        self.name = name
    }
    
    public func toModel() -> QuestionTheme {
        return QuestionTheme(id: self.id, name: self.name)
    }
}
