public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator6: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var email: String?
        public var username: String?

        public init(uid: String, email: String? = nil, username: String? = nil) {
            self.uid = uid
            self.email = email
            self.username = username
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment3: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meta: String?
        public var url: String?

        public init(id: String, meta: String? = nil, url: String? = nil) {
            self.id = id
            self.meta = meta
            self.url = url
        }
    }
}
