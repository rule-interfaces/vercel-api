public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateModel: Hashable, Sendable, JSON.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}
