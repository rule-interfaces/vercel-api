public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts1.V1.Projects.Members.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Members.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.Members.Request.CreateQuery,
                _ request: VercelContracts1.V1.Projects.Members.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Members.Reply.Create
            func delete(
                idOrName: String,
                uid: String,
                _ query: VercelContracts1.V1.Projects.Members.Request.DeleteQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Members.Reply.Delete
        }
    }
}

extension VercelContracts1.V1.Projects.Members: HTTP.Interface {}

extension VercelContracts1.V1.Projects.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "members"
        HTTP.Query.form(VercelContracts1.V1.Projects.Members.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "members"
        HTTP.Query.form(VercelContracts1.V1.Projects.Members.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.Members.Request.Create.self)
    }
}

extension VercelContracts1.V1.Projects.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "members"
        \.uid
        HTTP.Query.form(VercelContracts1.V1.Projects.Members.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Projects.Members {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var since: Int64?
        public var until: Int64?
        public var search: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, since: Int64? = nil, until: Int64? = nil, search: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
            self.search = search
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: VercelContracts1.V1.Projects.Members.Request.Create.Role
        public var uid: String?
        public var username: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(role: VercelContracts1.V1.Projects.Members.Request.Create.Role, uid: String? = nil, username: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.role = role
            self.uid = uid
            self.username = username
            self.email = email
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.Members {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.Members.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case members(VercelContracts1.V1.Projects.Members.Reply.List.Members)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.ComputedProjectRole {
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

extension VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.Role {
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

extension VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.TeamRole {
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

extension VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue {
    public enum ComputedProjectRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue {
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

extension VercelContracts1.V1.Projects.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersValue: Hashable, Sendable, JSON.Coded {
        @Named("computedProjectRole")
        public var computedProjectRole: VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.ComputedProjectRole
        @Named("createdAt")
        public var createdAt: Double
        public var email: String
        public var role: VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.Role
        @Named("teamRole")
        public var teamRole: VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.TeamRole
        public var uid: String
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(
            computedProjectRole: VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.ComputedProjectRole,
            createdAt: Double,
            email: String,
            role: VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.Role,
            teamRole: VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue.TeamRole,
            uid: String,
            username: String,
            avatar: String? = nil,
            name: String? = nil
        ) {
            self.computedProjectRole = computedProjectRole
            self.createdAt = createdAt
            self.email = email
            self.role = role
            self.teamRole = teamRole
            self.uid = uid
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Reply.List.Members {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        @Named("hasNext")
        public var hasNext: Bool
        public var next: Double?
        public var prev: Double?

        public init(count: Double, hasNext: Bool, next: Double? = nil, prev: Double? = nil) {
            self.count = count
            self.hasNext = hasNext
            self.next = next
            self.prev = prev
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["members", "pagination"]) { return .members(try VercelContracts1.V1.Projects.Members.Reply.List.Members.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .members(let value): try VercelContracts1.V1.Projects.Members.Reply.List.Members.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var members: [VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue]
        public var pagination: VercelContracts1.V1.Projects.Members.Reply.List.Members.Pagination

        public init(members: [VercelContracts1.V1.Projects.Members.Reply.List.Members.MembersValue], pagination: VercelContracts1.V1.Projects.Members.Reply.List.Members.Pagination) {
            self.members = members
            self.pagination = pagination
        }
    }
}

extension VercelContracts1.V1.Projects.Members.Request.Create.Role {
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

extension VercelContracts1.V1.Projects.Members.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}
