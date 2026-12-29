import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case typeApp(Vercel.Subject.TypeApp)
        indirect case typeUser(Vercel.Subject.TypeUser)
        indirect case typeJwtBearer(Vercel.Subject.TypeJwtBearer)
        indirect case typeToken(Vercel.Subject.TypeToken)
        indirect case typeOther(Vercel.Subject.TypeOther)
        case other(JSON)
    }
}

extension Vercel.Subject.TypeApp.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Subject.TypeApp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.Subject.TypeUser.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Subject.TypeUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.Subject.TypeJwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Subject.TypeJwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt-bearer"
    }
}

extension Vercel.Subject.TypeToken.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Subject.TypeToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token
    }
}

extension Vercel.Subject {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("token") { return .typeToken(try Vercel.Subject.TypeToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .typeApp(try Vercel.Subject.TypeApp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .typeUser(try Vercel.Subject.TypeUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("jwt-bearer") { return .typeJwtBearer(try Vercel.Subject.TypeJwtBearer.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type"]) { return .typeOther(try Vercel.Subject.TypeOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typeApp(let value): try Vercel.Subject.TypeApp.coder.json(value)
                case .typeUser(let value): try Vercel.Subject.TypeUser.coder.json(value)
                case .typeJwtBearer(let value): try Vercel.Subject.TypeJwtBearer.coder.json(value)
                case .typeToken(let value): try Vercel.Subject.TypeToken.coder.json(value)
                case .typeOther(let value): try Vercel.Subject.TypeOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeApp: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Subject.TypeApp.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.type = .app
        }

        private init(type: Vercel.Subject.TypeApp.TypeValue, additional: [String: JSON]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Vercel.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeUser: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Subject.TypeUser.TypeValue
        public var id: String?
        public var issuer: String?
        @Rest
        public var additional: [String: JSON]

        public init(id: String? = nil, issuer: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.issuer = issuer
            self.additional = additional
            self.type = .user
        }

        private init(type: Vercel.Subject.TypeUser.TypeValue, id: String?, issuer: String?, additional: [String: JSON]) {
            self.type = type
            self.id = id
            self.issuer = issuer
            self.additional = additional
        }
    }
}

extension Vercel.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeJwtBearer: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Subject.TypeJwtBearer.TypeValue
        public var sub: String?
        public var iss: String?
        public var aud: String?
        @Named("additionalClaims")
        public var additionalClaims: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(sub: String? = nil, iss: String? = nil, aud: String? = nil, additionalClaims: JSON? = nil, additional: [String: JSON] = [:]) {
            self.sub = sub
            self.iss = iss
            self.aud = aud
            self.additionalClaims = additionalClaims
            self.additional = additional
            self.type = .jwtBearer
        }

        private init(type: Vercel.Subject.TypeJwtBearer.TypeValue, sub: String?, iss: String?, aud: String?, additionalClaims: JSON?, additional: [String: JSON]) {
            self.type = type
            self.sub = sub
            self.iss = iss
            self.aud = aud
            self.additionalClaims = additionalClaims
            self.additional = additional
        }
    }
}

extension Vercel.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeToken: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Subject.TypeToken.TypeValue
        public var token: String

        public init(token: String) {
            self.token = token
            self.type = .token
        }

        private init(type: Vercel.Subject.TypeToken.TypeValue, token: String) {
            self.type = type
            self.token = token
        }
    }
}

extension Vercel.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeOther: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}
