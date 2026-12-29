public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledForPaths: Hashable, Sendable, JSON.Coded {
        public var match: Vercel.EnabledForPaths.Match
        public var value: String

        public init(match: Vercel.EnabledForPaths.Match, value: String) {
            self.match = match
            self.value = value
        }
    }
}

extension Vercel.EnabledForPaths.Match {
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

extension Vercel.EnabledForPaths {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}
