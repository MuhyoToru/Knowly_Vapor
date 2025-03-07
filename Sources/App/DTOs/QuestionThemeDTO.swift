//
//  QuestionThemeDTO.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 07/03/2025.
//

import Vapor

struct QuestionThemeDTO: Content {
    var id: UUID
    var name: String
    
    func toModel() -> QuestionTheme {
        return QuestionTheme(id: self.id, name: self.name)
    }
}
