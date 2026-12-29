import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variant(Vercel.Fallthrough.Variant)
        indirect case split(Vercel.Fallthrough.Split)
        indirect case rollout(Vercel.Fallthrough.Rollout)
        case other(JSON)
    }
}

extension Vercel.Fallthrough.Variant.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Fallthrough.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension Vercel.Fallthrough.Split.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Fallthrough.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension Vercel.Fallthrough.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        public var promille: Double

        public init(durationMs: Double, promille: Double) {
            self.durationMs = durationMs
            self.promille = promille
        }
    }
}

extension Vercel.Fallthrough.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension Vercel.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") { return .rollout(try Vercel.Fallthrough.Rollout.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("split") { return .split(try Vercel.Fallthrough.Split.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("variant") { return .variant(try Vercel.Fallthrough.Variant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try Vercel.Fallthrough.Variant.coder.json(value)
                case .split(let value): try Vercel.Fallthrough.Split.coder.json(value)
                case .rollout(let value): try Vercel.Fallthrough.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Fallthrough.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: Vercel.Fallthrough.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: Vercel.Fallthrough.Split.TypeValue
        public var weights: [String: Double]

        public init(base: Vercel.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(base: Vercel.Base, defaultVariantId: String, type: Vercel.Fallthrough.Split.TypeValue, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension Vercel.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [Vercel.Fallthrough.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: Vercel.Fallthrough.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: Vercel.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [Vercel.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            finalPromille: Double? = nil
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.finalPromille = finalPromille
            self.type = .rollout
        }

        private init(
            base: Vercel.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [Vercel.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            type: Vercel.Fallthrough.Rollout.TypeValue,
            finalPromille: Double?
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.type = type
            self.finalPromille = finalPromille
        }
    }
}
