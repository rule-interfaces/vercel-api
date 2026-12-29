public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: Vercel.BranchMatcher.TypeValue

        public init(pattern: String, type: Vercel.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension Vercel.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension Vercel.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}
