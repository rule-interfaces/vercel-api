import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var npm: JSON?
        @Named("aiGateway")
        public var aiGateway: JSON?

        public init(npm: JSON? = nil, aiGateway: JSON? = nil) {
            self.npm = npm
            self.aiGateway = aiGateway
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeepLastSnapshots: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var expiration: Int64?
        @Named("deleteEvicted")
        public var deleteEvicted: Bool?

        public init(count: Int64, expiration: Int64? = nil, deleteEvicted: Bool? = nil) {
            self.count = count
            self.expiration = expiration
            self.deleteEvicted = deleteEvicted
        }
    }
}
