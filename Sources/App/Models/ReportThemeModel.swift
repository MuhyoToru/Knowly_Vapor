import Vapor
import Fluent

final public class ReportTheme: Model, Content, @unchecked Sendable {
    public static let schema = "report_themes"
    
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
}
