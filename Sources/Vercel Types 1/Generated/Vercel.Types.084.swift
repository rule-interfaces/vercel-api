import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribution: Hashable, Sendable, JSON.Coded {
        @Named("commitMeta")
        public var commitMeta: Vercel.Attribution.CommitMeta?
        @Named("gitUser")
        public var gitUser: Vercel.Attribution.GitUser?
        @Named("vercelUser")
        public var vercelUser: Vercel.Attribution.VercelUser?

        public init(commitMeta: Vercel.Attribution.CommitMeta? = nil, gitUser: Vercel.Attribution.GitUser? = nil, vercelUser: Vercel.Attribution.VercelUser? = nil) {
            self.commitMeta = commitMeta
            self.gitUser = gitUser
            self.vercelUser = vercelUser
        }
    }
}

extension Vercel.Attribution.GitUser.Id {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Attribution.GitUser {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMeta: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("isVerified")
        public var isVerified: Bool?
        public var name: String?

        public init(email: String? = nil, isVerified: Bool? = nil, name: String? = nil) {
            self.email = email
            self.isVerified = isVerified
            self.name = name
        }
    }
}

extension Vercel.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitUser: Hashable, Sendable, JSON.Coded {
        public var id: Vercel.Attribution.GitUser.Id
        public var login: String
        public var provider: String?
        public var type: String?

        public init(id: Vercel.Attribution.GitUser.Id, login: String, provider: String? = nil, type: String? = nil) {
            self.id = id
            self.login = login
            self.provider = provider
            self.type = type
        }
    }
}

extension Vercel.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var username: String
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(id: String, username: String, teamRoles: [String]? = nil) {
            self.id = id
            self.username = username
            self.teamRoles = teamRoles
        }
    }
}
