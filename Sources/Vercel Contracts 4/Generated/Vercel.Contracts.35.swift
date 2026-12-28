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

extension VercelContracts4.V1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func update(
                connector: String,
                _ query: VercelContracts4.V1.Connect.Authorize.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Connect.Authorize.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Connect.Authorize.Reply.Update
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize: HTTP.Interface {}

extension VercelContracts4.V1.Connect.Authorize.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/authorize"
        \.connector
        HTTP.Query.form(VercelContracts4.V1.Connect.Authorize.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Connect.Authorize.Request.Update.self)
    }
}

extension VercelContracts4.V1.Connect.Authorize {
    public enum Request {}
}

extension VercelContracts4.V1.Connect.Authorize.Request {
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

extension VercelContracts4.V1.Connect.Authorize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subject: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject?
        @Named("installationId")
        public var installationId: String?
        public var audience: [String]?
        public var scopes: [String]?
        public var resources: [String]?
        @Named("authorizationDetails")
        public var authorizationDetails: [VercelContracts4.V1.Connect.Authorize.Request.Update.AuthorizationDetails]?
        @Named("validityBufferMs")
        public var validityBufferMs: Double?
        @Named("returnUrl")
        public var returnUrl: String?
        public var webhook: String?
        public var prompt: String?
        @Named("deviceCode")
        public var deviceCode: Bool?
        @Named("expiresInMs")
        public var expiresInMs: Double?
        @Named("additionalParams")
        public var additionalParams: [String: String]?

        public init(
            subject: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject? = nil,
            installationId: String? = nil,
            audience: [String]? = nil,
            scopes: [String]? = nil,
            resources: [String]? = nil,
            authorizationDetails: [VercelContracts4.V1.Connect.Authorize.Request.Update.AuthorizationDetails]? = nil,
            validityBufferMs: Double? = nil,
            returnUrl: String? = nil,
            webhook: String? = nil,
            prompt: String? = nil,
            deviceCode: Bool? = nil,
            expiresInMs: Double? = nil,
            additionalParams: [String: String]? = nil
        ) {
            self.subject = subject
            self.installationId = installationId
            self.audience = audience
            self.scopes = scopes
            self.resources = resources
            self.authorizationDetails = authorizationDetails
            self.validityBufferMs = validityBufferMs
            self.returnUrl = returnUrl
            self.webhook = webhook
            self.prompt = prompt
            self.deviceCode = deviceCode
            self.expiresInMs = expiresInMs
            self.additionalParams = additionalParams
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize {
    public enum Reply {}
}

extension VercelContracts4.V1.Connect.Authorize.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var connector: VercelContracts4.V1.Connect.Authorize.Reply.Update.Connector
        @Named("expiresAt")
        public var expiresAt: Double
        public var request: String
        public var url: String
        public var verifier: String
        @Named("deviceCode")
        public var deviceCode: String?

        public init(connector: VercelContracts4.V1.Connect.Authorize.Reply.Update.Connector, expiresAt: Double, request: String, url: String, verifier: String, deviceCode: String? = nil) {
            self.connector = connector
            self.expiresAt = expiresAt
            self.request = request
            self.url = url
            self.verifier = verifier
            self.deviceCode = deviceCode
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt-bearer"
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("token") { return .typeToken(try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .typeApp(try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .typeUser(try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("jwt-bearer") {
                    return .typeJwtBearer(try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) { return .typeOther(try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typeApp(let value): try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp.coder.json(value)
                case .typeUser(let value): try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser.coder.json(value)
                case .typeJwtBearer(let value): try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer.coder.json(value)
                case .typeToken(let value): try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken.coder.json(value)
                case .typeOther(let value): try VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeApp: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.type = .app
        }

        private init(type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp.TypeValue, additional: [String: JSON]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeUser: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser.TypeValue
        public var id: String?
        public var issuer: String?
        @Rest
        public var additional: [String: JSON]

        public init(id: String? = nil, issuer: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.issuer = issuer
            self.additional = additional
            self.type = .user
        }

        private init(type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser.TypeValue, id: String?, issuer: String?, additional: [String: JSON]) {
            self.type = type
            self.id = id
            self.issuer = issuer
            self.additional = additional
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeJwtBearer: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer.TypeValue
        public var sub: String?
        public var iss: String?
        public var aud: String?
        @Named("additionalClaims")
        public var additionalClaims: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(sub: String? = nil, iss: String? = nil, aud: String? = nil, additionalClaims: JSON? = nil, additional: [String: JSON] = [:]) {
            self.sub = sub
            self.iss = iss
            self.aud = aud
            self.additionalClaims = additionalClaims
            self.additional = additional
            self.type = .jwtBearer
        }

        private init(
            type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer.TypeValue,
            sub: String?,
            iss: String?,
            aud: String?,
            additionalClaims: JSON?,
            additional: [String: JSON]
        ) {
            self.type = type
            self.sub = sub
            self.iss = iss
            self.aud = aud
            self.additionalClaims = additionalClaims
            self.additional = additional
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeToken: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken.TypeValue
        public var token: String

        public init(token: String) {
            self.token = token
            self.type = .token
        }

        private init(type: VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken.TypeValue, token: String) {
            self.type = type
            self.token = token
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeOther: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case typeApp(VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeApp)
        indirect case typeUser(VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeUser)
        indirect case typeJwtBearer(VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeJwtBearer)
        indirect case typeToken(VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeToken)
        indirect case typeOther(VercelContracts4.V1.Connect.Authorize.Request.Update.Subject.TypeOther)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Connect.Authorize.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationDetails: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(type: String? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension VercelContracts4.V1.Connect.Authorize.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connector: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var name: String
        public var type: String
        public var uid: String
        public var service: String?
        @Named("serviceName")
        public var serviceName: String?

        public init(displayName: String, id: String, name: String, type: String, uid: String, service: String? = nil, serviceName: String? = nil) {
            self.displayName = displayName
            self.id = id
            self.name = name
            self.type = type
            self.uid = uid
            self.service = service
            self.serviceName = serviceName
        }
    }
}
