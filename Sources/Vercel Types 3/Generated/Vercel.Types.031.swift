import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalConfigItem: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("edgeConfigId")
        public var edgeConfigId: String
        public var key: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var description: String?
        public var value: Vercel.GlobalConfigItemValue?

        public init(createdAt: Double, edgeConfigId: String, key: String, updatedAt: Double, description: String? = nil, value: Vercel.GlobalConfigItemValue? = nil) {
            self.createdAt = createdAt
            self.edgeConfigId = edgeConfigId
            self.key = key
            self.updatedAt = updatedAt
            self.description = description
            self.value = value
        }
    }
}
