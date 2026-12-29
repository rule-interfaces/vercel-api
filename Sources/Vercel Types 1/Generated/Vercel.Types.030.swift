import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEdgeConfigsReply: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var digest: String
        public var id: String
        @Named("itemCount")
        public var itemCount: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?

        public init(createdAt: Double, digest: String, id: String, itemCount: Double, ownerId: String, sizeInBytes: Double, slug: String, updatedAt: Double, createdBy: String? = nil) {
            self.createdAt = createdAt
            self.digest = digest
            self.id = id
            self.itemCount = itemCount
            self.ownerId = ownerId
            self.sizeInBytes = sizeInBytes
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
        }
    }
}
