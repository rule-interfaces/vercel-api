import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachine")
        public var buildMachine: Vercel.ResourceConfig.BuildMachine?

        public init(buildMachine: Vercel.ResourceConfig.BuildMachine? = nil) {
            self.buildMachine = buildMachine
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic.MachineSelectionType {
    public var description: String { rawValue }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic.PurchaseType {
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

extension Vercel.ResourceConfig.BuildMachine.Elastic.Architecture {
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

extension Vercel.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "enhanced": .enhanced
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic.SelectionSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deployment-override": .deploymentOverride
            case "elastic-algorithm": .elasticAlgorithm
            case "plan-default": .planDefault
            case "project-setting": .projectSetting
            case "team-entitlement": .teamEntitlement
            case "team-setting": .teamSetting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploymentOverride: "deployment-override"
        case .elasticAlgorithm: "elastic-algorithm"
        case .planDefault: "plan-default"
        case .projectSetting: "project-setting"
        case .teamEntitlement: "team-entitlement"
        case .teamSetting: "team-setting"
        case .other(let value): value
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic {
    public enum MachineSelectionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elastic
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _14Cpu28Gb
        case basic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic {
    public enum DefaultPurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case none
        case standard
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Elastic {
    public enum SelectionSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentOverride
        case elasticAlgorithm
        case planDefault
        case projectSetting
        case teamEntitlement
        case teamSetting
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed.PurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed.Architecture {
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

extension Vercel.ResourceConfig.BuildMachine.Fixed.DefaultPurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "enhanced": .enhanced
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed.SelectionSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deployment-override": .deploymentOverride
            case "elastic-algorithm": .elasticAlgorithm
            case "plan-default": .planDefault
            case "project-setting": .projectSetting
            case "team-entitlement": .teamEntitlement
            case "team-setting": .teamSetting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploymentOverride: "deployment-override"
        case .elasticAlgorithm: "elastic-algorithm"
        case .planDefault: "plan-default"
        case .projectSetting: "project-setting"
        case .teamEntitlement: "team-entitlement"
        case .teamSetting: "team-setting"
        case .other(let value): value
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed {
    public enum DefaultPurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case none
        case standard
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine.Fixed {
    public enum SelectionSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentOverride
        case elasticAlgorithm
        case planDefault
        case projectSetting
        case teamEntitlement
        case teamSetting
        case other(String)
    }
}

extension Vercel.ResourceConfig.BuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["machineSelectionType"] == .string("elastic") { return .elastic(try Vercel.ResourceConfig.BuildMachine.Elastic.coder.parse(json: json)) }
                if json.isObject { return .fixed(try Vercel.ResourceConfig.BuildMachine.Fixed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .elastic(let value): try Vercel.ResourceConfig.BuildMachine.Elastic.coder.json(value)
                case .fixed(let value): try Vercel.ResourceConfig.BuildMachine.Fixed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ResourceConfig.BuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Elastic: Hashable, Sendable, JSON.Coded {
        @Named("machineSelectionType")
        public let machineSelectionType: Vercel.ResourceConfig.BuildMachine.Elastic.MachineSelectionType
        @Named("purchaseType")
        public var purchaseType: Vercel.ResourceConfig.BuildMachine.Elastic.PurchaseType?
        public var architecture: Vercel.ResourceConfig.BuildMachine.Elastic.Architecture?
        public var cores: Double?
        @Named("defaultPurchaseType")
        public var defaultPurchaseType: Vercel.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType?
        public var memory: Double?
        @Named("selectionSource")
        public var selectionSource: Vercel.ResourceConfig.BuildMachine.Elastic.SelectionSource?

        public init(
            purchaseType: Vercel.ResourceConfig.BuildMachine.Elastic.PurchaseType? = nil,
            architecture: Vercel.ResourceConfig.BuildMachine.Elastic.Architecture? = nil,
            cores: Double? = nil,
            defaultPurchaseType: Vercel.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType? = nil,
            memory: Double? = nil,
            selectionSource: Vercel.ResourceConfig.BuildMachine.Elastic.SelectionSource? = nil
        ) {
            self.purchaseType = purchaseType
            self.architecture = architecture
            self.cores = cores
            self.defaultPurchaseType = defaultPurchaseType
            self.memory = memory
            self.selectionSource = selectionSource
            self.machineSelectionType = .elastic
        }

        private init(
            machineSelectionType: Vercel.ResourceConfig.BuildMachine.Elastic.MachineSelectionType,
            purchaseType: Vercel.ResourceConfig.BuildMachine.Elastic.PurchaseType?,
            architecture: Vercel.ResourceConfig.BuildMachine.Elastic.Architecture?,
            cores: Double?,
            defaultPurchaseType: Vercel.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType?,
            memory: Double?,
            selectionSource: Vercel.ResourceConfig.BuildMachine.Elastic.SelectionSource?
        ) {
            self.machineSelectionType = machineSelectionType
            self.purchaseType = purchaseType
            self.architecture = architecture
            self.cores = cores
            self.defaultPurchaseType = defaultPurchaseType
            self.memory = memory
            self.selectionSource = selectionSource
        }
    }
}

extension Vercel.ResourceConfig.BuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fixed: Hashable, Sendable, JSON.Coded {
        @Named("machineSelectionType")
        public var machineSelectionType: String?
        @Named("purchaseType")
        public var purchaseType: Vercel.ResourceConfig.BuildMachine.Fixed.PurchaseType?
        public var architecture: Vercel.ResourceConfig.BuildMachine.Fixed.Architecture?
        public var cores: Double?
        @Named("defaultPurchaseType")
        public var defaultPurchaseType: Vercel.ResourceConfig.BuildMachine.Fixed.DefaultPurchaseType?
        public var memory: Double?
        @Named("selectionSource")
        public var selectionSource: Vercel.ResourceConfig.BuildMachine.Fixed.SelectionSource?

        public init(
            machineSelectionType: String? = nil,
            purchaseType: Vercel.ResourceConfig.BuildMachine.Fixed.PurchaseType? = nil,
            architecture: Vercel.ResourceConfig.BuildMachine.Fixed.Architecture? = nil,
            cores: Double? = nil,
            defaultPurchaseType: Vercel.ResourceConfig.BuildMachine.Fixed.DefaultPurchaseType? = nil,
            memory: Double? = nil,
            selectionSource: Vercel.ResourceConfig.BuildMachine.Fixed.SelectionSource? = nil
        ) {
            self.machineSelectionType = machineSelectionType
            self.purchaseType = purchaseType
            self.architecture = architecture
            self.cores = cores
            self.defaultPurchaseType = defaultPurchaseType
            self.memory = memory
            self.selectionSource = selectionSource
        }
    }
}

extension Vercel.ResourceConfig {
    public enum BuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case elastic(Vercel.ResourceConfig.BuildMachine.Elastic)
        indirect case fixed(Vercel.ResourceConfig.BuildMachine.Fixed)
        case other(JSON)
    }
}
