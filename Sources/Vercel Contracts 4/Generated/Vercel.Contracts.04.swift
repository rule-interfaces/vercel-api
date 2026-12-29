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
public import Vercel_Types_3

extension VercelContracts4.V1.Kms.Issuers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func create(
                issuerId: String,
                _ query: VercelContracts4.V1.Kms.Issuers.Keys.Request.CreateQuery,
                _ request: VercelContracts4.V1.Kms.Issuers.Keys.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.SigningKeys
            func activate(
                issuerId: String,
                keyId: String,
                _ query: VercelContracts4.V1.Kms.Issuers.Keys.Request.ActivateQuery,
                _ request: VercelContracts4.V1.Kms.Issuers.Keys.Request.Activate
            ) async throws(Vercel.Failure) -> Vercel.SigningKeys
            func revoke(issuerId: String, keyId: String, _ query: VercelContracts4.V1.Kms.Issuers.Keys.Request.RevokeQuery) async throws(Vercel.Failure) -> Vercel.Issuers
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Keys: HTTP.Interface {}

extension VercelContracts4.V1.Kms.Issuers.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "keys"
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Keys.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Keys.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "keys"
        \.keyId
        "activate"
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Keys.Request.ActivateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Kms.Issuers.Keys.Request.Activate.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Keys.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "keys"
        \.keyId
        "revoke"
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Keys.Request.RevokeQuery.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Keys {
    public enum Request {}
}

extension VercelContracts4.V1.Kms.Issuers.Keys.Request {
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

extension VercelContracts4.V1.Kms.Issuers.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var activation: VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.Activation?
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double?
        @Named("revokePreviousAt")
        public var revokePreviousAt: VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.RevokePreviousAt?
        @Named("importKey")
        public var importKey: String?
        @Named("importKeyId")
        public var importKeyId: String?

        public init(
            activation: VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.Activation? = nil,
            revokePreviousAfterHours: Double? = nil,
            revokePreviousAt: VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.RevokePreviousAt? = nil,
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

extension VercelContracts4.V1.Kms.Issuers.Keys.Request {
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

extension VercelContracts4.V1.Kms.Issuers.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double?

        public init(revokePreviousAfterHours: Double? = nil) {
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Keys.Request {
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

extension VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.Activation {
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

extension VercelContracts4.V1.Kms.Issuers.Keys.Request.Create.RevokePreviousAt {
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

extension VercelContracts4.V1.Kms.Issuers.Keys.Request.Create {
    public enum Activation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Keys.Request.Create {
    public enum RevokePreviousAt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
