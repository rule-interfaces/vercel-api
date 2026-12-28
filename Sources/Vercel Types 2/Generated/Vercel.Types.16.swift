import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake)
    public struct OrganizationDirectorySyncGroup: Hashable, Sendable, JSON.Coded {
        @Named("directoryGroupId")
        public var directoryGroupId: String
        @Named("directoryId")
        public var directoryId: String
        public var name: String
        @Named("organizationId")
        public var organizationId: String
        public var assignments: Vercel.OrganizationDirectorySyncGroup.Assignments?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            directoryGroupId: String,
            directoryId: String,
            name: String,
            organizationId: String,
            assignments: Vercel.OrganizationDirectorySyncGroup.Assignments? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.directoryGroupId = directoryGroupId
            self.directoryId = directoryId
            self.name = name
            self.organizationId = organizationId
            self.assignments = assignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.OrganizationDirectorySyncGroup.Assignments.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.OrganizationDirectorySyncGroup.Assignments.Teams.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.OrganizationDirectorySyncGroup.Assignments.Teams {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.OrganizationDirectorySyncGroup.Assignments {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.OrganizationDirectorySyncGroup.Assignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Teams: Hashable, Sendable, JSON.Coded {
        @Named("teamRoles")
        public var teamRoles: [Vercel.OrganizationDirectorySyncGroup.Assignments.Teams.TeamRoles]

        public init(teamRoles: [Vercel.OrganizationDirectorySyncGroup.Assignments.Teams.TeamRoles]) {
            self.teamRoles = teamRoles
        }
    }
}

extension Vercel.OrganizationDirectorySyncGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assignments: Hashable, Sendable, JSON.Coded {
        @Named("organizationPermissions")
        public var organizationPermissions: [String]
        @Named("teamRoles")
        public var teamRoles: [Vercel.OrganizationDirectorySyncGroup.Assignments.TeamRoles]
        public var teams: [String: Vercel.OrganizationDirectorySyncGroup.Assignments.Teams]

        public init(
            organizationPermissions: [String],
            teamRoles: [Vercel.OrganizationDirectorySyncGroup.Assignments.TeamRoles],
            teams: [String: Vercel.OrganizationDirectorySyncGroup.Assignments.Teams]
        ) {
            self.organizationPermissions = organizationPermissions
            self.teamRoles = teamRoles
            self.teams = teams
        }
    }
}
