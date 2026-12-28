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
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tlds: Tlds.Interface, Sendable {
        public protocol Interface {
            var supported: VercelContracts5.V1.Registrar.Tlds.Supported { get }
            var price: VercelContracts5.V1.Registrar.Tlds.Price { get }
            func get(tld: String, _ query: VercelContracts5.V1.Registrar.Tlds.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Tlds.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Registrar.Tlds: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Tlds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/registrar/tlds/supported")
        "v1/registrar/tlds"
        \.tld
        HTTP.Query.form(VercelContracts5.V1.Registrar.Tlds.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Tlds {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Tlds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Tlds {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Tlds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("supportedLanguageCodes")
        public var supportedLanguageCodes: [String: String]

        public init(supportedLanguageCodes: [String: String]) {
            self.supportedLanguageCodes = supportedLanguageCodes
        }
    }
}
