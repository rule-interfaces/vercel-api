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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrustedSources: TrustedSources.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts2.V1.Projects.TrustedSources.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.GetProjectTrustedSourcesReply
            func update(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.TrustedSources.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.TrustedSources.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.GetProjectTrustedSourcesReply
        }
    }
}

extension VercelContracts2.V1.Projects.TrustedSources: HTTP.Interface {}

extension VercelContracts2.V1.Projects.TrustedSources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "trusted-sources"
        HTTP.Query.form(VercelContracts2.V1.Projects.TrustedSources.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.TrustedSources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "trusted-sources"
        HTTP.Query.form(VercelContracts2.V1.Projects.TrustedSources.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.TrustedSources.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.TrustedSources {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.TrustedSources.Request {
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

extension VercelContracts2.V1.Projects.TrustedSources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.TrustedSources.Request {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("trustedSources")
        public var trustedSources: VercelContracts2.V1.Projects.TrustedSources.Request.Update.TrustedSources?

        public init(trustedSources: VercelContracts2.V1.Projects.TrustedSources.Request.Update.TrustedSources? = nil) {
            self.trustedSources = trustedSources
        }
    }
}

extension VercelContracts2.V1.Projects.TrustedSources.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        public var projects: [String: Vercel.Projects3]?
        @Named("oidcProviders")
        public var oidcProviders: [String: [Vercel.OidcProviders]]?

        public init(enableVercelCiSameRepository: Bool? = nil, projects: [String: Vercel.Projects3]? = nil, oidcProviders: [String: [Vercel.OidcProviders]]? = nil) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.projects = projects
            self.oidcProviders = oidcProviders
        }
    }
}
