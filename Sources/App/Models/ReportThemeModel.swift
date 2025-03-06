//
//  Question.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Vapor
import Fluent

final class ReportTheme: Model, Content, @unchecked Sendable {
    static let schema = "report_themes"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String

    init() { }

    init(id: UUID? = nil, name: String) {
        self.id = id ?? UUID()
        self.name = name
    }
}
