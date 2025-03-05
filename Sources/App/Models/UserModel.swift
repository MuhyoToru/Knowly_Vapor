//
//  Question.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Foundation
import Fluent

final class User: Model, @unchecked Sendable {
    static let schema = "users"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "username")
    var username: String
    
    @Field(key: "email")
    var email: String
    
    @Field(key: "password")
    var password: String
    
    @Field(key: "is_deleted")
    var isDeleted: Bool?
    
    @Field(key: "date_creation_account")
    var dateCreationAccount: Date?

    init() { }

    init(id: UUID? = nil, username: String, email: String, password: String, isDeleted: Bool? = false, dateCreationAccount: Date? = Date.now) {
        self.id = id
        self.username = username
        self.email = email
        self.password = password
        self.isDeleted = isDeleted
        self.dateCreationAccount = dateCreationAccount
    }
    
    func toDTO() -> UserDTO {
//        .init(
//            id: self.id,
//            title: self.$title.value
//        )
        return UserDTO(id: self.id, username: self.username, email: self.email, dateCreationAccount: self.dateCreationAccount ?? Date.now, questionFavorites: [])
    }
}
