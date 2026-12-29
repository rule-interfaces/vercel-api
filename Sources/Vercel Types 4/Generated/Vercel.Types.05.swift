import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Production: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("pausedOutcome")
        public var pausedOutcome: Vercel.Production.PausedOutcome
        public var rules: [Vercel.Production.Rules]
        public var `fallthrough`: Vercel.Outcome
        public var reuse: Vercel.Production.Reuse?
        public var targets: [String: [String: [String: [Vercel.Targets2]]]]?
        public var revision: Double?

        public init(
            active: Bool,
            pausedOutcome: Vercel.Production.PausedOutcome,
            rules: [Vercel.Production.Rules],
            fallthrough: Vercel.Outcome,
            reuse: Vercel.Production.Reuse? = nil,
            targets: [String: [String: [String: [Vercel.Targets2]]]]? = nil,
            revision: Double? = nil
        ) {
            self.active = active
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.`fallthrough` = `fallthrough`
            self.reuse = reuse
            self.targets = targets
            self.revision = revision
        }
    }
}

extension Vercel.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension Vercel.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [Vercel.Conditions3]
        public var outcome: Vercel.Outcome

        public init(id: String, conditions: [Vercel.Conditions3], outcome: Vercel.Outcome) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}
