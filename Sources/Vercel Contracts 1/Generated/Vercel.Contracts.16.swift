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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtectionBypass: ProtectionBypass.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.ProtectionBypass.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass: HTTP.Interface {}

extension VercelContracts1.V1.Projects.ProtectionBypass.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "protection-bypass"
        HTTP.Query.form(VercelContracts1.V1.Projects.ProtectionBypass.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.self)
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Request {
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

extension VercelContracts1.V1.Projects.ProtectionBypass.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var revoke: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.Revoke?
        public var generate: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.Generate?
        public var update: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.UpdateValue?

        public init(
            revoke: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.Revoke? = nil,
            generate: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.Generate? = nil,
            update: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update.UpdateValue? = nil
        ) {
            self.revoke = revoke
            self.generate = generate
            self.update = update
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass]?

        public init(protectionBypass: [String: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass]? = nil) {
            self.protectionBypass = protectionBypass
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Request.Update {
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

extension VercelContracts1.V1.Projects.ProtectionBypass.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var secret: String?
        public var note: String?

        public init(secret: String? = nil, note: String? = nil) {
            self.secret = secret
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateValue: Hashable, Sendable, JSON.Coded {
        public var secret: String
        @Named("isEnvVar")
        public var isEnvVar: Bool?
        public var note: String?

        public init(secret: String, isEnvVar: Bool? = nil, note: String? = nil) {
            self.secret = secret
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAutomationBypass = "integration-automation-bypass"
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appAutomationBypass = "app-automation-bypass"
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automationBypass = "automation-bypass"
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("integration-automation-bypass") {
                    return .integrationAutomationBypass(try VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("app-automation-bypass") {
                    return .appAutomationBypass(try VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("automation-bypass") {
                    return .automationBypass(try VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationAutomationBypass(let value): try VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.coder.json(value)
                case .appAutomationBypass(let value): try VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass.coder.json(value)
                case .automationBypass(let value): try VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        @Named("integrationId")
        public var integrationId: String
        public let scope: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.Scope

        public init(configurationId: String, createdAt: Double, createdBy: String, integrationId: String) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = .integrationAutomationBypass
        }

        private init(
            configurationId: String,
            createdAt: Double,
            createdBy: String,
            integrationId: String,
            scope: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.Scope
        ) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = scope
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass.Scope

        public init(appId: String, createdAt: Double, createdBy: String) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .appAutomationBypass
        }

        private init(appId: String, createdAt: Double, createdBy: String, scope: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass.Scope) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass.Scope
        @Named("isEnvVar")
        public var isEnvVar: Bool?
        public var note: String?

        public init(createdAt: Double, createdBy: String, isEnvVar: Bool? = nil, note: String? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.isEnvVar = isEnvVar
            self.note = note
            self.scope = .automationBypass
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass.Scope, isEnvVar: Bool?, note: String?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case integrationAutomationBypass(VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.IntegrationAutomationBypass)
        indirect case appAutomationBypass(VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AppAutomationBypass)
        indirect case automationBypass(VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update.ProtectionBypass.AutomationBypass)
        case other(JSON)
    }
}
