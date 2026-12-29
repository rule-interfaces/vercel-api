public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has3: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Has3.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: Vercel.Has3.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension Vercel.Has3.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension Vercel.Has3 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}
