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
public import Vercel_Types_2
public import Vercel_Types_3

extension VercelContracts4.V1.Kms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuers: Issuers.Interface, Sendable {
        public protocol Interface {
            var sign: VercelContracts4.V1.Kms.Issuers.Sign { get }
            var keys: VercelContracts4.V1.Kms.Issuers.Keys { get }
            var policies: VercelContracts4.V1.Kms.Issuers.Policies { get }
            func list(_ query: VercelContracts4.V1.Kms.Issuers.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Kms.Issuers.Reply.List
            func create(_ query: VercelContracts4.V1.Kms.Issuers.Request.CreateQuery, _ request: VercelContracts4.V1.Kms.Issuers.Request.Create) async throws(Vercel.Failure) -> Vercel.Issuers
            func get(issuerId: String, _ query: VercelContracts4.V1.Kms.Issuers.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Issuers
            func update(
                issuerId: String,
                _ query: VercelContracts4.V1.Kms.Issuers.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Kms.Issuers.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Issuers
            func delete(issuerId: String, _ query: VercelContracts4.V1.Kms.Issuers.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers: HTTP.Interface {}

extension VercelContracts4.V1.Kms.Issuers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/kms/issuers"
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Kms.Issuers.Request.Create.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/kms/issuers"
        \.issuerId
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/kms/issuers"
        \.issuerId
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Kms.Issuers.Request.Update.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/kms/issuers"
        \.issuerId
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers {
    public enum Request {}
}

extension VercelContracts4.V1.Kms.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var next: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.next = next
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request {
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

extension VercelContracts4.V1.Kms.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var algorithm: VercelContracts4.V1.Kms.Issuers.Request.Create.Algorithm?
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        public var policy: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy?
        @Named("importKey")
        public var importKey: String?
        @Named("importKeyId")
        public var importKeyId: String?

        public init(
            name: String,
            algorithm: VercelContracts4.V1.Kms.Issuers.Request.Create.Algorithm? = nil,
            claimsSchema: JSON? = nil,
            policy: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy? = nil,
            importKey: String? = nil,
            importKeyId: String? = nil
        ) {
            self.name = name
            self.algorithm = algorithm
            self.claimsSchema = claimsSchema
            self.policy = policy
            self.importKey = importKey
            self.importKeyId = importKeyId
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request {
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

extension VercelContracts4.V1.Kms.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("claimsSchema")
        public var claimsSchema: JSON?

        public init(name: String? = nil, claimsSchema: JSON? = nil) {
            self.name = name
            self.claimsSchema = claimsSchema
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request {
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

extension VercelContracts4.V1.Kms.Issuers {
    public enum Reply {}
}

extension VercelContracts4.V1.Kms.Issuers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var issuers: [Vercel.Issuers]
        public var pagination: Vercel.Pagination2

        public init(issuers: [Vercel.Issuers], pagination: Vercel.Pagination2) {
            self.issuers = issuers
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.Kind
        @Named("teamId")
        public var teamId: String
        @Named("projectId")
        public var projectId: String
        public var environments: [String]
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(teamId: String, projectId: String, environments: [String], tokenClaims: JSON? = nil) {
            self.teamId = teamId
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(kind: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.Kind, teamId: String, projectId: String, environments: [String], tokenClaims: JSON?) {
            self.kind = kind
            self.teamId = teamId
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.Kind
        @Named("clientId")
        public var clientId: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(kind: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.Kind, clientId: String, tokenClaims: JSON?) {
            self.kind = kind
            self.clientId = clientId
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.Kind
        @Named("integrationId")
        public var integrationId: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(integrationId: String, tokenClaims: JSON? = nil) {
            self.integrationId = integrationId
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(kind: VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.Kind, integrationId: String, tokenClaims: JSON?) {
            self.kind = kind
            self.integrationId = integrationId
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case rs512
        case ps256
        case ps384
        case ps512
        case es256
        case es384
        case es512
        case other(String)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Request.Create {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant)
        indirect case connexGrant(VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts4.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant)
        case other(JSON)
    }
}
