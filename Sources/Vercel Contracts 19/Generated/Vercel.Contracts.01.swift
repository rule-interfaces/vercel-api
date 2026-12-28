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
public import Vercel_Contracts_1
public import Vercel_Contracts_13
public import Vercel_Contracts_2
public import Vercel_Contracts_3
public import Vercel_Types

extension VercelContracts19.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var daemons: VercelContracts1.V1.Projects.Daemons { get }
            var members: VercelContracts1.V1.Projects.Members { get }
            var traces: VercelContracts1.V1.Projects.Traces { get }
            var avatar: VercelContracts13.V1.Projects.Avatar { get }
            var sharedConnectLinks: VercelContracts1.V1.Projects.SharedConnectLinks { get }
            var domains: VercelContracts1.V1.Projects.Domains { get }
            var env: VercelContracts1.V1.Projects.Env { get }
            var rollingRelease: VercelContracts1.V1.Projects.RollingRelease { get }
            var protectionBypass: VercelContracts1.V1.Projects.ProtectionBypass { get }
            var trustedSources: VercelContracts1.V1.Projects.TrustedSources { get }
            var featureFlags: VercelContracts1.V1.Projects.FeatureFlags { get }
            var deployments: VercelContracts1.V1.Projects.Deployments { get }
            var routes: VercelContracts2.V1.Projects.Routes { get }
            var rollback: VercelContracts2.V1.Projects.Rollback { get }
            var microfrontends: VercelContracts2.V1.Projects.Microfrontends { get }
            var promote: VercelContracts3.V1.Projects.Promote { get }
            func token(
                idOrName: String,
                _ query: VercelContracts19.V1.Projects.Request.TokenQuery,
                _ request: VercelContracts19.V1.Projects.Request.Token
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Projects.Reply.Token
            func pause(idOrName: String, _ query: VercelContracts19.V1.Projects.Request.PauseQuery) async throws(Vercel.Failure)
            func unpause(idOrName: String, _ query: VercelContracts19.V1.Projects.Request.UnpauseQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts19.V1.Projects: HTTP.Interface {}

extension VercelContracts19.V1.Projects.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "token"
        HTTP.Query.form(VercelContracts19.V1.Projects.Request.TokenQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Projects.Request.Token.self)
    }
}

extension VercelContracts19.V1.Projects.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "pause"
        HTTP.Query.form(VercelContracts19.V1.Projects.Request.PauseQuery.self)
    }
}

extension VercelContracts19.V1.Projects.Unpause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "unpause"
        HTTP.Query.form(VercelContracts19.V1.Projects.Request.UnpauseQuery.self)
    }
}

extension VercelContracts19.V1.Projects {
    public enum Request {}
}

extension VercelContracts19.V1.Projects.Request {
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

extension VercelContracts19.V1.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Projects.Request {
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

extension VercelContracts19.V1.Projects.Request {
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

extension VercelContracts19.V1.Projects {
    public enum Reply {}
}

extension VercelContracts19.V1.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension VercelContracts19.V1.Projects {
    public typealias Daemons = VercelContracts1.V1.Projects.Daemons
}

extension VercelContracts19.V1.Projects {
    public typealias Members = VercelContracts1.V1.Projects.Members
}

extension VercelContracts19.V1.Projects {
    public typealias Traces = VercelContracts1.V1.Projects.Traces
}

extension VercelContracts19.V1.Projects {
    public typealias Avatar = VercelContracts13.V1.Projects.Avatar
}

extension VercelContracts19.V1.Projects {
    public typealias SharedConnectLinks = VercelContracts1.V1.Projects.SharedConnectLinks
}

extension VercelContracts19.V1.Projects {
    public typealias Domains = VercelContracts1.V1.Projects.Domains
}

extension VercelContracts19.V1.Projects {
    public typealias Env = VercelContracts1.V1.Projects.Env
}

extension VercelContracts19.V1.Projects {
    public typealias RollingRelease = VercelContracts1.V1.Projects.RollingRelease
}

extension VercelContracts19.V1.Projects {
    public typealias ProtectionBypass = VercelContracts1.V1.Projects.ProtectionBypass
}

extension VercelContracts19.V1.Projects {
    public typealias TrustedSources = VercelContracts1.V1.Projects.TrustedSources
}

extension VercelContracts19.V1.Projects {
    public typealias FeatureFlags = VercelContracts1.V1.Projects.FeatureFlags
}

extension VercelContracts19.V1.Projects {
    public typealias Deployments = VercelContracts1.V1.Projects.Deployments
}

extension VercelContracts19.V1.Projects {
    public typealias Routes = VercelContracts2.V1.Projects.Routes
}

extension VercelContracts19.V1.Projects {
    public typealias Rollback = VercelContracts2.V1.Projects.Rollback
}

extension VercelContracts19.V1.Projects {
    public typealias Microfrontends = VercelContracts2.V1.Projects.Microfrontends
}

extension VercelContracts19.V1.Projects {
    public typealias Promote = VercelContracts3.V1.Projects.Promote
}
