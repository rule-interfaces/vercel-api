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
public import Vercel_Types_1

extension VercelContracts3.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(edgeConfigId: String, _ query: VercelContracts3.V1.GlobalConfig.Tokens.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.GlobalConfigToken]
            func delete(
                edgeConfigId: String,
                _ query: VercelContracts3.V1.GlobalConfig.Tokens.Request.DeleteQuery,
                _ request: VercelContracts3.V1.GlobalConfig.Tokens.Request.Delete
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Tokens: HTTP.Interface {}

extension VercelContracts3.V1.GlobalConfig.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "tokens"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Tokens.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Tokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/global-config"
        \.edgeConfigId
        "tokens"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Tokens.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts3.V1.GlobalConfig.Tokens.Request.Delete.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Tokens {
    public enum Request {}
}

extension VercelContracts3.V1.GlobalConfig.Tokens.Request {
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

extension VercelContracts3.V1.GlobalConfig.Tokens.Request {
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

extension VercelContracts3.V1.GlobalConfig.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var tokens: [String]?
        public var ids: [String]?

        public init(tokens: [String]? = nil, ids: [String]? = nil) {
            self.tokens = tokens
            self.ids = ids
        }
    }
}
