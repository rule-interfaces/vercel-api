import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Vercel.Models.Object)
        case other(JSON)
    }
}

extension Vercel.Models.Object.When {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AtLeast: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var conditions: [JSON]

        public init(count: Int64, conditions: [JSON]) {
            self.count = count
            self.conditions = conditions
        }
    }
}

extension Vercel.Models.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var question: String?
        @Named("confidenceBelow")
        public var confidenceBelow: Double?
        @Named("probabilityBetween")
        public var probabilityBetween: [Double]?
        public var any: [JSON]?
        public var all: [JSON]?
        @Named("atLeast")
        public var atLeast: Vercel.Models.Object.When.AtLeast?

        public init(
            question: String? = nil,
            confidenceBelow: Double? = nil,
            probabilityBetween: [Double]? = nil,
            any: [JSON]? = nil,
            all: [JSON]? = nil,
            atLeast: Vercel.Models.Object.When.AtLeast? = nil
        ) {
            self.question = question
            self.confidenceBelow = confidenceBelow
            self.probabilityBetween = probabilityBetween
            self.any = any
            self.all = all
            self.atLeast = atLeast
        }
    }
}

extension Vercel.Models {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["model", "when"]) { return .object(try Vercel.Models.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Vercel.Models.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var when: Vercel.Models.Object.When

        public init(model: String, when: Vercel.Models.Object.When) {
            self.model = model
            self.when = when
        }
    }
}
