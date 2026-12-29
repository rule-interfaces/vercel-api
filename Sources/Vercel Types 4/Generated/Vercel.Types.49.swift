import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approved: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [Vercel.DecisionHistory]
        public var hash: String
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: Vercel.Creator5?
        public var value: String?

        public init(decisionHistory: [Vercel.DecisionHistory], hash: String, modifiedAt: Double? = nil, modifiedBy: String? = nil, modifier: Vercel.Creator5? = nil, value: String? = nil) {
            self.decisionHistory = decisionHistory
            self.hash = hash
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.value = value
        }
    }
}
