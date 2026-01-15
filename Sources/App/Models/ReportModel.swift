import Fluent
import Vapor

final public class Report: Model, Content, @unchecked Sendable {
    public static let schema = "reports"
    
    @ID(key: .id)
    public var id: UUID?

    @Field(key: "more_details")
    public var moreDetails: String
    
    @Field(key: "creation_date")
    public var creationDate: Date

    public init() {}

    public init(
        id: UUID? = nil,
        moreDetails: String,
        creationDate: Date
    ) {
        self.id = id ?? UUID()
        self.moreDetails = moreDetails
        self.creationDate = creationDate
    }
}
