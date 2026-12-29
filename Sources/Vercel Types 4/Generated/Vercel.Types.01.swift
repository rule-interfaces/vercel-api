public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRouterList: Hashable, Sendable, JSON.Coded {
        public var routers: [Vercel.AiGatewayVirtualModelConfig]

        public init(routers: [Vercel.AiGatewayVirtualModelConfig]) {
            self.routers = routers
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct StageRedirectsReply: Hashable, Sendable, JSON.Coded {
        public var version: Vercel.Version
        public var alias: String?

        public init(version: Vercel.Version, alias: String? = nil) {
            self.version = version
            self.alias = alias
        }
    }
}
