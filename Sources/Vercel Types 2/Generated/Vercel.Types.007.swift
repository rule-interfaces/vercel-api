import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemPrices: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var price: Vercel.PlanItemPrices.Price

        public init(planItemId: String, price: Vercel.PlanItemPrices.Price) {
            self.planItemId = planItemId
            self.price = price
        }
    }
}

extension Vercel.PlanItemPrices.Price.Model {
    public var description: String { rawValue }
}

extension Vercel.PlanItemPrices.Price {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unit
    }
}

extension Vercel.PlanItemPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public let model: Vercel.PlanItemPrices.Price.Model
        @Named("unitAmount")
        public var unitAmount: String

        public init(unitAmount: String) {
            self.unitAmount = unitAmount
            self.model = .unit
        }

        private init(model: Vercel.PlanItemPrices.Price.Model, unitAmount: String) {
            self.model = model
            self.unitAmount = unitAmount
        }
    }
}
