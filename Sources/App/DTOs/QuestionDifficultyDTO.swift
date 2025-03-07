//
//  QuestionDifficultyDTO.swift
//  Knowly_Vapor
//
//  Created by Pierre Cilluffo on 07/03/2025.
//

import Vapor

struct QuestionDifficultyDTO: Content {
    var id: UUID
    var name: String
    
    func toModel() -> QuestionDifficulty {
        return QuestionDifficulty(id: self.id, name: self.name)
    }
}
