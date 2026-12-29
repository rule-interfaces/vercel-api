import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rulesets2: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: Vercel.Action3?

        public init(active: Bool, conditionGroup: [Vercel.ConditionGroup], id: String, name: String, description: String? = nil, action: Vercel.Action3? = nil) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}
