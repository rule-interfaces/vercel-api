import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variantId(Vercel.Outcome.VariantId)
        indirect case weights(Vercel.Outcome.Weights)
        indirect case startTimestamp(Vercel.Outcome.StartTimestamp)
        case other(JSON)
    }
}

extension Vercel.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension Vercel.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try Vercel.Outcome.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) { return .weights(try Vercel.Outcome.Weights.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) { return .variantId(try Vercel.Outcome.VariantId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try Vercel.Outcome.VariantId.coder.json(value)
                case .weights(let value): try Vercel.Outcome.Weights.coder.json(value)
                case .startTimestamp(let value): try Vercel.Outcome.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: Vercel.Base2
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(type: JSON, base: Vercel.Base2, weights: [String: Double], defaultVariantId: String) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension Vercel.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: Vercel.Base2
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [Vercel.Outcome.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: Vercel.Base2,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [Vercel.Outcome.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}
