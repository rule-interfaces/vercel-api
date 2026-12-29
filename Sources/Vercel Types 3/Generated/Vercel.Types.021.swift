import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data5: Hashable, Sendable, JSON.Coded {
        public var rules: [Vercel.Data5.Rules]?
        public var include: [String: [String: [Vercel.Targets2]]]?
        public var exclude: [String: [String: [Vercel.Targets2]]]?

        public init(rules: [Vercel.Data5.Rules]? = nil, include: [String: [String: [Vercel.Targets2]]]? = nil, exclude: [String: [String: [Vercel.Targets2]]]? = nil) {
            self.rules = rules
            self.include = include
            self.exclude = exclude
        }
    }
}

extension Vercel.Data5.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "passPromille"]) { return .base(try Vercel.Data5.Rules.Outcome.Base.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type"]) { return .object(try Vercel.Data5.Rules.Outcome.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Data5.Rules.Outcome.Object.coder.json(value)
                case .base(let value): try Vercel.Data5.Rules.Outcome.Base.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Data5.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension Vercel.Data5.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: Vercel.Base2
        @Named("passPromille")
        public var passPromille: Double

        public init(type: JSON, base: Vercel.Base2, passPromille: Double) {
            self.type = type
            self.base = base
            self.passPromille = passPromille
        }
    }
}

extension Vercel.Data5.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Data5.Rules.Outcome.Object)
        indirect case base(Vercel.Data5.Rules.Outcome.Base)
        case other(JSON)
    }
}

extension Vercel.Data5 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [Vercel.Conditions3]
        public var outcome: Vercel.Data5.Rules.Outcome

        public init(id: String, conditions: [Vercel.Conditions3], outcome: Vercel.Data5.Rules.Outcome) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}
