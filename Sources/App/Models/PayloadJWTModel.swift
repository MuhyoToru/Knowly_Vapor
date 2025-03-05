//
//  TokenSession.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Foundation
import Vapor
import JWT

struct UserPayload: Authenticatable, JWTPayload {
    // Token Data
    var userId: UUID
    var expiration: Date
    
    init(with user: User) throws {
        self.userId = try user.requireID()
        self.expiration = Date().addingTimeInterval(60 * 60 * 24 * 30)
    }
    
    func verify(using signer: JWTSigner) throws {
        if self.expiration < Date() {
            throw JWTError.invalidJWK
        }
    }
}
