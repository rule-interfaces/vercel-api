public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension VercelContracts12.Aliases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtectionBypass: ProtectionBypass.Interface, Sendable {
        public protocol Interface {
            func update(
                id: String,
                _ query: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateQuery,
                _ request: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody
            ) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass: HTTP.Interface {}

extension VercelContracts12.Aliases.ProtectionBypass.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "aliases"
        \.id
        "protection-bypass"
        HTTP.Query.form(VercelContracts12.Aliases.ProtectionBypass.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.self)
    }
}

extension VercelContracts12.Aliases.ProtectionBypass {
    public enum Request {}
}

extension VercelContracts12.Aliases.ProtectionBypass.Request {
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

extension VercelContracts12.Aliases.ProtectionBypass.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case ttl(VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Ttl)
        indirect case scope(VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope)
        indirect case override(VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override)
        case other(JSON)
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Ttl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var secret: String
        public var regenerate: Bool

        public init(secret: String, regenerate: Bool) {
            self.secret = secret
            self.regenerate = regenerate
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "denied": .denied
            case "granted": .granted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .denied: "denied"
        case .granted: "granted"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case denied
        case granted
        case other(String)
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopeValue: Hashable, Sendable, JSON.Coded {
        public var access: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue.Access
        @Named("userId")
        public var userId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(access: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue.Access, userId: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.access = access
            self.userId = userId
            self.email = email
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "revoke": .revoke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .revoke: "revoke"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasProtectionOverride = "alias-protection-override"
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case revoke
        case other(String)
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideValue: Hashable, Sendable, JSON.Coded {
        public let scope: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Scope
        public var action: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action

        public init(action: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action) {
            self.action = action
            self.scope = .aliasProtectionOverride
        }

        private init(
            scope: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Scope,
            action: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action
        ) {
            self.scope = scope
            self.action = action
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["scope"]) { return .scope(try VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["override"]) { return .override(try VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.coder.parse(json: json)) }
                if json.isObject { return .ttl(try VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Ttl.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ttl(let value): try VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Ttl.coder.json(value)
                case .scope(let value): try VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.coder.json(value)
                case .override(let value): try VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ttl: Hashable, Sendable, JSON.Coded {
        public var ttl: Double?
        public var revoke: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Ttl.Revoke?

        public init(ttl: Double? = nil, revoke: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Ttl.Revoke? = nil) {
            self.ttl = ttl
            self.revoke = revoke
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue

        public init(scope: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue) {
            self.scope = scope
        }
    }
}

extension VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Override: Hashable, Sendable, JSON.Coded {
        public var override: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue

        public init(override: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue) {
            self.override = override
        }
    }
}
