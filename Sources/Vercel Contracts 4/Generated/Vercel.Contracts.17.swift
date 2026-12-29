import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_4

extension VercelContracts4.V1.Organizations.Dsync {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: VercelContracts4.V1.Organizations.Dsync.Groups.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Organizations.Dsync.Groups.Reply.List
            func get(
                organizationId: String,
                groupId: String,
                _ query: VercelContracts4.V1.Organizations.Dsync.Groups.Request.GetQuery
            ) async throws(Vercel.Failure) -> Vercel.OrganizationDirectorySyncGroup
            func replace(
                organizationId: String,
                groupId: String,
                _ query: VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceQuery,
                _ headers: VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders,
                _ request: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.OrganizationDirectorySyncGroup
            func delete(
                organizationId: String,
                groupId: String,
                _ query: VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteQuery,
                _ headers: VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteHeaders
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups: HTTP.Interface {}

extension VercelContracts4.V1.Organizations.Dsync.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "dsync/groups"
        HTTP.Query.form(VercelContracts4.V1.Organizations.Dsync.Groups.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "dsync/groups"
        \.groupId
        HTTP.Query.form(VercelContracts4.V1.Organizations.Dsync.Groups.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/organizations"
        \.organizationId
        "dsync/groups"
        \.groupId
        HTTP.Query.form(VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceQuery.self)
        HTTP.Header.record(VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders.self)
        HTTP.Body.json(VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.self)
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organizations"
        \.organizationId
        "dsync/groups"
        \.groupId
        HTTP.Query.form(VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteQuery.self)
        HTTP.Header.record(VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteHeaders.self)
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups {
    public enum Request {}
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(cursor: String? = nil, limit: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?
        public var ifNoneMatch: String?

        public init(ifMatch: String? = nil, ifNoneMatch: String? = nil) {
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var assignments: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments
        @Named("overrideLockout")
        public var overrideLockout: Bool?

        public init(assignments: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments, overrideLockout: Bool? = nil) {
            self.assignments = assignments
            self.overrideLockout = overrideLockout
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("overrideLockout")
        public var overrideLockout: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(overrideLockout: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.overrideLockout = overrideLockout
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups {
    public enum Reply {}
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var groups: [Vercel.OrganizationDirectorySyncGroup]
        public var cursor: String?

        public init(groups: [Vercel.OrganizationDirectorySyncGroup], cursor: String? = nil) {
            self.groups = groups
            self.cursor = cursor
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match", "If-None-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch, ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch, ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?

        public init(ifMatch: String? = nil, ifNoneMatch: String? = nil) {
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "MEMBER": .member
            case "DEVELOPER": .developer
            case "SECURITY": .security
            case "BILLING": .billing
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            case "CONTRIBUTOR": .contributor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .member: "MEMBER"
        case .developer: "DEVELOPER"
        case .security: "SECURITY"
        case .billing: "BILLING"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .contributor: "CONTRIBUTOR"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.Teams.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "MEMBER": .member
            case "DEVELOPER": .developer
            case "SECURITY": .security
            case "BILLING": .billing
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            case "CONTRIBUTOR": .contributor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .member: "MEMBER"
        case .developer: "DEVELOPER"
        case .security: "SECURITY"
        case .billing: "BILLING"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .contributor: "CONTRIBUTOR"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.Teams {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case developer
        case security
        case billing
        case viewer
        case viewerForPlus
        case contributor
        case other(String)
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case developer
        case security
        case billing
        case viewer
        case viewerForPlus
        case contributor
        case other(String)
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Teams: Hashable, Sendable, JSON.Coded {
        @Named("teamRoles")
        public var teamRoles: [VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.Teams.TeamRoles]

        public init(teamRoles: [VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.Teams.TeamRoles]) {
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assignments: Hashable, Sendable, JSON.Coded {
        @Named("organizationPermissions")
        public var organizationPermissions: [String]?
        @Named("teamRoles")
        public var teamRoles: [VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.TeamRoles]?
        public var teams: [String: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.Teams]?

        public init(
            organizationPermissions: [String]? = nil,
            teamRoles: [VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.TeamRoles]? = nil,
            teams: [String: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments.Teams]? = nil
        ) {
            self.organizationPermissions = organizationPermissions
            self.teamRoles = teamRoles
            self.teams = teams
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}
