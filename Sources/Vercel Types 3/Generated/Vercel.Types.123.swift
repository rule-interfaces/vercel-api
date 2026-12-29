import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Previous: Hashable, Sendable, JSON.Coded {
        @Named("organizationPermissions")
        public var organizationPermissions: [String]
        @Named("teamRoles")
        public var teamRoles: [Vercel.Previous.TeamRoles]
        public var teams: [String: Vercel.Teams]

        public init(organizationPermissions: [String], teamRoles: [Vercel.Previous.TeamRoles], teams: [String: Vercel.Teams]) {
            self.organizationPermissions = organizationPermissions
            self.teamRoles = teamRoles
            self.teams = teams
        }
    }
}

extension Vercel.Previous.TeamRoles {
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

extension Vercel.Previous {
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
