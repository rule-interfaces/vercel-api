import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(Vercel.Auth.JwtBearer)
        indirect case tokenExchange(Vercel.Auth.TokenExchange)
        case other(JSON)
    }
}

extension Vercel.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension Vercel.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension Vercel.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension Vercel.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension Vercel.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension Vercel.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension Vercel.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") { return .tokenExchange(try Vercel.Auth.TokenExchange.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") { return .jwtBearer(try Vercel.Auth.JwtBearer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try Vercel.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try Vercel.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: Vercel.Auth.JwtBearer.Mode
        public let type: Vercel.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(mode: Vercel.Auth.JwtBearer.Mode, type: Vercel.Auth.JwtBearer.TypeValue, audience: String?) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension Vercel.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: Vercel.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: Vercel.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: Vercel.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: Vercel.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}
