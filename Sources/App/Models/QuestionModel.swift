//
//  QuestionModel.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Foundation
import Fluent

final class Question: Model, @unchecked Sendable {
    static let schema = "questions"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "statement")
    var statement: String
    
    @Field(key: "response")
    var response: String
    
    @Field(key: "creation_date")
    var creationDate: Date?
    
    @Field(key: "is_deleted")
    var isDeleted: Bool
    
    @Field(key: "is_shared")
    var isShared: Bool

    init() { }

    init(id: UUID? = nil, statement: String, response: String, creationDate: Date? = nil, isDeleted: Bool, isShared: Bool) {
        self.id = id
        self.statement = statement
        self.response = response
        self.creationDate = creationDate
        self.isDeleted = isDeleted
        self.isShared = isShared
    }
    
    func toDTO() -> QuestionDTO {
//        .init(
//            id: self.id,
//            title: self.$title.value
//        )
        return QuestionDTO(id: self.id, statement: self.statement, response: self.response, creationDate: self.creationDate ?? Date.now, isShared: self.isShared)
    }
}
