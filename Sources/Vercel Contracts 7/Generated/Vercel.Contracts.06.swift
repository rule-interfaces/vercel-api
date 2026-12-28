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
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func create(
                issuerId: String,
                _ query: VercelContracts7.V1.Kms.Issuers.Keys.Request.CreateQuery,
                _ request: VercelContracts7.V1.Kms.Issuers.Keys.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create
            func activate(
                issuerId: String,
                keyId: String,
                _ query: VercelContracts7.V1.Kms.Issuers.Keys.Request.ActivateQuery,
                _ request: VercelContracts7.V1.Kms.Issuers.Keys.Request.Activate
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate
            func revoke(
                issuerId: String,
                keyId: String,
                _ query: VercelContracts7.V1.Kms.Issuers.Keys.Request.RevokeQuery
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys: HTTP.Interface {}

extension VercelContracts7.V1.Kms.Issuers.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "keys"
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Keys.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "keys"
        \.keyId
        "activate"
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Keys.Request.ActivateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Keys.Request.Activate.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "keys"
        \.keyId
        "revoke"
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Keys.Request.RevokeQuery.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys {
    public enum Request {}
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request {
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

extension VercelContracts7.V1.Kms.Issuers.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var activation: VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.Activation?
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double?
        @Named("revokePreviousAt")
        public var revokePreviousAt: VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.RevokePreviousAt?
        @Named("importKey")
        public var importKey: String?
        @Named("importKeyId")
        public var importKeyId: String?

        public init(
            activation: VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.Activation? = nil,
            revokePreviousAfterHours: Double? = nil,
            revokePreviousAt: VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.RevokePreviousAt? = nil,
            importKey: String? = nil,
            importKeyId: String? = nil
        ) {
            self.activation = activation
            self.revokePreviousAfterHours = revokePreviousAfterHours
            self.revokePreviousAt = revokePreviousAt
            self.importKey = importKey
            self.importKeyId = importKeyId
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ActivateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double?

        public init(revokePreviousAfterHours: Double? = nil) {
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RevokeQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys {
    public enum Reply {}
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var algorithm: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Algorithm
        @Named("createdAt")
        public var createdAt: String
        @Named("discoveryLayout")
        public var discoveryLayout: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.DiscoveryLayout
        public var id: String
        public var name: String
        public var origin: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Origin
        @Named("ownerId")
        public var ownerId: String
        public var policies: [VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies]
        @Named("signingKeys")
        public var signingKeys: [VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys]
        @Named("updatedAt")
        public var updatedAt: String
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        @Named("managedBy")
        public var managedBy: String?
        @Named("rotationPolicy")
        public var rotationPolicy: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.RotationPolicy?

        public init(
            algorithm: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Algorithm,
            createdAt: String,
            discoveryLayout: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.DiscoveryLayout,
            id: String,
            name: String,
            origin: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Origin,
            ownerId: String,
            policies: [VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies],
            signingKeys: [VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys],
            updatedAt: String,
            claimsSchema: JSON? = nil,
            managedBy: String? = nil,
            rotationPolicy: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.RotationPolicy? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.discoveryLayout = discoveryLayout
            self.id = id
            self.name = name
            self.origin = origin
            self.ownerId = ownerId
            self.policies = policies
            self.signingKeys = signingKeys
            self.updatedAt = updatedAt
            self.claimsSchema = claimsSchema
            self.managedBy = managedBy
            self.rotationPolicy = rotationPolicy
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.Activation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request.Create.RevokePreviousAt {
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

extension VercelContracts7.V1.Kms.Issuers.Keys.Request.Create {
    public enum Activation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Request.Create {
    public enum RevokePreviousAt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.DiscoveryLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "integrations": .integrations
            case "kms": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .integrations: "integrations"
        case .kms: "kms"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") {
                    return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant.Kind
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
            kind: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant.Kind,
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

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant.Kind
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

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant.Kind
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

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
    public enum DiscoveryLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case integrations
        case kms
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case vercel
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.Policies.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("activationDelayHours")
        public var activationDelayHours: Double
        @Named("intervalHours")
        public var intervalHours: Double
        @Named("nextRotationAt")
        public var nextRotationAt: String
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double

        public init(activationDelayHours: Double, intervalHours: Double, nextRotationAt: String, revokePreviousAfterHours: Double) {
            self.activationDelayHours = activationDelayHours
            self.intervalHours = intervalHours
            self.nextRotationAt = nextRotationAt
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke.SigningKeys.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}
