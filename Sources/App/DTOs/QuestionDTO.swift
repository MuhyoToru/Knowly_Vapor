//
//  QuestionDTO.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Fluent
import Vapor

struct QuestionDTO: Content {
    var id: UUID?
    var statement: String
    var response: String
//    var numberFavorites: Int
    var creationDate: Date
//    var lastGoodResponse: Date?
    var isShared: Bool
    
//    let id : UUID?
//    let statement : String
//    let response : String
//    let numberFavorites : Int
//    let creationDate : Date
//    let lastGoodResponse : Date?
//    let isShared : Bool?
//    let questionDifficulty : QuestionDifficulty
//    let questionTheme : QuestionTheme
//    let user : User
    
    func toModel() -> Question {
        return Question(id: self.id, statement: self.statement, response: self.response, creationDate: self.creationDate, isDeleted: false, isShared: self.isShared)
    }
}
