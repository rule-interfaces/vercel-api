import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var role: Vercel.Projects.Role?

        public init(projectId: String, role: Vercel.Projects.Role? = nil) {
            self.projectId = projectId
            self.role = role
        }
    }
}

extension Vercel.Projects.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "PROJECT_VIEWER": .projectViewer
            case "PROJECT_DEVELOPER": .projectDeveloper
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .projectViewer: "PROJECT_VIEWER"
        case .projectDeveloper: "PROJECT_DEVELOPER"
        case .other(let value): value
        }
    }
}

extension Vercel.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}
