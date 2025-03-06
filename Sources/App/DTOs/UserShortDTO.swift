//
//  UserShortDTO.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 06/03/2025.
//

import Fluent
import Vapor

struct UserShortDTO: Content {
    var id: UUID
    var username: String
    var dateCreationAccount: Date
    
    func toModel() -> User {
        return User(id: self.id, username: self.username, email: "No Email", password: "No Password", isDeleted: false, dateCreationAccount: Date.now)
    }
}
