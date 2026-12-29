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
public import Vercel_Types

extension VercelContracts4.V1.Vcr.Repository.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func delete(idOrName: String, _ query: VercelContracts4.V1.Vcr.Repository.Permissions.All.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.All: HTTP.Interface {}

extension VercelContracts4.V1.Vcr.Repository.Permissions.All.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vcr/repository"
        \.idOrName
        "permissions/all"
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Permissions.All.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.All {
    public enum Request {}
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.All.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}
