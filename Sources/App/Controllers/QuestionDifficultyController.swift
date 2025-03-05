//
//  QuestionThemeController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct QuestionDifficultyController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let questionDifficultys = routes.grouped("questionDifficultys")

        questionDifficultys.get(use: self.index)
        questionDifficultys.post(use: self.create)
        questionDifficultys.group(":questionDifficultyID") { questionDifficulty in
            questionDifficulty.delete(use: self.delete)
        }
    }

    @Sendable
    func index(req: Request) async throws -> [QuestionDifficulty] {
        try await QuestionDifficulty.query(on: req.db).all()//.map { $0.toDTO() }
    }

    @Sendable
    func create(req: Request) async throws -> QuestionDifficulty {
        let questionDifficulty = try req.content.decode(QuestionDifficulty.self)//.toModel()

        try await questionDifficulty.save(on: req.db)
        return questionDifficulty//.toDTO()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        guard let questionDifficulty = try await QuestionDifficulty.find(req.parameters.get("questionDifficultyID"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await questionDifficulty.delete(on: req.db)
        return .noContent
    }
}
