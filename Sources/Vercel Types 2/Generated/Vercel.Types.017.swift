import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case integrationAutomationBypass(Vercel.ProtectionBypass.IntegrationAutomationBypass)
        indirect case appAutomationBypass(Vercel.ProtectionBypass.AppAutomationBypass)
        indirect case automationBypass(Vercel.ProtectionBypass.AutomationBypass)
        case other(JSON)
    }
}

extension Vercel.ProtectionBypass.IntegrationAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass.IntegrationAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAutomationBypass = "integration-automation-bypass"
    }
}

extension Vercel.ProtectionBypass.AppAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass.AppAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appAutomationBypass = "app-automation-bypass"
    }
}

extension Vercel.ProtectionBypass.AutomationBypass.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass.AutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automationBypass = "automation-bypass"
    }
}

extension Vercel.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("integration-automation-bypass") {
                    return .integrationAutomationBypass(try Vercel.ProtectionBypass.IntegrationAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("app-automation-bypass") { return .appAutomationBypass(try Vercel.ProtectionBypass.AppAutomationBypass.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("automation-bypass") { return .automationBypass(try Vercel.ProtectionBypass.AutomationBypass.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationAutomationBypass(let value): try Vercel.ProtectionBypass.IntegrationAutomationBypass.coder.json(value)
                case .appAutomationBypass(let value): try Vercel.ProtectionBypass.AppAutomationBypass.coder.json(value)
                case .automationBypass(let value): try Vercel.ProtectionBypass.AutomationBypass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ProtectionBypass {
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
        public let scope: Vercel.ProtectionBypass.IntegrationAutomationBypass.Scope

        public init(configurationId: String, createdAt: Double, createdBy: String, integrationId: String) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = .integrationAutomationBypass
        }

        private init(configurationId: String, createdAt: Double, createdBy: String, integrationId: String, scope: Vercel.ProtectionBypass.IntegrationAutomationBypass.Scope) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = scope
        }
    }
}

extension Vercel.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: Vercel.ProtectionBypass.AppAutomationBypass.Scope

        public init(appId: String, createdAt: Double, createdBy: String) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .appAutomationBypass
        }

        private init(appId: String, createdAt: Double, createdBy: String, scope: Vercel.ProtectionBypass.AppAutomationBypass.Scope) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension Vercel.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: Vercel.ProtectionBypass.AutomationBypass.Scope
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

        private init(createdAt: Double, createdBy: String, scope: Vercel.ProtectionBypass.AutomationBypass.Scope, isEnvVar: Bool?, note: String?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}
