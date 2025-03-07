//
//  UserController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct QuestionController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let questions = routes.grouped("questions")

        questions.get(use: self.index)
        questions.post(use: self.create)
        questions.group(":questionID") { question in
            question.delete(use: self.delete)
        }
    }

    @Sendable func index(req: Request) async throws -> [QuestionDTO] {
        let questions = try await Question.query(on: req.db).all()
        
        return try await withThrowingTaskGroup(of: QuestionDTO.self) { group in
            for question in questions {
                group.addTask {
                    return try await question.toDTO(on: req.db)
                }
            }
            
            var dtos: [QuestionDTO] = []
            for try await dto in group {
                dtos.append(dto)
            }
            return dtos
        }
    }

    @Sendable func create(req: Request) async throws -> QuestionDTO {
        let question = try req.content.decode(QuestionDTO.self).toModel()

        try await question.save(on: req.db)
        return try await question.toDTO(on: req.db)
    }

    @Sendable func delete(req: Request) async throws -> HTTPStatus {
        guard let question = try await Question.find(req.parameters.get("questionID"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await question.delete(on: req.db)
        return .noContent
    }
}
