//
//  QuestionController 2.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Fluent
import Vapor

struct ReportController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let reports = routes.grouped("reports")

        reports.get(use: self.index)
        reports.post(use: self.create)
        reports.group(":reportID") { report in
            report.delete(use: self.delete)
        }
    }

    @Sendable
    func index(req: Request) async throws -> [Report] {
        try await Report.query(on: req.db).all()//.map { $0.toDTO() }
    }

    @Sendable
    func create(req: Request) async throws -> Report {
        let report = try req.content.decode(Report.self)//.toModel()

        try await report.save(on: req.db)
        return report//.toDTO()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        guard let report = try await Report.find(req.parameters.get("reportID"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await report.delete(on: req.db)
        return .noContent
    }
}
