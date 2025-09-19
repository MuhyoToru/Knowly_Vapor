import Foundation
import Vapor
import JWT

public struct UserPayload: Authenticatable, JWTPayload {
    public var userId: UUID
    public var expiration: Date
    
    public init(
        with user: User
    ) throws {
        self.userId = try user.requireID()
        self.expiration = Date().addingTimeInterval(60 * 60 * 24 * 30)
    }
    
    public func verify(using signer: JWTSigner) throws {
        if self.expiration < Date() {
            throw JWTError.invalidJWK
        }
    }
}
