//
//  TodoController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor
import JWT

struct UserController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let users = routes.grouped("users")

        users.get(use: self.index)
        users.post(use: self.create)
        users.post("login", use : self.login)
        
        let protectedRoutes = users.grouped(JWTMiddleware())
        protectedRoutes.get("profile", use: self.profile)
        protectedRoutes.get(":userID", use: self.delete)
        protectedRoutes.post("updateInfos", use: self.updateInfos)
        protectedRoutes.post("updatePassword", use: self.updatePassword)
        protectedRoutes.post("addQuestionFav", ":questionID", use: self.addQuestionFav)
    }

    @Sendable func index(req: Request) async throws -> [UserShortDTO] {
        let unfilteredUserArray = try await User.query(on: req.db).all()
        var filteredUserArray : [UserShortDTO] = []
        
        for user in unfilteredUserArray {
            if user.isDeleted == false {
                filteredUserArray.append(user.toShortDTO())
            }
        }
        
        return filteredUserArray
    }

    @Sendable func create(req: Request) async throws -> HTTPStatus {
        let user = try req.content.decode(User.self)

        user.password = try Bcrypt.hash(user.password)
        user.isDeleted = false
        user.dateCreationAccount = Date.now
        
        try await user.save(on: req.db)
        return .accepted
    }

    @Sendable func delete(req: Request) async throws -> HTTPStatus {
        guard let user = try await User.find(req.parameters.get("userID"), on: req.db) else {
            throw Abort(.notFound)
        }
        
        user.isDeleted = true
        
        try await user.save(on: req.db)
        return .noContent
    }
    
    @Sendable func profile(req: Request) async throws -> UserDTO {
        let payload = try req.auth.require(UserPayload.self)
        
        guard let user = try await User.find(payload.userId, on : req.db) else {
            throw Abort(.notFound)
        }
        
        return user.toDTO()
    }
    
    @Sendable func login(req: Request) async throws -> String {
        let userData = try req.content.decode(LoginRequest.self)
        
        guard let user = try await User.query(on: req.db).filter(\.$email == userData.email).first() else {
            throw Abort(.unauthorized, reason: "User doesn't exist")
        }
        
        guard try Bcrypt.verify(userData.password, created: user.password) else {
            throw Abort(.unauthorized, reason: "Wrong Password")
        }
        
        guard let secretKey = Environment.get("SECRET_KEY") else {
            fatalError("No SECRET_KEY environment variable set")
        }
        
        let payload = try UserPayload(with: user)
        let signer = JWTSigner.hs256(key: secretKey)
        let token = try signer.sign(payload)
        return token
    }
    
    @Sendable func updateInfos(req: Request) async throws -> HTTPStatus {
        let newUser = try req.content.decode(User.self)
        
        let payload = try req.auth.require(UserPayload.self)
        
        guard let user = try await User.find(payload.userId, on : req.db) else {
            throw Abort(.notFound)
        }
        
        user.username = newUser.username
        user.email = newUser.email
        
        try await user.save(on: req.db)
        return .accepted
    }
    
    @Sendable func updatePassword(req: Request) async throws -> HTTPStatus {
        let payload = try req.auth.require(UserPayload.self)
        
        guard let user = try await User.find(payload.userId, on : req.db) else {
            throw Abort(.notFound)
        }
        
        user.password = try Bcrypt.hash(user.password)
        
        try await user.save(on: req.db)
        return .accepted
    }
    
    @Sendable func addQuestionFav(req: Request) async throws -> HTTPStatus {
        guard let question = try await Question.find(req.parameters.get("questionID"), on: req.db) else {
            throw Abort(.notFound)
        }
        
        let payload = try req.auth.require(UserPayload.self)
        
        guard let user = try await User.find(payload.userId, on : req.db) else {
            throw Abort(.notFound)
        }
        
        guard let idUser = user.id else {
            throw Abort(.notFound)
        }
        
        guard let idQuestion = question.id else {
            throw Abort(.notFound)
        }
        
        let questionFavorite = QuestionFavorite(idUser: idUser, idQuestion: idQuestion)
        
        try await questionFavorite.save(on: req.db)
        return .accepted
    }
}
