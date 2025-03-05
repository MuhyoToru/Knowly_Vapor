//
//  JSONMiddleware.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Vapor

struct JSONMiddleware : AsyncMiddleware {
    func respond(to request: Request, chainingTo next: AsyncResponder) async throws -> Response {
        
        guard request.headers.contentType?.description == "application/json" else {
            throw Abort(.unauthorized, reason: "Content-Type must be JSON")
        }
        
        return try await next.respond(to: request)
    }
}