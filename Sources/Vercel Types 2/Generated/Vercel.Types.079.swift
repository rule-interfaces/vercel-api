public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: Int64
        public var slug: String
        public var name: String?

        public init(type: String, id: Int64, slug: String, name: String? = nil) {
            self.type = type
            self.id = id
            self.slug = slug
            self.name = name
        }
    }
}
