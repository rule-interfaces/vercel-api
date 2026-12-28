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

extension VercelContracts8.V1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var dsync: VercelContracts8.V1.Organizations.Teams.Dsync { get }
            func list(organizationId: String, _ query: VercelContracts8.V1.Organizations.Teams.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Teams.Reply.List
            func create(organizationId: String, _ request: VercelContracts8.V1.Organizations.Teams.Request.Create) async throws(Vercel.Failure) -> Vercel.OrganizationTeam
            func delete(organizationId: String, targetTeamId: String) async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Teams.Reply.Delete
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams: HTTP.Interface {}

extension VercelContracts8.V1.Organizations.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "teams"
        HTTP.Query.form(VercelContracts8.V1.Organizations.Teams.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.Organizations.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "teams"
        HTTP.Body.json(VercelContracts8.V1.Organizations.Teams.Request.Create.self)
    }
}

extension VercelContracts8.V1.Organizations.Teams.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organizations"
        \.organizationId
        "teams"
        \.targetTeamId
    }
}

extension VercelContracts8.V1.Organizations.Teams {
    public enum Request {}
}

extension VercelContracts8.V1.Organizations.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        @Named("billingPlan")
        public var billingPlan: VercelContracts8.V1.Organizations.Teams.Request.ListQuery.BillingPlan?
        @Named("includeMemberCount")
        public var includeMemberCount: Bool?
        @Named("includeAuthenticationStatus")
        public var includeAuthenticationStatus: Bool?

        public init(
            cursor: String? = nil,
            billingPlan: VercelContracts8.V1.Organizations.Teams.Request.ListQuery.BillingPlan? = nil,
            includeMemberCount: Bool? = nil,
            includeAuthenticationStatus: Bool? = nil
        ) {
            self.cursor = cursor
            self.billingPlan = billingPlan
            self.includeMemberCount = includeMemberCount
            self.includeAuthenticationStatus = includeAuthenticationStatus
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts8.V1.Organizations.Teams.Request.Create.Mode
        @Named("teamId")
        public var teamId: String?
        public var slug: String?
        public var name: String?
        @Named("billingPlan")
        public var billingPlan: VercelContracts8.V1.Organizations.Teams.Request.Create.BillingPlan?

        public init(
            mode: VercelContracts8.V1.Organizations.Teams.Request.Create.Mode,
            teamId: String? = nil,
            slug: String? = nil,
            name: String? = nil,
            billingPlan: VercelContracts8.V1.Organizations.Teams.Request.Create.BillingPlan? = nil
        ) {
            self.mode = mode
            self.teamId = teamId
            self.slug = slug
            self.name = name
            self.billingPlan = billingPlan
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams {
    public enum Reply {}
}

extension VercelContracts8.V1.Organizations.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var teams: [Vercel.OrganizationTeamListItem]
        public var cursor: String?

        public init(teams: [Vercel.OrganizationTeamListItem], cursor: String? = nil) {
            self.teams = teams
            self.cursor = cursor
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("organizationId")
        public var organizationId: String
        @Named("teamId")
        public var teamId: String

        public init(organizationId: String, teamId: String) {
            self.organizationId = organizationId
            self.teamId = teamId
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams.Request.ListQuery.BillingPlan {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Organizations.Teams.Request.ListQuery {
    public enum BillingPlan: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enterprise
        case platform
    }
}

extension VercelContracts8.V1.Organizations.Teams.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "link": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .link: "link"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams.Request.Create.BillingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "platform": .platform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .platform: "platform"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Organizations.Teams.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case link
        case other(String)
    }
}

extension VercelContracts8.V1.Organizations.Teams.Request.Create {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case platform
        case other(String)
    }
}
