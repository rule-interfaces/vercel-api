import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerOrganization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String
        public var name: String
        @Named("logoUrl")
        public var logoUrl: String?

        public init(id: String, slug: String, name: String, logoUrl: String? = nil) {
            self.id = id
            self.slug = slug
            self.name = name
            self.logoUrl = logoUrl
        }
    }
}
