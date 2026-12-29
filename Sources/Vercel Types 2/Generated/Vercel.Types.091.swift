import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project2: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("defaultBranch")
        public var defaultBranch: String?
        public var name: String?
        public var namespace: String?
        public var path: String?
        public var url: String?

        public init(id: String, defaultBranch: String? = nil, name: String? = nil, namespace: String? = nil, path: String? = nil, url: String? = nil) {
            self.id = id
            self.defaultBranch = defaultBranch
            self.name = name
            self.namespace = namespace
            self.path = path
            self.url = url
        }
    }
}
