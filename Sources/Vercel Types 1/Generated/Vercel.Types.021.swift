import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactPendingVerification: Hashable, Sendable, JSON.Coded {
        public let verified: Vercel.ContactPendingVerification.Verified
        @Named("verifyBy")
        public var verifyBy: String
        public var email: String

        public init(verifyBy: String, email: String) {
            self.verifyBy = verifyBy
            self.email = email
            self.verified = .`false`
        }

        private init(verified: Vercel.ContactPendingVerification.Verified, verifyBy: String, email: String) {
            self.verified = verified
            self.verifyBy = verifyBy
            self.email = email
        }
    }
}

extension Vercel.ContactPendingVerification.Verified {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Vercel.ContactPendingVerification {
    public enum Verified: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
