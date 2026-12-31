import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts2.V1.Projects.Daemons {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func replace(
                idOrName: String,
                daemonName: String,
                _ query: VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery,
                _ request: [String: Int64?]
            ) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply
            func restart(
                idOrName: String,
                daemonName: String,
                instanceId: String,
                _ query: VercelContracts2.V1.Projects.Daemons.Instances.Request.RestartQuery
            ) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply
        }
    }
}

extension VercelContracts2.V1.Projects.Daemons.Instances: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Daemons.Instances.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "daemons"
        \.daemonName
        "instances"
        HTTP.Query.form(VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery.self)
        HTTP.Body.json([String: Int64?].self)
    }
}

extension VercelContracts2.V1.Projects.Daemons.Instances.Restart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "daemons"
        \.daemonName
        "instances"
        \.instanceId
        "restart"
        HTTP.Query.form(VercelContracts2.V1.Projects.Daemons.Instances.Request.RestartQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Daemons.Instances {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Daemons.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var target: VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery.Target?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(target: VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery.Target? = nil, customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.target = target
            self.customEnvironmentId = customEnvironmentId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Daemons.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestartQuery: Hashable, Sendable, Form.Coded {
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.customEnvironmentId = customEnvironmentId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery.Target {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery {
    public enum Target: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production
        case preview
    }
}
