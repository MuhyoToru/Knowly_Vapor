//
//  ReportController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct ReportThemeController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let reportThemes = routes.grouped("reportThemes")

        reportThemes.get(use: self.index)
        reportThemes.post(use: self.create)
        reportThemes.group(":reportThemeID") { reportTheme in
            reportTheme.delete(use: self.delete)
        }
    }

    @Sendable
    func index(req: Request) async throws -> [ReportTheme] {
        try await ReportTheme.query(on: req.db).all()//.map { $0.toDTO() }
    }

    @Sendable
    func create(req: Request) async throws -> ReportTheme {
        let reportTheme = try req.content.decode(ReportTheme.self)//.toModel()

        try await reportTheme.save(on: req.db)
        return reportTheme//.toDTO()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        guard let reportTheme = try await ReportTheme.find(req.parameters.get("reportThemeID"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await reportTheme.delete(on: req.db)
        return .noContent
    }
}
