import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next22: Hashable, Sendable, JSON.Coded {
        @Named("repositoryScope")
        public var repositoryScope: Vercel.Next22.RepositoryScope?

        public init(repositoryScope: Vercel.Next22.RepositoryScope? = nil) {
            self.repositoryScope = repositoryScope
        }
    }
}

extension Vercel.Next22.RepositoryScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension Vercel.Next22 {
    public enum RepositoryScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(String)
    }
}
