import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}
