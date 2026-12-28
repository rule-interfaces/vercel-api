public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetDefaultList: Hashable, Sendable, JSON.Coded {
        public var defaults: [Vercel.AiGatewayBudgetDefault]

        public init(defaults: [Vercel.AiGatewayBudgetDefault]) {
            self.defaults = defaults
        }
    }
}
