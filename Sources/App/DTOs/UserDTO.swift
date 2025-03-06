//
//  QuestionDTO 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct UserDTO: Content {
    var id: UUID
    var username: String
    var email: String
    var dateCreationAccount: Date
    var questionFavorites: [Question]
    
    func toModel() -> User {
        return User(id: self.id, username: self.username, email: self.email, password: "No Password", isDeleted: false, dateCreationAccount: Date.now)
    }
}
