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

extension VercelContracts4.V1.Security.Firewall.TeamConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.Request.ListQuery
            ) async throws(Vercel.Failure) -> [String: VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.Reply.List]
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Projects: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/team-config/projects"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Projects {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIds")
        public var projectIds: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectIds: String, teamId: String? = nil, slug: String? = nil) {
            self.projectIds = projectIds
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Projects {
    public enum Reply {}
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String
        @Named("avatarDarkModeUrl")
        public var avatarDarkModeUrl: String?
        @Named("avatarUrl")
        public var avatarUrl: String?
        public var config: Vercel.Active?

        @inline(never)
        public init(id: String, name: String, slug: String, avatarDarkModeUrl: String? = nil, avatarUrl: String? = nil, config: Vercel.Active? = nil) {
            self.id = id
            self.name = name
            self.slug = slug
            self.avatarDarkModeUrl = avatarDarkModeUrl
            self.avatarUrl = avatarUrl
            self.config = config
        }
    }
}
