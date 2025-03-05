//
//  LoginRequestModel.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Vapor

struct LoginRequest: Content {
    let email: String
    let password: String
}
