import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [Vercel.CallerClaims.ClaimRules]?

        public init(claimRules: [Vercel.CallerClaims.ClaimRules]? = nil) {
            self.claimRules = claimRules
        }
    }
}

extension Vercel.CallerClaims.ClaimRules.When.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Vercel.CallerClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension Vercel.CallerClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var userRole: [Vercel.CallerClaims.ClaimRules.When.UserRole]?

        public init(userRole: [Vercel.CallerClaims.ClaimRules.When.UserRole]? = nil) {
            self.userRole = userRole
        }
    }
}

extension Vercel.CallerClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        @Named("allowedClaims")
        public var allowedClaims: [String]
        public var when: Vercel.CallerClaims.ClaimRules.When?

        public init(allowedClaims: [String], when: Vercel.CallerClaims.ClaimRules.When? = nil) {
            self.allowedClaims = allowedClaims
            self.when = when
        }
    }
}
