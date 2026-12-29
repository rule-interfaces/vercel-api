import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewConnectConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("buildsEnabled")
        public var buildsEnabled: Bool
        @Named("connectConfigurationId")
        public var connectConfigurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("envId")
        public var envId: Vercel.NewConnectConfigurations.EnvId
        public var passive: Bool
        @Named("updatedAt")
        public var updatedAt: Double
        public var aws: Vercel.NewConnectConfigurations.Aws?
        public var dc: String?

        public init(
            buildsEnabled: Bool,
            connectConfigurationId: String,
            createdAt: Double,
            envId: Vercel.NewConnectConfigurations.EnvId,
            passive: Bool,
            updatedAt: Double,
            aws: Vercel.NewConnectConfigurations.Aws? = nil,
            dc: String? = nil
        ) {
            self.buildsEnabled = buildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.createdAt = createdAt
            self.envId = envId
            self.passive = passive
            self.updatedAt = updatedAt
            self.aws = aws
            self.dc = dc
        }
    }
}

extension Vercel.NewConnectConfigurations.EnvId.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.NewConnectConfigurations.EnvId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("preview"), .string("production")].contains(json) { return .choice(try Vercel.NewConnectConfigurations.EnvId.Choice.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Vercel.NewConnectConfigurations.EnvId.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.NewConnectConfigurations.EnvId {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.NewConnectConfigurations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aws: Hashable, Sendable, JSON.Coded {
        @Named("subnetIds")
        public var subnetIds: [String]
        @Named("securityGroupId")
        public var securityGroupId: String?

        public init(subnetIds: [String], securityGroupId: String? = nil) {
            self.subnetIds = subnetIds
            self.securityGroupId = securityGroupId
        }
    }
}

extension Vercel.NewConnectConfigurations {
    public enum EnvId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Vercel.NewConnectConfigurations.EnvId.Choice)
        case other(JSON)
    }
}
