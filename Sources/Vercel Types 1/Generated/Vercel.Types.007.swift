public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var claims: [String: Vercel.ClaimRules.Claims]
        public var when: Vercel.ClaimRules.When?

        public init(claims: [String: Vercel.ClaimRules.Claims], when: Vercel.ClaimRules.When? = nil) {
            self.claims = claims
            self.when = when
        }
    }
}

extension Vercel.ClaimRules.When.UserRole {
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

extension Vercel.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension Vercel.ClaimRules.Claims.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ClaimRules.Claims {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isNumber || json.isBool { return .any(try Vercel.ClaimRules.Claims.`Any`.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Vercel.ClaimRules.Claims.`Any`.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ClaimRules.Claims {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var role: [String]?
        public var environment: [String]?
        public var userRole: [Vercel.ClaimRules.When.UserRole]?

        public init(role: [String]? = nil, environment: [String]? = nil, userRole: [Vercel.ClaimRules.When.UserRole]? = nil) {
            self.role = role
            self.environment = environment
            self.userRole = userRole
        }
    }
}

extension Vercel.ClaimRules {
    public enum Claims: Hashable, Sendable, JSON.Coded {
        indirect case any(Vercel.ClaimRules.Claims.`Any`)
        indirect case list([String])
        case other(JSON)
    }
}
