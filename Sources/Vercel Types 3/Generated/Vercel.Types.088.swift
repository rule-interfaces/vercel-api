import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("functionMemoryType")
        public var functionMemoryType: Vercel.Config.FunctionMemoryType
        @Named("functionType")
        public var functionType: Vercel.Config.FunctionType
        @Named("functionTimeout")
        public var functionTimeout: Double?
        @Named("isUsingActiveCPU")
        public var isUsingActiveCpu: Bool?
        @Named("resourceConfig")
        public var resourceConfig: Vercel.Config.ResourceConfig?
        @Named("secureComputeFallbackRegion")
        public var secureComputeFallbackRegion: String?
        @Named("secureComputePrimaryRegion")
        public var secureComputePrimaryRegion: String?
        public var version: Double?

        public init(
            functionMemoryType: Vercel.Config.FunctionMemoryType,
            functionType: Vercel.Config.FunctionType,
            functionTimeout: Double? = nil,
            isUsingActiveCpu: Bool? = nil,
            resourceConfig: Vercel.Config.ResourceConfig? = nil,
            secureComputeFallbackRegion: String? = nil,
            secureComputePrimaryRegion: String? = nil,
            version: Double? = nil
        ) {
            self.functionMemoryType = functionMemoryType
            self.functionType = functionType
            self.functionTimeout = functionTimeout
            self.isUsingActiveCpu = isUsingActiveCpu
            self.resourceConfig = resourceConfig
            self.secureComputeFallbackRegion = secureComputeFallbackRegion
            self.secureComputePrimaryRegion = secureComputePrimaryRegion
            self.version = version
        }
    }
}

extension Vercel.Config.FunctionMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "performance": .performance
            case "performance_xl": .performanceXl
            case "standard": .standard
            case "standard_legacy": .standardLegacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .standard: "standard"
        case .standardLegacy: "standard_legacy"
        case .other(let value): value
        }
    }
}

extension Vercel.Config.FunctionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fluid": .fluid
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fluid: "fluid"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Vercel.Config.ResourceConfig.ElasticConcurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_SETTING": .projectSetting
            case "SKIP_QUEUE": .skipQueue
            case "TEAM_SETTING": .teamSetting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectSetting: "PROJECT_SETTING"
        case .skipQueue: "SKIP_QUEUE"
        case .teamSetting: "TEAM_SETTING"
        case .other(let value): value
        }
    }
}

extension Vercel.Config.ResourceConfig.BuildMachine.PurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "14cpu-28gb": ._14Cpu28Gb
            case "basic": .basic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._14Cpu28Gb: "14cpu-28gb"
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension Vercel.Config.ResourceConfig.BuildMachine {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _14Cpu28Gb
        case basic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension Vercel.Config.ResourceConfig {
    public enum ElasticConcurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectSetting
        case skipQueue
        case teamSetting
        case other(String)
    }
}

extension Vercel.Config.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public var purchaseType: Vercel.Config.ResourceConfig.BuildMachine.PurchaseType?

        public init(purchaseType: Vercel.Config.ResourceConfig.BuildMachine.PurchaseType? = nil) {
            self.purchaseType = purchaseType
        }
    }
}

extension Vercel.Config {
    public enum FunctionMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension Vercel.Config {
    public enum FunctionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fluid
        case standard
        case other(String)
    }
}

extension Vercel.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildQueue")
        public var buildQueue: Vercel.BuildQueue?
        @Named("elasticConcurrency")
        public var elasticConcurrency: Vercel.Config.ResourceConfig.ElasticConcurrency?
        @Named("buildMachine")
        public var buildMachine: Vercel.Config.ResourceConfig.BuildMachine?

        public init(buildQueue: Vercel.BuildQueue? = nil, elasticConcurrency: Vercel.Config.ResourceConfig.ElasticConcurrency? = nil, buildMachine: Vercel.Config.ResourceConfig.BuildMachine? = nil) {
            self.buildQueue = buildQueue
            self.elasticConcurrency = elasticConcurrency
            self.buildMachine = buildMachine
        }
    }
}
