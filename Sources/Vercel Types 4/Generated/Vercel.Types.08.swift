import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes3: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: Vercel.Routes3.Route
        public var description: String?
        public var enabled: Bool?
        @Named("rawDest")
        public var rawDest: String?
        @Named("rawSrc")
        public var rawSrc: String?
        @Named("routeType")
        public var routeType: Vercel.Routes3.RouteType?
        @Named("srcSyntax")
        public var srcSyntax: Vercel.Routes3.SrcSyntax?
        public var staged: Bool?

        public init(
            id: String,
            name: String,
            route: Vercel.Routes3.Route,
            description: String? = nil,
            enabled: Bool? = nil,
            rawDest: String? = nil,
            rawSrc: String? = nil,
            routeType: Vercel.Routes3.RouteType? = nil,
            srcSyntax: Vercel.Routes3.SrcSyntax? = nil,
            staged: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.rawDest = rawDest
            self.rawSrc = rawSrc
            self.routeType = routeType
            self.srcSyntax = srcSyntax
            self.staged = staged
        }
    }
}

extension Vercel.Routes3.RouteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set_status": .setStatus
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set_status"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension Vercel.Routes3.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension Vercel.Routes3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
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

extension Vercel.Routes3 {
    public enum RouteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case rewrite
        case setStatus
        case transform
        case other(String)
    }
}

extension Vercel.Routes3 {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}
