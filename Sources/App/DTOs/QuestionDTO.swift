//
//  QuestionDTO.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Fluent
import Vapor

struct QuestionDTO: Content {
    var id: UUID
    var statement: String
    var response: String
//    var numberFavorites: Int
    var creationDate: Date
//    var lastGoodResponse: Date?
    var isShared: Bool
//    var questionDifficulty: QuestionDifficulty
//    var questionTheme: QuestionTheme
//    var user: UserShortDTO
    
    func toModel() -> Question {
        return Question(id: self.id, statement: self.statement, response: self.response, creationDate: self.creationDate, isDeleted: false, isShared: self.isShared)
    }
}
