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
    
//    @Field(key: "id_user")
//    var idUser: UUID
//    
//    @Field(key: "id_question_difficulty")
//    var idQuestionDifficulty: UUID
//    
//    @Field(key: "id_question_theme")
//    var idQuestionTheme: UUID

    init() { }

    init(id: UUID? = nil, statement: String, response: String, creationDate: Date? = nil, isDeleted: Bool, isShared: Bool) {
        self.id = id ?? UUID()
        self.statement = statement
        self.response = response
        self.creationDate = creationDate
        self.isDeleted = isDeleted
        self.isShared = isShared
    }
    
    func toDTO() -> QuestionDTO {
        return QuestionDTO(id: self.id ?? UUID(), statement: self.statement, response: self.response, creationDate: self.creationDate ?? Date.now, isShared: self.isShared)
    }
}
