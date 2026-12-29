public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(Vercel.Has.Host)
        indirect case key(Vercel.Has.Key)
        case other(JSON)
    }
}

extension Vercel.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension Vercel.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension Vercel.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension Vercel.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try Vercel.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try Vercel.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try Vercel.Has.Host.coder.json(value)
                case .key(let value): try Vercel.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Has.Host.TypeValue
        public var value: Vercel.Value

        public init(value: Vercel.Value) {
            self.value = value
            self.type = .host
        }

        private init(type: Vercel.Has.Host.TypeValue, value: Vercel.Value) {
            self.type = type
            self.value = value
        }
    }
}

extension Vercel.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Vercel.Has.Key.TypeValue
        public var value: Vercel.Value?

        public init(key: String, type: Vercel.Has.Key.TypeValue, value: Vercel.Value? = nil) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}
