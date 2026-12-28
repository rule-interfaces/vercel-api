public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types

extension VercelContracts4.V1.Deployments.Integrations.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func update(
                deploymentId: String,
                integrationConfigurationId: String,
                resourceId: String,
                action: String,
                _ request: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions: HTTP.Interface {}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/deployments"
        \.deploymentId
        "integrations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "actions"
        \.action
        HTTP.Body.json(VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.self)
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions {
    public enum Request {}
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status?
        @Named("statusText")
        public var statusText: String?
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var outcomes: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes]?

        public init(
            status: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status? = nil,
            statusText: String? = nil,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outcomes: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes]? = nil
        ) {
            self.status = status
            self.statusText = statusText
            self.statusUrl = statusUrl
            self.outcomes = outcomes
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsValue: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.When.UserRole {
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

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims.`Any` {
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

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isNumber || json.isBool {
                    return .any(try VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims.`Any`.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims.`Any`.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var role: [String]?
        public var environment: [String]?
        public var userRole: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.When.UserRole]?

        public init(
            role: [String]? = nil,
            environment: [String]? = nil,
            userRole: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.When.UserRole]? = nil
        ) {
            self.role = role
            self.environment = environment
            self.userRole = userRole
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue {
    public enum Claims: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims.`Any`)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRulesValue: Hashable, Sendable, JSON.Coded {
        public var claims: [String: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims]
        public var when: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.When?

        public init(
            claims: [String: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.Claims],
            when: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue.When? = nil
        ) {
            self.claims = claims
            self.when = when
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["kind", "secrets"]) {
                    return .secrets(try VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["kind", "claimRules"]) {
                    return .claimRules(try VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .secrets(let value): try VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.coder.json(value)
                case .claimRules(let value): try VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var secrets: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.SecretsValue]

        public init(kind: String, secrets: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.SecretsValue]) {
            self.kind = kind
            self.secrets = secrets
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var kind: String
        @Named("claimRules")
        public var claimRules: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue]

        public init(kind: String, claimRules: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.ClaimRulesValue]) {
            self.kind = kind
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case other(String)
    }
}

extension VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update {
    public enum Outcomes: Hashable, Sendable, JSON.Coded {
        indirect case secrets(VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets)
        indirect case claimRules(VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules)
        case other(JSON)
    }
}
