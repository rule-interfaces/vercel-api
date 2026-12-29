import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum Auth2: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Auth2.Object)
        indirect case tokenUrl(Vercel.Auth2.TokenUrl)
        case other(JSON)
    }
}

extension Vercel.Auth2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) { return .tokenUrl(try Vercel.Auth2.TokenUrl.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try Vercel.Auth2.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Auth2.Object.coder.json(value)
                case .tokenUrl(let value): try Vercel.Auth2.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Auth2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension Vercel.Auth2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}
