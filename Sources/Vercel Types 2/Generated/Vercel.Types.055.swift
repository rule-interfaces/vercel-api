import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mappings: Hashable, Sendable, JSON.Coded {
        @Named("gatewayModelSlug")
        public var gatewayModelSlug: String
        @Named("customModelId")
        public var customModelId: String

        public init(gatewayModelSlug: String, customModelId: String) {
            self.gatewayModelSlug = gatewayModelSlug
            self.customModelId = customModelId
        }
    }
}
