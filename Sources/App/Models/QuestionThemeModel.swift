import Vapor
import Fluent

final public class QuestionTheme: Model, Content, @unchecked Sendable {
    public static let schema = "question_themes"
    
    @ID(key: .id)
    public var id: UUID?

    @Field(key: "name")
    public var name: String

    public init() { }

    public init(
        id: UUID? = nil,
        name: String
    ) {
        self.id = id ?? UUID()
        self.name = name
    }
    
    public func toDTO() -> QuestionThemeDTO {
        return QuestionThemeDTO(
            id: self.id ?? UUID(),
            name: self.name
        )
    }
}
