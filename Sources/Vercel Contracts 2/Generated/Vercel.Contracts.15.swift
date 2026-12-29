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
public import Vercel_Types_4

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RollingRelease: RollingRelease.Interface, Sendable {
        public protocol Interface {
            var billing: VercelContracts2.V1.Projects.RollingRelease.Billing { get }
            var config: VercelContracts2.V1.Projects.RollingRelease.Config { get }
            var approveStage: VercelContracts2.V1.Projects.RollingRelease.ApproveStage { get }
            var start: VercelContracts2.V1.Projects.RollingRelease.Start { get }
            var complete: VercelContracts2.V1.Projects.RollingRelease.Complete { get }
            func get(idOrName: String, _ query: VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetRollingReleaseReply
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease: HTTP.Interface {}

extension VercelContracts2.V1.Projects.RollingRelease.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "rolling-release"
        HTTP.Query.form(VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Projects.RollingRelease {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.RollingRelease.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var state: VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery.State?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(state: VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery.State? = nil, teamId: String? = nil, slug: String? = nil) {
            self.state = state
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case complete = "COMPLETE"
        case aborted = "ABORTED"
    }
}
