public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironments: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String

        public init(id: String, slug: String) {
            self.id = id
            self.slug = slug
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String

        public init(id: String, name: String, slug: String) {
            self.id = id
            self.name = name
            self.slug = slug
        }
    }
}
