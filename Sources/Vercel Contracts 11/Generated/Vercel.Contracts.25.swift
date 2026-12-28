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
public import Vercel_Types_1

extension VercelContracts11.V6.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: VercelContracts11.V6.Deployments.Files.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.FileTree]
        }
    }
}

extension VercelContracts11.V6.Deployments.Files: HTTP.Interface {}

extension VercelContracts11.V6.Deployments.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v6/deployments"
        \.id
        "files"
        HTTP.Query.form(VercelContracts11.V6.Deployments.Files.Request.ListQuery.self)
    }
}

extension VercelContracts11.V6.Deployments.Files {
    public enum Request {}
}

extension VercelContracts11.V6.Deployments.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
