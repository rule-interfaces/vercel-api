import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake)
    public struct AiGatewayVirtualModelConfigList: Hashable, Sendable, JSON.Coded {
        @Named("virtualModelConfigs")
        public var virtualModelConfigs: [Vercel.AiGatewayVirtualModelConfig]
        public var cursor: String?

        public init(virtualModelConfigs: [Vercel.AiGatewayVirtualModelConfig], cursor: String? = nil) {
            self.virtualModelConfigs = virtualModelConfigs
            self.cursor = cursor
        }
    }
}
