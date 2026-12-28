import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts10.V8.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func get(id: String, fileId: String, _ query: VercelContracts10.V8.Deployments.Files.Request.GetQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts10.V8.Deployments.Files: HTTP.Interface {}

extension VercelContracts10.V8.Deployments.Files.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v8/deployments"
        \.id
        "files"
        \.fileId
        HTTP.Query.form(VercelContracts10.V8.Deployments.Files.Request.GetQuery.self)
    }
}

extension VercelContracts10.V8.Deployments.Files {
    public enum Request {}
}

extension VercelContracts10.V8.Deployments.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(path: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.path = path
            self.teamId = teamId
            self.slug = slug
        }
    }
}
