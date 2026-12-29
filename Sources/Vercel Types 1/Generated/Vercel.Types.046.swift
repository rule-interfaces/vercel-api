import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum Expiration: Hashable, Sendable, JSON.Coded {
        indirect case expiresAt(Vercel.Expiration.ExpiresAt)
        indirect case lockedAt(Vercel.Expiration.LockedAt)
        case other(JSON)
    }
}

extension Vercel.Expiration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["lockedAt", "lockedBy"]) { return .lockedAt(try Vercel.Expiration.LockedAt.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["expiresAt"]) { return .expiresAt(try Vercel.Expiration.ExpiresAt.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .expiresAt(let value): try Vercel.Expiration.ExpiresAt.coder.json(value)
                case .lockedAt(let value): try Vercel.Expiration.LockedAt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAt: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double

        public init(expiresAt: Double) {
            self.expiresAt = expiresAt
        }
    }
}

extension Vercel.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedAt: Hashable, Sendable, JSON.Coded {
        @Named("lockedAt")
        public var lockedAt: Double
        @Named("lockedBy")
        public var lockedBy: String

        public init(lockedAt: Double, lockedBy: String) {
            self.lockedAt = lockedAt
            self.lockedBy = lockedBy
        }
    }
}
