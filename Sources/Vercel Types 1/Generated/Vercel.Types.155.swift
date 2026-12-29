import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credential: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("providerSlug")
        public var providerSlug: String

        public init(id: String, name: String, providerSlug: String) {
            self.id = id
            self.name = name
            self.providerSlug = providerSlug
        }
    }
}
