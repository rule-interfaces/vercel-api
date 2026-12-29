import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: Vercel.Resources.ProjectIds

        public init(projectIds: Vercel.Resources.ProjectIds) {
            self.projectIds = projectIds
        }
    }
}

extension Vercel.Resources.ProjectIds.Items.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Resources.ProjectIds.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.Resources.ProjectIds.Required {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.Resources.ProjectIds.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Resources.ProjectIds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Resources.ProjectIds.Items.TypeValue

        public init() {
            self.type = .string
        }

        private init(type: Vercel.Resources.ProjectIds.Items.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Resources.ProjectIds {
    public enum Required: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Resources.ProjectIds {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Vercel.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIds: Hashable, Sendable, JSON.Coded {
        public var items: Vercel.Resources.ProjectIds.Items
        public let required: Vercel.Resources.ProjectIds.Required
        public let type: Vercel.Resources.ProjectIds.TypeValue

        public init(items: Vercel.Resources.ProjectIds.Items) {
            self.items = items
            self.required = .`true`
            self.type = .list
        }

        private init(items: Vercel.Resources.ProjectIds.Items, required: Vercel.Resources.ProjectIds.Required, type: Vercel.Resources.ProjectIds.TypeValue) {
            self.items = items
            self.required = required
            self.type = type
        }
    }
}
