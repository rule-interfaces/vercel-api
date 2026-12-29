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
public import Vercel_Types_1

extension VercelContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var daemons: VercelContracts2.V1.Projects.Daemons { get }
            var members: VercelContracts2.V1.Projects.Members { get }
            var traces: VercelContracts2.V1.Projects.Traces { get }
            var avatar: VercelContracts2.V1.Projects.Avatar { get }
            var sharedConnectLinks: VercelContracts2.V1.Projects.SharedConnectLinks { get }
            var domains: VercelContracts2.V1.Projects.Domains { get }
            var env: VercelContracts2.V1.Projects.Env { get }
            var rollingRelease: VercelContracts2.V1.Projects.RollingRelease { get }
            var protectionBypass: VercelContracts2.V1.Projects.ProtectionBypass { get }
            var trustedSources: VercelContracts2.V1.Projects.TrustedSources { get }
            var featureFlags: VercelContracts2.V1.Projects.FeatureFlags { get }
            var deployments: VercelContracts2.V1.Projects.Deployments { get }
            var routes: VercelContracts2.V1.Projects.Routes { get }
            var rollback: VercelContracts2.V1.Projects.Rollback { get }
            var microfrontends: VercelContracts2.V1.Projects.Microfrontends { get }
            var promote: VercelContracts2.V1.Projects.Promote { get }
            func token(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Request.TokenQuery,
                _ request: VercelContracts2.V1.Projects.Request.Token
            ) async throws(Vercel.Failure) -> Vercel.GetProjectTokenReply
            func pause(idOrName: String, _ query: VercelContracts2.V1.Projects.Request.PauseQuery) async throws(Vercel.Failure)
            func unpause(idOrName: String, _ query: VercelContracts2.V1.Projects.Request.UnpauseQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Projects: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "token"
        HTTP.Query.form(VercelContracts2.V1.Projects.Request.TokenQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Request.Token.self)
    }
}

extension VercelContracts2.V1.Projects.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "pause"
        HTTP.Query.form(VercelContracts2.V1.Projects.Request.PauseQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Unpause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "unpause"
        HTTP.Query.form(VercelContracts2.V1.Projects.Request.UnpauseQuery.self)
    }
}

extension VercelContracts2.V1.Projects {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TokenQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}

extension VercelContracts2.V1.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PauseQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UnpauseQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
