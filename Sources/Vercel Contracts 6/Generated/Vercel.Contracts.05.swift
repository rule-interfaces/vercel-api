import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts6.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func get(edgeConfigId: String, token: String, _ query: VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdTokenQuery) async throws(Vercel.Failure) -> Vercel.GlobalConfigToken
            func get(
                edgeConfigId: String,
                _ query: VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQuery,
                _ headers: VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQueryHeaders
            ) async throws(Vercel.Failure) -> Vercel.GlobalConfigTokenMetadata
            func create(
                edgeConfigId: String,
                _ query: VercelContracts6.V1.GlobalConfig.Token.Request.CreateQuery,
                _ request: VercelContracts6.V1.GlobalConfig.Token.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Token.Reply.Create
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Token: HTTP.Interface {}

extension VercelContracts6.V1.GlobalConfig.Token.GetEdgeConfigIdToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "token"
        \.token
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdTokenQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Token.GetEdgeConfigIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "token"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQuery.self)
        HTTP.Header.record(VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQueryHeaders.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/global-config"
        \.edgeConfigId
        "token"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Token.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V1.GlobalConfig.Token.Request.Create.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Token {
    public enum Request {}
}

extension VercelContracts6.V1.GlobalConfig.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEdgeConfigIdTokenQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEdgeConfigIdQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Token.Request {
    public struct GetEdgeConfigIdQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xVercelGlobalConfigToken: String

        public init(xVercelGlobalConfigToken: String) {
            self.xVercelGlobalConfigToken = xVercelGlobalConfigToken
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Token.Request {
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

extension VercelContracts6.V1.GlobalConfig.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var label: String

        public init(label: String) {
            self.label = label
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Token {
    public enum Reply {}
}

extension VercelContracts6.V1.GlobalConfig.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var token: String

        public init(id: String, token: String) {
            self.id = id
            self.token = token
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQueryHeaders {
    public static var names: [String] { ["x-vercel-global-config-token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xVercelGlobalConfigToken: values.xVercelGlobalConfigToken)
    }

    public var values: Values { .init(xVercelGlobalConfigToken: xVercelGlobalConfigToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-vercel-global-config-token")
        public var xVercelGlobalConfigToken: String

        public init(xVercelGlobalConfigToken: String) {
            self.xVercelGlobalConfigToken = xVercelGlobalConfigToken
        }
    }
}
