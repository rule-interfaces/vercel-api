import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next24: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("repositoryScope")
        public var repositoryScope: Vercel.Next24.RepositoryScope?
        @Named("attachScreenshots")
        public var attachScreenshots: Bool?
        public var autofix: Bool?
        @Named("repositoriesWithAttachScreenshots")
        public var repositoriesWithAttachScreenshots: Double?
        @Named("repositoriesWithAutofix")
        public var repositoriesWithAutofix: Double?
        @Named("repositoriesWithoutAttachScreenshots")
        public var repositoriesWithoutAttachScreenshots: Double?
        @Named("repositoriesWithoutAutofix")
        public var repositoriesWithoutAutofix: Double?

        public init(
            enabled: Bool,
            repositoryScope: Vercel.Next24.RepositoryScope? = nil,
            attachScreenshots: Bool? = nil,
            autofix: Bool? = nil,
            repositoriesWithAttachScreenshots: Double? = nil,
            repositoriesWithAutofix: Double? = nil,
            repositoriesWithoutAttachScreenshots: Double? = nil,
            repositoriesWithoutAutofix: Double? = nil
        ) {
            self.enabled = enabled
            self.repositoryScope = repositoryScope
            self.attachScreenshots = attachScreenshots
            self.autofix = autofix
            self.repositoriesWithAttachScreenshots = repositoriesWithAttachScreenshots
            self.repositoriesWithAutofix = repositoriesWithAutofix
            self.repositoriesWithoutAttachScreenshots = repositoriesWithoutAttachScreenshots
            self.repositoriesWithoutAutofix = repositoriesWithoutAutofix
        }
    }
}

extension Vercel.Next24.RepositoryScope {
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

extension Vercel.Next24 {
    public enum RepositoryScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(String)
    }
}
