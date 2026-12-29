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
public import Vercel_Types_2

extension VercelContracts6.Aliases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtectionBypass: ProtectionBypass.Interface, Sendable {
        public protocol Interface {
            func update(
                id: String,
                _ query: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateQuery,
                _ request: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody
            ) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts6.Aliases.ProtectionBypass: HTTP.Interface {}

extension VercelContracts6.Aliases.ProtectionBypass.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "aliases"
        \.id
        "protection-bypass"
        HTTP.Query.form(VercelContracts6.Aliases.ProtectionBypass.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.self)
    }
}

extension VercelContracts6.Aliases.ProtectionBypass {
    public enum Request {}
}

extension VercelContracts6.Aliases.ProtectionBypass.Request {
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

extension VercelContracts6.Aliases.ProtectionBypass.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case ttl(VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Ttl)
        indirect case scope(VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope)
        indirect case override(VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override)
        case other(JSON)
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue.Access {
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

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case denied
        case granted
        case other(String)
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopeValue: Hashable, Sendable, JSON.Coded {
        public var access: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue.Access
        @Named("userId")
        public var userId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(access: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue.Access, userId: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.access = access
            self.userId = userId
            self.email = email
        }
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Scope {
    public var description: String { rawValue }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action {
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

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasProtectionOverride = "alias-protection-override"
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case revoke
        case other(String)
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideValue: Hashable, Sendable, JSON.Coded {
        public let scope: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Scope
        public var action: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action

        public init(action: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action) {
            self.action = action
            self.scope = .aliasProtectionOverride
        }

        private init(
            scope: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Scope,
            action: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue.Action
        ) {
            self.scope = scope
            self.action = action
        }
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["scope"]) { return .scope(try VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["override"]) { return .override(try VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.coder.parse(json: json)) }
                if json.isObject { return .ttl(try VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Ttl.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ttl(let value): try VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Ttl.coder.json(value)
                case .scope(let value): try VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.coder.json(value)
                case .override(let value): try VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ttl: Hashable, Sendable, JSON.Coded {
        public var ttl: Double?
        public var revoke: Vercel.Revoke?

        public init(ttl: Double? = nil, revoke: Vercel.Revoke? = nil) {
            self.ttl = ttl
            self.revoke = revoke
        }
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue

        public init(scope: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Scope.ScopeValue) {
            self.scope = scope
        }
    }
}

extension VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Override: Hashable, Sendable, JSON.Coded {
        public var override: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue

        public init(override: VercelContracts6.Aliases.ProtectionBypass.Request.UpdateBody.Override.OverrideValue) {
            self.override = override
        }
    }
}
