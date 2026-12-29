import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var exclude: [String: [String: [Vercel.Targets]]]?
        public var include: [String: [String: [Vercel.Targets]]]?
        public var rules: [Vercel.Data.Rules]?

        public init(exclude: [String: [String: [Vercel.Targets]]]? = nil, include: [String: [String: [Vercel.Targets]]]? = nil, rules: [Vercel.Data.Rules]? = nil) {
            self.exclude = exclude
            self.include = include
            self.rules = rules
        }
    }
}

extension Vercel.Data.Rules.Outcome.All.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Data.Rules.Outcome.All {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension Vercel.Data.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Data.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension Vercel.Data.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("split") { return .split(try Vercel.Data.Rules.Outcome.Split.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") { return .all(try Vercel.Data.Rules.Outcome.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try Vercel.Data.Rules.Outcome.All.coder.json(value)
                case .split(let value): try Vercel.Data.Rules.Outcome.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Data.Rules.Outcome.All.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: Vercel.Data.Rules.Outcome.All.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Base
        @Named("passPromille")
        public var passPromille: Double
        public let type: Vercel.Data.Rules.Outcome.Split.TypeValue

        public init(base: Vercel.Base, passPromille: Double) {
            self.base = base
            self.passPromille = passPromille
            self.type = .split
        }

        private init(base: Vercel.Base, passPromille: Double, type: Vercel.Data.Rules.Outcome.Split.TypeValue) {
            self.base = base
            self.passPromille = passPromille
            self.type = type
        }
    }
}

extension Vercel.Data.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case all(Vercel.Data.Rules.Outcome.All)
        indirect case split(Vercel.Data.Rules.Outcome.Split)
        case other(JSON)
    }
}

extension Vercel.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.Conditions]
        public var id: String
        public var outcome: Vercel.Data.Rules.Outcome

        public init(conditions: [Vercel.Conditions], id: String, outcome: Vercel.Data.Rules.Outcome) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}
