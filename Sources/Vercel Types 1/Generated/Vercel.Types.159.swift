import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration2: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        public var id: String
        public var name: String
        public var slug: String

        public init(configurationId: String, id: String, name: String, slug: String) {
            self.configurationId = configurationId
            self.id = id
            self.name = name
            self.slug = slug
        }
    }
}
