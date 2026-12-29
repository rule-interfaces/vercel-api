public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team2: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String
        public var avatar: String?

        public init(id: String, name: String, slug: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.slug = slug
            self.avatar = avatar
        }
    }
}
