import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var dest: String?
        public var headers: JSON?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var status: Int64?
        public var has: [Vercel.Has3]?
        public var missing: [Vercel.Has3]?
        public var transforms: [Vercel.Route.Transforms]?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?

        public init(
            src: String,
            dest: String? = nil,
            headers: JSON? = nil,
            caseSensitive: Bool? = nil,
            status: Int64? = nil,
            has: [Vercel.Has3]? = nil,
            missing: [Vercel.Has3]? = nil,
            transforms: [Vercel.Route.Transforms]? = nil,
            respectOriginCacheControl: Bool? = nil
        ) {
            self.src = src
            self.dest = dest
            self.headers = headers
            self.caseSensitive = caseSensitive
            self.status = status
            self.has = has
            self.missing = missing
            self.transforms = transforms
            self.respectOriginCacheControl = respectOriginCacheControl
        }
    }
}

extension Vercel.Route.Transforms.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension Vercel.Route.Transforms.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "set": .set
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .set: "set"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Vercel.Route.Transforms {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension Vercel.Route.Transforms {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case set
        case delete
        case other(String)
    }
}

extension Vercel.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Route.Transforms.TypeValue?
        public var op: Vercel.Route.Transforms.Op?
        public var target: JSON?
        public var args: JSON?
        public var env: [String]?

        public init(type: Vercel.Route.Transforms.TypeValue? = nil, op: Vercel.Route.Transforms.Op? = nil, target: JSON? = nil, args: JSON? = nil, env: [String]? = nil) {
            self.type = type
            self.op = op
            self.target = target
            self.args = args
            self.env = env
        }
    }
}
