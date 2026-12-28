import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts6.V1.Installations.Resources.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalConfig: GlobalConfig.Interface, Sendable {
        public protocol Interface {
            func get(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Get
            func replace(
                integrationConfigurationId: String,
                resourceId: String,
                _ request: VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Replace
            func head(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/global-config"
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/global-config"
        HTTP.Body.json(VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Request.Replace.self)
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/global-config"
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: JSON

        public init(data: JSON) {
            self.data = data
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig {
    public enum Reply {}
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var items: [String: Vercel.GlobalConfigItemValue]
        @Named("updatedAt")
        public var updatedAt: Double
        public var purpose: VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Get.Purpose?

        public init(
            digest: String,
            items: [String: Vercel.GlobalConfigItemValue],
            updatedAt: Double,
            purpose: VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Get.Purpose? = nil
        ) {
            self.digest = digest
            self.items = items
            self.updatedAt = updatedAt
            self.purpose = purpose
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var items: [String: Vercel.GlobalConfigItemValue]
        @Named("updatedAt")
        public var updatedAt: Double
        public var purpose: VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Replace.Purpose?

        public init(
            digest: String,
            items: [String: Vercel.GlobalConfigItemValue],
            updatedAt: Double,
            purpose: VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Replace.Purpose? = nil
        ) {
            self.digest = digest
            self.items = items
            self.updatedAt = updatedAt
            self.purpose = purpose
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Get.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "experimentation": .experimentation
            case "flags": .flags
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .experimentation: "experimentation"
        case .flags: "flags"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Get {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experimentation
        case flags
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Replace.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "experimentation": .experimentation
            case "flags": .flags
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .experimentation: "experimentation"
        case .flags: "flags"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig.Reply.Replace {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experimentation
        case flags
        case other(String)
    }
}
