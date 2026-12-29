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
public import Vercel_Types_1

extension VercelContracts1.V1.Deployments.Integrations.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func update(
                deploymentId: String,
                integrationConfigurationId: String,
                resourceId: String,
                action: String,
                _ request: VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions: HTTP.Interface {}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Update: HTTP.Acknowledged {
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
        HTTP.Body.json(VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.self)
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions {
    public enum Request {}
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status?
        @Named("statusText")
        public var statusText: String?
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var outcomes: [VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes]?

        public init(
            status: VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status? = nil,
            statusText: String? = nil,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outcomes: [VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes]? = nil
        ) {
            self.status = status
            self.statusText = statusText
            self.statusUrl = statusUrl
            self.outcomes = outcomes
        }
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status {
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

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets {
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

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["kind", "secrets"]) {
                    return .secrets(try VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["kind", "claimRules"]) {
                    return .claimRules(try VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .secrets(let value): try VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.coder.json(value)
                case .claimRules(let value): try VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var secrets: [VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.SecretsValue]

        public init(kind: String, secrets: [VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets.SecretsValue]) {
            self.kind = kind
            self.secrets = secrets
        }
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var kind: String
        @Named("claimRules")
        public var claimRules: [Vercel.ClaimRules]

        public init(kind: String, claimRules: [Vercel.ClaimRules]) {
            self.kind = kind
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case other(String)
    }
}

extension VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update {
    public enum Outcomes: Hashable, Sendable, JSON.Coded {
        indirect case secrets(VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.Secrets)
        indirect case claimRules(VercelContracts1.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes.ClaimRules)
        case other(JSON)
    }
}
