//
//  ReportModel.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Fluent
import Vapor

final class Report: Model, Content, @unchecked Sendable {
    static let schema = "reports"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "more_details")
    var moreDetails: String
    
    @Field(key: "creation_date")
    var creationDate: Date

    init() { }

    init(id: UUID? = nil, moreDetails: String, creationDate: Date) {
        self.id = id ?? UUID()
        self.moreDetails = moreDetails
        self.creationDate = creationDate
    }
}
