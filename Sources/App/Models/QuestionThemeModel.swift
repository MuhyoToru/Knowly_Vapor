//
//  QuestionDifficulty.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 05/03/2025.
//


import Vapor
import Fluent

final class QuestionTheme: Model, Content, @unchecked Sendable {
    static let schema = "question_themes"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String

    init() { }

    init(id: UUID? = nil, name: String) {
        self.id = id ?? UUID()
        self.name = name
    }
    
    func toDTO() -> QuestionThemeDTO {
        return QuestionThemeDTO(
            id: self.id ?? UUID(),
            name: self.name
        )
    }
}
