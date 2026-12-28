public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactVerified: Hashable, Sendable, JSON.Coded {
        public let verified: Vercel.ContactVerified.Verified

        public init() {
            self.verified = .`true`
        }

        private init(verified: Vercel.ContactVerified.Verified) {
            self.verified = verified
        }
    }
}

extension Vercel.ContactVerified.Verified {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.ContactVerified {
    public enum Verified: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
