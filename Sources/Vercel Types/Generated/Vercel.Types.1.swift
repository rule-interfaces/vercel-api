public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRouterList: Hashable, Sendable, JSON.Coded {
        public var routers: [Vercel.AiGatewayVirtualModelConfig]

        public init(routers: [Vercel.AiGatewayVirtualModelConfig]) {
            self.routers = routers
        }
    }
}
