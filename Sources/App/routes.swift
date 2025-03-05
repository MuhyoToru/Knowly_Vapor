import Fluent
import Vapor

func routes(_ app: Application) throws {
    app.get { req async in
        "It works!"
    }

    app.get("hello") { req async -> String in
        "Hello, world!"
    }

//    try app.register(collection: TodoController())
    try app.register(collection : UserController())
    try app.register(collection : QuestionController())
    try app.register(collection : ReportController())
    try app.register(collection : ReportThemeController())
    try app.register(collection : QuestionThemeController())
    try app.register(collection : QuestionDifficultyController())
}
