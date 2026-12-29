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

extension VercelContracts1.V1.Observability.Manage.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply.List
            func replace(
                projectIdOrName: String,
                _ query: VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.ReplaceQuery,
                _ request: VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply.Replace
        }
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects: HTTP.Interface {}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/observability/manage/configuration/projects"
        HTTP.Query.form(VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/observability/manage/configuration/projects"
        \.projectIdOrName
        HTTP.Query.form(VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request.Replace.self)
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects {
    public enum Request {}
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request {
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

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool

        public init(disabled: Bool) {
            self.disabled = disabled
        }
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects {
    public enum Reply {}
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("disabledProjects")
        public var disabledProjects: [VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply.List.DisabledProjects]

        public init(disabledProjects: [VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply.List.DisabledProjects]) {
            self.disabledProjects = disabledProjects
        }
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("disabledAt")
        public var disabledAt: Double?

        public init(id: String, disabledAt: Double? = nil) {
            self.id = id
            self.disabledAt = disabledAt
        }
    }
}

extension VercelContracts1.V1.Observability.Manage.Configuration.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisabledProjects: Hashable, Sendable, JSON.Coded {
        @Named("disabledAt")
        public var disabledAt: Double
        public var id: String
        public var name: String?

        public init(disabledAt: Double, id: String, name: String? = nil) {
            self.disabledAt = disabledAt
            self.id = id
            self.name = name
        }
    }
}
