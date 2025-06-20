import Vapor

struct QuestionThemeDTO: Content {
    var id: UUID
    var name: String
    
    func toModel() -> QuestionTheme {
        return QuestionTheme(id: self.id, name: self.name)
    }
}
