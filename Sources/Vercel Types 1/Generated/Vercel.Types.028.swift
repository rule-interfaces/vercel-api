import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake)
    public struct FlushDriveFsReply: Hashable, Sendable, JSON.Coded {
        public var revision: String?

        public init(revision: String? = nil) {
            self.revision = revision
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalConfigToken: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("edgeConfigId")
        public var edgeConfigId: String
        public var id: String
        public var label: String
        @Named("partialToken")
        public var partialToken: String
        public var token: String?

        public init(createdAt: Double, edgeConfigId: String, id: String, label: String, partialToken: String, token: String? = nil) {
            self.createdAt = createdAt
            self.edgeConfigId = edgeConfigId
            self.id = id
            self.label = label
            self.partialToken = partialToken
            self.token = token
        }
    }
}
