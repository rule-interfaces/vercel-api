import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Principal: Hashable, Sendable, JSON.Coded {
        indirect case user(Vercel.Principal.User)
        indirect case app(Vercel.Principal.App)
        indirect case integration(Vercel.Principal.Integration)
        indirect case external(Vercel.Principal.External)
        indirect case system(Vercel.Principal.System)
        case other(JSON)
    }
}

extension Vercel.Principal.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Principal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.Principal.Integration.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Principal.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Vercel.Principal.External.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Principal.External {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case external
    }
}

extension Vercel.Principal.System.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Principal.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Vercel.Principal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.Principal.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .integration(try Vercel.Principal.Integration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("external") { return .external(try Vercel.Principal.External.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("system") { return .system(try Vercel.Principal.System.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["avatar", "email", "uid", "username"]) { return .user(try Vercel.Principal.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Vercel.Principal.User.coder.json(value)
                case .app(let value): try Vercel.Principal.App.coder.json(value)
                case .integration(let value): try Vercel.Principal.Integration.coder.json(value)
                case .external(let value): try Vercel.Principal.External.coder.json(value)
                case .system(let value): try Vercel.Principal.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var avatar: String
        public var email: String
        public var uid: String
        public var username: String
        public var slug: String?
        public var type: String?

        public init(avatar: String, email: String, uid: String, username: String, slug: String? = nil, type: String? = nil) {
            self.avatar = avatar
            self.email = email
            self.uid = uid
            self.username = username
            self.slug = slug
            self.type = type
        }
    }
}

extension Vercel.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        public var name: String
        public let type: Vercel.Principal.App.TypeValue
        public var id: String?

        public init(clientId: String, name: String, id: String? = nil) {
            self.clientId = clientId
            self.name = name
            self.id = id
            self.type = .app
        }

        private init(clientId: String, name: String, type: Vercel.Principal.App.TypeValue, id: String?) {
            self.clientId = clientId
            self.name = name
            self.type = type
            self.id = id
        }
    }
}

extension Vercel.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: Vercel.Principal.Integration.TypeValue
        public var avatar: String?
        public var slug: String?

        public init(id: String, name: String, avatar: String? = nil, slug: String? = nil) {
            self.id = id
            self.name = name
            self.avatar = avatar
            self.slug = slug
            self.type = .integration
        }

        private init(id: String, name: String, type: Vercel.Principal.Integration.TypeValue, avatar: String?, slug: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.avatar = avatar
            self.slug = slug
        }
    }
}

extension Vercel.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct External: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: Vercel.Principal.External.TypeValue
        public var email: String?

        public init(id: String, name: String, email: String? = nil) {
            self.id = id
            self.name = name
            self.email = email
            self.type = .external
        }

        private init(id: String, name: String, type: Vercel.Principal.External.TypeValue, email: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.email = email
        }
    }
}

extension Vercel.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Principal.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: Vercel.Principal.System.TypeValue) {
            self.type = type
        }
    }
}
