import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerimeterMetadata: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var version: Double

        public init(createdAt: String, id: String, name: String, ownerId: String, version: Double) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.version = version
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct Pagination3: Hashable, Sendable, JSON.Coded {
        @Named("hasMore")
        public var hasMore: Bool
        @Named("nextCursor")
        public var nextCursor: String?

        public init(hasMore: Bool, nextCursor: String? = nil) {
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
