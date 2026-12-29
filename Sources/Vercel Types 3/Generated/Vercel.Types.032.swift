import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backup: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var items: [String: Vercel.Backup.Items]
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double

        public init(digest: String, items: [String: Vercel.Backup.Items], slug: String, updatedAt: Double) {
            self.digest = digest
            self.items = items
            self.slug = slug
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Backup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var description: String?
        public var value: Vercel.GlobalConfigItemValue?

        public init(createdAt: Double, updatedAt: Double, description: String? = nil, value: Vercel.GlobalConfigItemValue? = nil) {
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.value = value
        }
    }
}
