import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccessGroupProjectReply: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("projectId")
        public var projectId: String
        public var role: Vercel.CreateAccessGroupProjectReply.Role
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(accessGroupId: String, createdAt: String, projectId: String, role: Vercel.CreateAccessGroupProjectReply.Role, teamId: String, updatedAt: String) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.projectId = projectId
            self.role = role
            self.teamId = teamId
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.CreateAccessGroupProjectReply.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "PROJECT_DEVELOPER": .projectDeveloper
            case "PROJECT_GUEST": .projectGuest
            case "PROJECT_VIEWER": .projectViewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .projectDeveloper: "PROJECT_DEVELOPER"
        case .projectGuest: "PROJECT_GUEST"
        case .projectViewer: "PROJECT_VIEWER"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateAccessGroupProjectReply {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}
