import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel {
    public enum Routes2: Hashable, Sendable, JSON.Coded {
        indirect case caseSensitive(Vercel.Routes2.CaseSensitive)
        indirect case handle(Vercel.Routes2.Handle)
        indirect case object(Vercel.Routes2.Object)
        case other(JSON)
    }
}

extension Vercel.Routes2.Handle.HandleValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "filesystem": .filesystem
            case "hit": .hit
            case "miss": .miss
            case "resource": .resource
            case "rewrite": .rewrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .filesystem: "filesystem"
        case .hit: "hit"
        case .miss: "miss"
        case .resource: "resource"
        case .rewrite: "rewrite"
        case .other(let value): value
        }
    }
}

extension Vercel.Routes2.Handle {
    public enum HandleValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case filesystem
        case hit
        case miss
        case resource
        case rewrite
        case other(String)
    }
}

extension Vercel.Routes2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["continue", "middleware", "src"]) { return .object(try Vercel.Routes2.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["src"]) { return .caseSensitive(try Vercel.Routes2.CaseSensitive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["handle"]) { return .handle(try Vercel.Routes2.Handle.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .caseSensitive(let value): try Vercel.Routes2.CaseSensitive.coder.json(value)
                case .handle(let value): try Vercel.Routes2.Handle.coder.json(value)
                case .object(let value): try Vercel.Routes2.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Routes2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseSensitive: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: Vercel.Destination?
        public var env: [String]?
        public var has: [Vercel.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: Vercel.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [Vercel.Has]?
        public var mitigate: Vercel.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [Vercel.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: Vercel.Destination? = nil,
            env: [String]? = nil,
            has: [Vercel.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: Vercel.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [Vercel.Has]? = nil,
            mitigate: Vercel.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [Vercel.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension Vercel.Routes2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Handle: Hashable, Sendable, JSON.Coded {
        public var handle: Vercel.Routes2.Handle.HandleValue
        public var dest: String?
        public var src: String?
        public var status: Double?

        public init(handle: Vercel.Routes2.Handle.HandleValue, dest: String? = nil, src: String? = nil, status: Double? = nil) {
            self.handle = handle
            self.dest = dest
            self.src = src
            self.status = status
        }
    }
}

extension Vercel.Routes2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var `continue`: Bool
        public var middleware: Double
        public var src: String

        public init(continue: Bool, middleware: Double, src: String) {
            self.`continue` = `continue`
            self.middleware = middleware
            self.src = src
        }
    }
}
