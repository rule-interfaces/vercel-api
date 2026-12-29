import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: Vercel.DefaultResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: Vercel.DefaultResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: Vercel.DefaultResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: Vercel.DefaultResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: Vercel.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: Vercel.DefaultResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: Vercel.DefaultResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: Vercel.DefaultResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: Vercel.DefaultResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: Vercel.DefaultResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: Vercel.DefaultResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: Vercel.DefaultResourceConfig.BuildMachineSelection? = nil,
            buildQueue: Vercel.BuildQueue? = nil,
            elasticBuildMachine: Vercel.DefaultResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: Vercel.DefaultResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: Vercel.DefaultResourceConfig.BuildMachineType? = nil
        ) {
            self.functionDefaultRegions = functionDefaultRegions
            self.buildMachine = buildMachine
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.buildMachineSelection = buildMachineSelection
            self.buildQueue = buildQueue
            self.elasticBuildMachine = elasticBuildMachine
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.enableFunctionsBeta = enableFunctionsBeta
            self.fluid = fluid
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.isNsnbDisabled = isNsnbDisabled
            self.buildMachineType = buildMachineType
        }
    }
}

extension Vercel.DefaultResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arm64": .arm64
            case "x86_64": .x8664
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arm64: "arm64"
        case .x8664: "x86_64"
        case .other(let value): value
        }
    }
}

extension Vercel.DefaultResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension Vercel.DefaultResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic-floor": .basicFloor
            case "build-timeout-failure": .buildTimeoutFailure
            case "enospc-failure": .enospcFailure
            case "enterprise-floor": .enterpriseFloor
            case "high-peak-disk": .highPeakDisk
            case "high-peak-memory": .highPeakMemory
            case "long-build-duration": .longBuildDuration
            case "low-utilization": .lowUtilization
            case "oom-failure": .oomFailure
            case "short-build-duration": .shortBuildDuration
            case "sustained-high-cpu": .sustainedHighCpu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicFloor: "basic-floor"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .enospcFailure: "enospc-failure"
        case .enterpriseFloor: "enterprise-floor"
        case .highPeakDisk: "high-peak-disk"
        case .highPeakMemory: "high-peak-memory"
        case .longBuildDuration: "long-build-duration"
        case .lowUtilization: "low-utilization"
        case .oomFailure: "oom-failure"
        case .shortBuildDuration: "short-build-duration"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .other(let value): value
        }
    }
}

extension Vercel.DefaultResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "downgrade": .downgrade
            case "upgrade": .upgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .downgrade: "downgrade"
        case .upgrade: "upgrade"
        case .other(let value): value
        }
    }
}

extension Vercel.DefaultResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension Vercel.DefaultResourceConfig.BuildMachineSelection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elastic": .elastic
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elastic: "elastic"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") { return .standard(try Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json)) }
                if json.isObject && json["label"] == .string("enhanced") { return .enhanced(try Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json)) }
                if json.isObject && json["label"] == .string("14cpu-28gb") { return ._14Cpu28Gb(try Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json)) }
                if json.isObject && json["label"] == .string("turbo") { return .turbo(try Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension Vercel.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension Vercel.DefaultResourceConfig.FunctionDefaultMemoryType {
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

extension Vercel.DefaultResourceConfig.BuildMachineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "elastic": .elastic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .elastic: "elastic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension Vercel.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: Vercel.DefaultResourceConfig.BuildMachine.Architecture?

        public init(architecture: Vercel.DefaultResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension Vercel.DefaultResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicFloor
        case buildTimeoutFailure
        case enospcFailure
        case enterpriseFloor
        case highPeakDisk
        case highPeakMemory
        case longBuildDuration
        case lowUtilization
        case oomFailure
        case shortBuildDuration
        case sustainedHighCpu
        case other(String)
    }
}

extension Vercel.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: Vercel.DefaultResourceConfig.BuildMachineElasticTransition.Direction

        public init(algorithmVersion: String, at: Double, direction: Vercel.DefaultResourceConfig.BuildMachineElasticTransition.Direction) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension Vercel.DefaultResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension Vercel.DefaultResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(Vercel.DefaultResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(Vercel.DefaultResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(Vercel.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(Vercel.DefaultResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension Vercel.DefaultResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension Vercel.DefaultResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}
