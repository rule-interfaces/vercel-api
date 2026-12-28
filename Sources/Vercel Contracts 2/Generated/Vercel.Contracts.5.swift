import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rollback: Rollback.Interface, Sendable {
        public protocol Interface {
            var updateDescription: VercelContracts2.V1.Projects.Rollback.UpdateDescription { get }
            func update(idOrName: String, deploymentId: String, _ query: VercelContracts2.V1.Projects.Rollback.Request.UpdateQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Projects.Rollback: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Rollback.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "rollback"
        \.deploymentId
        HTTP.Query.form(VercelContracts2.V1.Projects.Rollback.Request.UpdateQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Rollback {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Rollback.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var description: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(description: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.description = description
            self.teamId = teamId
            self.slug = slug
        }
    }
}
