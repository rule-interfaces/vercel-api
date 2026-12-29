public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Avatar: Avatar.Interface, Sendable {
        public protocol Interface {
            func create(idOrName: String, _ query: VercelContracts2.V1.Projects.Avatar.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> Vercel.Projects2
            func delete(idOrName: String, _ query: VercelContracts2.V1.Projects.Avatar.Request.DeleteQuery) async throws(Vercel.Failure) -> Vercel.Projects2
        }
    }
}

extension VercelContracts2.V1.Projects.Avatar: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Avatar.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "avatar"
        HTTP.Query.form(VercelContracts2.V1.Projects.Avatar.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension VercelContracts2.V1.Projects.Avatar.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "avatar"
        HTTP.Query.form(VercelContracts2.V1.Projects.Avatar.Request.DeleteQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Avatar {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Avatar.Request {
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

extension VercelContracts2.V1.Projects.Avatar.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
