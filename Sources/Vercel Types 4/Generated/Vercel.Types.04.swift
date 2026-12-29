import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var `fallthrough`: Vercel.Fallthrough
        @Named("pausedOutcome")
        public var pausedOutcome: Vercel.Environments.PausedOutcome
        public var rules: [Vercel.Environments.Rules]
        public var reuse: Vercel.Environments.Reuse?
        public var revision: Double?
        public var targets: [String: [String: [String: [Vercel.Targets]]]]?

        public init(
            active: Bool,
            fallthrough: Vercel.Fallthrough,
            pausedOutcome: Vercel.Environments.PausedOutcome,
            rules: [Vercel.Environments.Rules],
            reuse: Vercel.Environments.Reuse? = nil,
            revision: Double? = nil,
            targets: [String: [String: [String: [Vercel.Targets]]]]? = nil
        ) {
            self.active = active
            self.`fallthrough` = `fallthrough`
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.reuse = reuse
            self.revision = revision
            self.targets = targets
        }
    }
}

extension Vercel.Environments.PausedOutcome.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Environments.PausedOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension Vercel.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Environments.PausedOutcome.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: Vercel.Environments.PausedOutcome.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Environments {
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

extension Vercel.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.Conditions]
        public var id: String
        public var outcome: Vercel.Fallthrough

        public init(conditions: [Vercel.Conditions], id: String, outcome: Vercel.Fallthrough) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}
