import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(Vercel.Policies.ProjectGrant)
        indirect case connexGrant(Vercel.Policies.ConnexGrant)
        indirect case integrationTokensGrant(Vercel.Policies.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension Vercel.Policies.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension Vercel.Policies.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension Vercel.Policies.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension Vercel.Policies.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension Vercel.Policies.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension Vercel.Policies.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension Vercel.Policies {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try Vercel.Policies.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try Vercel.Policies.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") { return .integrationTokensGrant(try Vercel.Policies.IntegrationTokensGrant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try Vercel.Policies.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try Vercel.Policies.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try Vercel.Policies.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: Vercel.Policies.ProjectGrant.Kind
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, environments: [String], projectId: String, teamId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.environments = environments
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(createdAt: String, environments: [String], kind: Vercel.Policies.ProjectGrant.Kind, projectId: String, teamId: String, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.environments = environments
            self.kind = kind
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension Vercel.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: Vercel.Policies.ConnexGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, createdAt: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(clientId: String, createdAt: String, kind: Vercel.Policies.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension Vercel.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: Vercel.Policies.IntegrationTokensGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, integrationId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(createdAt: String, integrationId: String, kind: Vercel.Policies.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}
