import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum AiGatewayEvaluationFallbackCondition: Hashable, Sendable, JSON.Coded {
        indirect case confidenceBelow(Vercel.AiGatewayEvaluationFallbackCondition.ConfidenceBelow)
        indirect case probabilityBetween(Vercel.AiGatewayEvaluationFallbackCondition.ProbabilityBetween)
        indirect case any(Vercel.AiGatewayEvaluationFallbackCondition.`Any`)
        indirect case all(Vercel.AiGatewayEvaluationFallbackCondition.All)
        indirect case atLeast(Vercel.AiGatewayEvaluationFallbackCondition.AtLeast)
        case other(JSON)
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition.AtLeast {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AtLeastValue: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.AiGatewayEvaluationFallbackCondition]
        public var count: Double

        public init(conditions: [Vercel.AiGatewayEvaluationFallbackCondition], count: Double) {
            self.conditions = conditions
            self.count = count
        }
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["confidenceBelow"]) { return .confidenceBelow(try Vercel.AiGatewayEvaluationFallbackCondition.ConfidenceBelow.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["probabilityBetween"]) { return .probabilityBetween(try Vercel.AiGatewayEvaluationFallbackCondition.ProbabilityBetween.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["any"]) { return .any(try Vercel.AiGatewayEvaluationFallbackCondition.`Any`.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["all"]) { return .all(try Vercel.AiGatewayEvaluationFallbackCondition.All.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["atLeast"]) { return .atLeast(try Vercel.AiGatewayEvaluationFallbackCondition.AtLeast.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .confidenceBelow(let value): try Vercel.AiGatewayEvaluationFallbackCondition.ConfidenceBelow.coder.json(value)
                case .probabilityBetween(let value): try Vercel.AiGatewayEvaluationFallbackCondition.ProbabilityBetween.coder.json(value)
                case .any(let value): try Vercel.AiGatewayEvaluationFallbackCondition.`Any`.coder.json(value)
                case .all(let value): try Vercel.AiGatewayEvaluationFallbackCondition.All.coder.json(value)
                case .atLeast(let value): try Vercel.AiGatewayEvaluationFallbackCondition.AtLeast.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfidenceBelow: Hashable, Sendable, JSON.Coded {
        @Named("confidenceBelow")
        public var confidenceBelow: Double
        public var question: String?

        public init(confidenceBelow: Double, question: String? = nil) {
            self.confidenceBelow = confidenceBelow
            self.question = question
        }
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProbabilityBetween: Hashable, Sendable, JSON.Coded {
        @Named("probabilityBetween")
        public var probabilityBetween: [Double]
        public var question: String?

        public init(probabilityBetween: [Double], question: String? = nil) {
            self.probabilityBetween = probabilityBetween
            self.question = question
        }
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct `Any`: Hashable, Sendable, JSON.Coded {
        public var any: [Vercel.AiGatewayEvaluationFallbackCondition]

        public init(any: [Vercel.AiGatewayEvaluationFallbackCondition]) {
            self.any = any
        }
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public var all: [Vercel.AiGatewayEvaluationFallbackCondition]

        public init(all: [Vercel.AiGatewayEvaluationFallbackCondition]) {
            self.all = all
        }
    }
}

extension Vercel.AiGatewayEvaluationFallbackCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AtLeast: Hashable, Sendable, JSON.Coded {
        @Named("atLeast")
        public var atLeast: Vercel.AiGatewayEvaluationFallbackCondition.AtLeast.AtLeastValue

        public init(atLeast: Vercel.AiGatewayEvaluationFallbackCondition.AtLeast.AtLeastValue) {
            self.atLeast = atLeast
        }
    }
}
