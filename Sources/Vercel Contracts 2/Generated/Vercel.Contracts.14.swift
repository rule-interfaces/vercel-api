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
public import Vercel_Types_4

extension VercelContracts2.V1.Projects.RollingRelease {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Complete: Complete.Interface, Sendable {
        public protocol Interface {
            func create(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.RollingRelease.Complete.Request.CreateQuery,
                _ request: VercelContracts2.V1.Projects.RollingRelease.Complete.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.GetRollingReleaseReply
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Complete: HTTP.Interface {}

extension VercelContracts2.V1.Projects.RollingRelease.Complete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "rolling-release/complete"
        HTTP.Query.form(VercelContracts2.V1.Projects.RollingRelease.Complete.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.RollingRelease.Complete.Request.Create.self)
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Complete {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.RollingRelease.Complete.Request {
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

extension VercelContracts2.V1.Projects.RollingRelease.Complete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("canaryDeploymentId")
        public var canaryDeploymentId: String

        public init(canaryDeploymentId: String) {
            self.canaryDeploymentId = canaryDeploymentId
        }
    }
}
