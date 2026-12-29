import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata2: Hashable, Sendable, JSON.Coded {
        @Named("itemsBytes")
        public var itemsBytes: Double?
        @Named("itemsCount")
        public var itemsCount: Double?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(itemsBytes: Double? = nil, itemsCount: Double? = nil, updatedAt: String? = nil, updatedBy: String? = nil) {
            self.itemsBytes = itemsBytes
            self.itemsCount = itemsCount
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
