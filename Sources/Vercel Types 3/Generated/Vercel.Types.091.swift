import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        public var affinity: Vercel.Functions.Affinity?
        public var architecture: Vercel.Functions.Architecture?
        @Named("excludeFiles")
        public var excludeFiles: String?
        @Named("functionFailoverRegions")
        public var functionFailoverRegions: [String]?
        @Named("includeFiles")
        public var includeFiles: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDuration")
        public var maxDuration: Vercel.Functions.MaxDuration?
        public var memory: Double?
        public var perimeter: String?
        public var regions: [String]?
        public var runtime: String?
        @Named("supportsCancellation")
        public var supportsCancellation: Bool?
        @Named("experimentalTriggers")
        public var experimentalTriggers: [Vercel.ExperimentalTriggers]?
        public var triggers: [Vercel.ExperimentalTriggers]?

        public init(
            affinity: Vercel.Functions.Affinity? = nil,
            architecture: Vercel.Functions.Architecture? = nil,
            excludeFiles: String? = nil,
            functionFailoverRegions: [String]? = nil,
            includeFiles: String? = nil,
            installCommand: String? = nil,
            maxConcurrency: Double? = nil,
            maxDuration: Vercel.Functions.MaxDuration? = nil,
            memory: Double? = nil,
            perimeter: String? = nil,
            regions: [String]? = nil,
            runtime: String? = nil,
            supportsCancellation: Bool? = nil,
            experimentalTriggers: [Vercel.ExperimentalTriggers]? = nil,
            triggers: [Vercel.ExperimentalTriggers]? = nil
        ) {
            self.affinity = affinity
            self.architecture = architecture
            self.excludeFiles = excludeFiles
            self.functionFailoverRegions = functionFailoverRegions
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.maxConcurrency = maxConcurrency
            self.maxDuration = maxDuration
            self.memory = memory
            self.perimeter = perimeter
            self.regions = regions
            self.runtime = runtime
            self.supportsCancellation = supportsCancellation
            self.experimentalTriggers = experimentalTriggers
            self.triggers = triggers
        }
    }
}

extension Vercel.Functions.Affinity.Mode {
    public var description: String { rawValue }
}

extension Vercel.Functions.Affinity {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strict
    }
}

extension Vercel.Functions.Architecture {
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

extension Vercel.Functions.MaxDuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("max")].contains(json) { return .max(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .max(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Functions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affinity: Hashable, Sendable, JSON.Coded {
        public let mode: Vercel.Functions.Affinity.Mode

        public init() {
            self.mode = .strict
        }

        private init(mode: Vercel.Functions.Affinity.Mode) {
            self.mode = mode
        }
    }
}

extension Vercel.Functions {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension Vercel.Functions {
    public enum MaxDuration: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case max(String)
        case other(JSON)
    }
}
