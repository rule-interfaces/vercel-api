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

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var transferRequest: VercelContracts6.Projects.TransferRequest { get }
            func transferRequestIdOrName(
                idOrName: String,
                _ query: VercelContracts6.Projects.Request.TransferRequestIdOrNameQuery,
                _ request: VercelContracts6.Projects.Request.TransferRequestIdOrName
            ) async throws(Vercel.Failure) -> VercelContracts6.Projects.Reply.TransferRequestIdOrName
        }
    }
}

extension VercelContracts6.Projects: HTTP.Interface {}

extension VercelContracts6.Projects.TransferRequestIdOrName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        \.idOrName
        "transfer-request"
        HTTP.Query.form(VercelContracts6.Projects.Request.TransferRequestIdOrNameQuery.self)
        HTTP.Body.json(VercelContracts6.Projects.Request.TransferRequestIdOrName.self)
    }
}

extension VercelContracts6.Projects {
    public enum Request {}
}

extension VercelContracts6.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TransferRequestIdOrNameQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRequestIdOrName: Hashable, Sendable, JSON.Coded {
        @Named("callbackUrl")
        public var callbackUrl: String?
        @Named("callbackSecret")
        public var callbackSecret: String?
        @Named("appId")
        public var appId: String?
        @Named("clientId")
        public var clientId: String?

        public init(callbackUrl: String? = nil, callbackSecret: String? = nil, appId: String? = nil, clientId: String? = nil) {
            self.callbackUrl = callbackUrl
            self.callbackSecret = callbackSecret
            self.appId = appId
            self.clientId = clientId
        }
    }
}

extension VercelContracts6.Projects {
    public enum Reply {}
}

extension VercelContracts6.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRequestIdOrName: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}
