import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next23: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("projectScope")
        public var projectScope: Vercel.Next23.ProjectScope?
        @Named("repositoryScope")
        public var repositoryScope: Vercel.Next23.RepositoryScope?

        public init(enabled: Bool, projectIds: [String]? = nil, projectScope: Vercel.Next23.ProjectScope? = nil, repositoryScope: Vercel.Next23.RepositoryScope? = nil) {
            self.enabled = enabled
            self.projectIds = projectIds
            self.projectScope = projectScope
            self.repositoryScope = repositoryScope
        }
    }
}

extension Vercel.Next23.ProjectScope {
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

extension Vercel.Next23.RepositoryScope {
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

extension Vercel.Next23 {
    public enum ProjectScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(String)
    }
}

extension Vercel.Next23 {
    public enum RepositoryScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(String)
    }
}
