public import JSON
public import JSON_Macros

extension Vercel {
    public enum LastEditedByPrincipal: Hashable, Sendable, JSON.Coded {
        indirect case user(Vercel.LastEditedByPrincipal.User)
        indirect case app(Vercel.LastEditedByPrincipal.App)
        case other(JSON)
    }
}

extension Vercel.LastEditedByPrincipal.User.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.LastEditedByPrincipal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.LastEditedByPrincipal.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.LastEditedByPrincipal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.LastEditedByPrincipal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try Vercel.LastEditedByPrincipal.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.LastEditedByPrincipal.App.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Vercel.LastEditedByPrincipal.User.coder.json(value)
                case .app(let value): try Vercel.LastEditedByPrincipal.App.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.LastEditedByPrincipal.User.TypeValue
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
            self.type = .user
        }

        private init(id: String, type: Vercel.LastEditedByPrincipal.User.TypeValue, username: String, avatar: String?, name: String?) {
            self.id = id
            self.type = type
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension Vercel.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: Vercel.LastEditedByPrincipal.App.TypeValue
        public var avatar: String?

        public init(id: String, name: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.avatar = avatar
            self.type = .app
        }

        private init(id: String, name: String, type: Vercel.LastEditedByPrincipal.App.TypeValue, avatar: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.avatar = avatar
        }
    }
}
