import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemQuantities: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var quantity: Double
        @Named("resourceIds")
        public var resourceIds: [String]?

        public init(planItemId: String, quantity: Double, resourceIds: [String]? = nil) {
            self.planItemId = planItemId
            self.quantity = quantity
            self.resourceIds = resourceIds
        }
    }
}
