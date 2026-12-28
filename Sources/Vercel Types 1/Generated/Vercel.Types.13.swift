import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalConfigTokenMetadata: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("edgeConfigId")
        public var edgeConfigId: String
        public var id: String
        public var label: String
        @Named("partialToken")
        public var partialToken: String

        public init(createdAt: Double, edgeConfigId: String, id: String, label: String, partialToken: String) {
            self.createdAt = createdAt
            self.edgeConfigId = edgeConfigId
            self.id = id
            self.label = label
            self.partialToken = partialToken
        }
    }
}
