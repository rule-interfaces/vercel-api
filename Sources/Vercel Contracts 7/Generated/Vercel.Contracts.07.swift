import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts7.V1.Kms.Issuers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func create(
                issuerId: String,
                _ query: VercelContracts7.V1.Kms.Issuers.Policies.Request.CreateQuery,
                _ request: VercelContracts7.V1.Kms.Issuers.Policies.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create
            func update(
                issuerId: String,
                kind: String,
                policyKey: String,
                _ query: VercelContracts7.V1.Kms.Issuers.Policies.Request.UpdateQuery,
                _ request: VercelContracts7.V1.Kms.Issuers.Policies.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update
            func delete(issuerId: String, kind: String, policyKey: String, _ query: VercelContracts7.V1.Kms.Issuers.Policies.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies: HTTP.Interface {}

extension VercelContracts7.V1.Kms.Issuers.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "policies"
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Policies.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Policies.Request.Create.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/kms/issuers"
        \.issuerId
        "policies"
        \.kind
        \.policyKey
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Policies.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Policies.Request.Update.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/kms/issuers"
        \.issuerId
        "policies"
        \.kind
        \.policyKey
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Policies.Request.DeleteQuery.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies {
    public enum Request {}
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Request.Create.Kind
        @Named("projectId")
        public var projectId: String
        public var environments: [String]
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(projectId: String, environments: [String], tokenClaims: JSON? = nil) {
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(kind: VercelContracts7.V1.Kms.Issuers.Policies.Request.Create.Kind, projectId: String, environments: [String], tokenClaims: JSON?) {
            self.kind = kind
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var environments: [String]?
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(environments: [String]? = nil, tokenClaims: JSON? = nil) {
            self.environments = environments
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies {
    public enum Reply {}
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request.Create.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Request.Create {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant.Kind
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

        private init(
            createdAt: String,
            environments: [String],
            kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ProjectGrant.Kind,
            projectId: String,
            teamId: String,
            updatedAt: String,
            tokenClaims: JSON?
        ) {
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

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant.Kind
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

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant.Kind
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

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant.Kind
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

        private init(
            createdAt: String,
            environments: [String],
            kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ProjectGrant.Kind,
            projectId: String,
            teamId: String,
            updatedAt: String,
            tokenClaims: JSON?
        ) {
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

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant.Kind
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

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant.Kind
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

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}
