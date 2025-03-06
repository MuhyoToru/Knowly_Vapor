//
//  JWTMiddleware.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//

import Vapor
import JWT

final class JWTMiddleware: Middleware {
    func respond(to request: Request, chainingTo next: any Responder) -> EventLoopFuture<Response> {
        guard let token = request.headers["Authorization"].first?.split(separator: " ").last else {
            return request.eventLoop.future(error: Abort(.unauthorized, reason : "Missing Token"))
        }
        
        guard let secretKey = Environment.get("SECRET_KEY") else {
            fatalError("No SECRET_KEY environment variable set")
        }
        
        let signer = JWTSigner.hs256(key: secretKey)
        let payload : UserPayload
        
        do {
            payload = try signer.verify(String(token), as : UserPayload.self)
        } catch {
            return request.eventLoop.future(error: Abort(.unauthorized, reason : "Invalid Token"))
        }
        
        request.auth.login(payload)
        
        return next.respond(to: request)
    }
}
