public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationDetails: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(type: String? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpHeaders: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectTokenReply: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
