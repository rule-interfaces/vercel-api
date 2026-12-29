import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route2: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var route: Vercel.Route
        public var description: String?
        public var enabled: Bool?
        @Named("srcSyntax")
        public var srcSyntax: Vercel.Route2.SrcSyntax?

        public init(name: String, route: Vercel.Route, description: String? = nil, enabled: Bool? = nil, srcSyntax: Vercel.Route2.SrcSyntax? = nil) {
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.srcSyntax = srcSyntax
        }
    }
}

extension Vercel.Route2.SrcSyntax {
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

extension Vercel.Route2 {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}
