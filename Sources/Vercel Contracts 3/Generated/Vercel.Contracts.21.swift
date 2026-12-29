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

extension VercelContracts3.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(edgeConfigId: String, _ query: VercelContracts3.V1.GlobalConfig.Schema.Request.GetQuery) async throws(Vercel.Failure) -> JSON
            func create(
                edgeConfigId: String,
                _ query: VercelContracts3.V1.GlobalConfig.Schema.Request.CreateQuery,
                _ request: VercelContracts3.V1.GlobalConfig.Schema.Request.Create
            ) async throws(Vercel.Failure) -> JSON
            func delete(edgeConfigId: String, _ query: VercelContracts3.V1.GlobalConfig.Schema.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema: HTTP.Interface {}

extension VercelContracts3.V1.GlobalConfig.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "schema"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Schema.Request.GetQuery.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/global-config"
        \.edgeConfigId
        "schema"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Schema.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.GlobalConfig.Schema.Request.Create.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/global-config"
        \.edgeConfigId
        "schema"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Schema.Request.DeleteQuery.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema {
    public enum Request {}
}

extension VercelContracts3.V1.GlobalConfig.Schema.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("dryRun")
        public var dryRun: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(dryRun: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.dryRun = dryRun
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var definition: JSON

        public init(definition: JSON) {
            self.definition = definition
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Schema.Request {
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
