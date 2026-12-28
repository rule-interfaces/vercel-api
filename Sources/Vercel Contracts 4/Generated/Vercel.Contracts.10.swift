import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts4.V1.AccessGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts4.V1.AccessGroups.Members.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Members.Reply.List
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Members: HTTP.Interface {}

extension VercelContracts4.V1.AccessGroups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/access-groups"
        \.idOrName
        "members"
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Members.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Members {
    public enum Request {}
}

extension VercelContracts4.V1.AccessGroups.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var next: String?
        public var search: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, next: String? = nil, search: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.next = next
            self.search = search
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Members {
    public enum Reply {}
}

extension VercelContracts4.V1.AccessGroups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var members: [VercelContracts4.V1.AccessGroups.Members.Reply.List.Members]
        public var pagination: VercelContracts4.V1.AccessGroups.Members.Reply.List.Pagination

        public init(members: [VercelContracts4.V1.AccessGroups.Members.Reply.List.Members], pagination: VercelContracts4.V1.AccessGroups.Members.Reply.List.Pagination) {
            self.members = members
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Members.Reply.List.Members.TeamRole {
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

extension VercelContracts4.V1.AccessGroups.Members.Reply.List.Members {
    public enum TeamRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension VercelContracts4.V1.AccessGroups.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var email: String
        @Named("teamRole")
        public var teamRole: VercelContracts4.V1.AccessGroups.Members.Reply.List.Members.TeamRole
        public var uid: String
        public var username: String
        public var avatar: String?
        @Named("createdAt")
        public var createdAt: String?
        public var name: String?

        public init(
            email: String,
            teamRole: VercelContracts4.V1.AccessGroups.Members.Reply.List.Members.TeamRole,
            uid: String,
            username: String,
            avatar: String? = nil,
            createdAt: String? = nil,
            name: String? = nil
        ) {
            self.email = email
            self.teamRole = teamRole
            self.uid = uid
            self.username = username
            self.avatar = avatar
            self.createdAt = createdAt
            self.name = name
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Members.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}
