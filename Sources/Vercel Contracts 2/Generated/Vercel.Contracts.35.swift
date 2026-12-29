public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts2.V1.Projects.Rollback {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateDescription: UpdateDescription.Interface, Sendable {
        public protocol Interface {
            func update(idOrName: String, deploymentId: String, _ request: VercelContracts2.V1.Projects.Rollback.UpdateDescription.Request.Update) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Projects.Rollback.UpdateDescription: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Rollback.UpdateDescription.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "rollback"
        \.deploymentId
        "update-description"
        HTTP.Body.json(VercelContracts2.V1.Projects.Rollback.UpdateDescription.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.Rollback.UpdateDescription {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Rollback.UpdateDescription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}
