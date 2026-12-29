import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake)
    public struct AiGatewayRuleList: Hashable, Sendable, JSON.Coded {
        public var rules: [Vercel.AiGatewayRuleListItem]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(rules: [Vercel.AiGatewayRuleListItem], nextCursor: String? = nil) {
            self.rules = rules
            self.nextCursor = nextCursor
        }
    }
}
