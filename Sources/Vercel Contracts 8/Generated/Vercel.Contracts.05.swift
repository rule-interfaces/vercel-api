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
public import Vercel_Types_2

extension VercelContracts8.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var teams: VercelContracts8.V1.Organizations.Teams { get }
            var dsync: VercelContracts8.V1.Organizations.Dsync { get }
            func list() async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Reply.List
            func create(_ query: VercelContracts8.V1.Organizations.Request.CreateQuery, _ request: VercelContracts8.V1.Organizations.Request.Create) async throws(Vercel.Failure) -> Vercel.Organization
            func get(organizationId: String, _ query: VercelContracts8.V1.Organizations.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Organization
            func update(organizationId: String, _ request: VercelContracts8.V1.Organizations.Request.Update) async throws(Vercel.Failure) -> Vercel.Organization
        }
    }
}

extension VercelContracts8.V1.Organizations: HTTP.Interface {}

extension VercelContracts8.V1.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
    }
}

extension VercelContracts8.V1.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        HTTP.Query.form(VercelContracts8.V1.Organizations.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts8.V1.Organizations.Request.Create.self)
    }
}

extension VercelContracts8.V1.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        HTTP.Query.form(VercelContracts8.V1.Organizations.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organizations"
        \.organizationId
        HTTP.Body.json(VercelContracts8.V1.Organizations.Request.Update.self)
    }
}

extension VercelContracts8.V1.Organizations {
    public enum Request {}
}

extension VercelContracts8.V1.Organizations.Request {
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

extension VercelContracts8.V1.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String?

        public init(slug: String, name: String? = nil) {
            self.slug = slug
            self.name = name
        }
    }
}

extension VercelContracts8.V1.Organizations.Request {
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

extension VercelContracts8.V1.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var avatar: String?
        public var name: String?
        public var slug: String?

        public init(avatar: String? = nil, name: String? = nil, slug: String? = nil) {
            self.avatar = avatar
            self.name = name
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.Organizations {
    public enum Reply {}
}

extension VercelContracts8.V1.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var organizations: [VercelContracts8.V1.Organizations.Reply.List.Organizations]

        public init(organizations: [VercelContracts8.V1.Organizations.Reply.List.Organizations]) {
            self.organizations = organizations
        }
    }
}

extension VercelContracts8.V1.Organizations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organizations: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("organizationId")
        public var organizationId: String
        public var slug: String
        @Named("teamCount")
        public var teamCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        public var avatar: String?
        public var name: String?
        @Named("requiresAuthentication")
        public var requiresAuthentication: Bool?
        @Named("userRole")
        public var userRole: String?

        public init(
            createdAt: String,
            organizationId: String,
            slug: String,
            teamCount: Double,
            teamId: String,
            updatedAt: String,
            avatar: String? = nil,
            name: String? = nil,
            requiresAuthentication: Bool? = nil,
            userRole: String? = nil
        ) {
            self.createdAt = createdAt
            self.organizationId = organizationId
            self.slug = slug
            self.teamCount = teamCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.avatar = avatar
            self.name = name
            self.requiresAuthentication = requiresAuthentication
            self.userRole = userRole
        }
    }
}
