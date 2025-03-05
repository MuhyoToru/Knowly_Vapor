//
//  ReportThemeController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct QuestionThemeController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let questionThemes = routes.grouped("questionThemes")

        questionThemes.get(use: self.index)
        questionThemes.post(use: self.create)
        questionThemes.group(":questionThemeID") { questionTheme in
            questionTheme.delete(use: self.delete)
        }
    }

    @Sendable
    func index(req: Request) async throws -> [QuestionTheme] {
        try await QuestionTheme.query(on: req.db).all()//.map { $0.toDTO() }
    }

    @Sendable
    func create(req: Request) async throws -> QuestionTheme {
        let questionTheme = try req.content.decode(QuestionTheme.self)//.toModel()

        try await questionTheme.save(on: req.db)
        return questionTheme//.toDTO()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        guard let questionTheme = try await QuestionTheme.find(req.parameters.get("questionThemeID"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await questionTheme.delete(on: req.db)
        return .noContent
    }
}
