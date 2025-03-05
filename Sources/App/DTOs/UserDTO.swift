//
//  QuestionDTO 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct UserDTO: Content {
    var id: UUID?
    var username: String
    var email: String?
    var dateCreationAccount: Date
    var questionFavorites: [Question]?
    
//    let id : UUID
//    let username : String
//    let email : String?
//    let dateCreationAccount : Date?
//    let questionFavorites : [Question]?
    
    func toModel() -> User {
        return User(id: self.id, username: self.username, email: self.email ?? "No Email", password: "No Password", isDeleted: false, dateCreationAccount: Date.now)
    }
}
