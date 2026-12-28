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
public import Vercel_Types_2

extension VercelContracts4.V1.Networking.Networks.Privatelink {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            func list(networkId: String, _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.PrivateLinkNetworkEndpoint]
            func create(
                networkId: String,
                _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.CreateQuery,
                _ request: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.PrivateLinkNetworkEndpoint
            func get(
                networkId: String,
                endpointId: String,
                _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.GetQuery
            ) async throws(Vercel.Failure) -> Vercel.PrivateLinkNetworkEndpoint
            func update(
                networkId: String,
                endpointId: String,
                _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.PrivateLinkNetworkEndpoint
            func delete(networkId: String, endpointId: String, _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints: HTTP.Interface {}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/networking/networks"
        \.networkId
        "privatelink/endpoints"
        HTTP.Query.form(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/networking/networks"
        \.networkId
        "privatelink/endpoints"
        HTTP.Query.form(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.Create.self)
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/networking/networks"
        \.networkId
        "privatelink/endpoints"
        \.endpointId
        HTTP.Query.form(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/networking/networks"
        \.networkId
        "privatelink/endpoints"
        \.endpointId
        HTTP.Query.form(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.Update.self)
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/networking/networks"
        \.networkId
        "privatelink/endpoints"
        \.endpointId
        HTTP.Query.form(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints {
    public enum Request {}
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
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

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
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

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("awsServiceName")
        public var awsServiceName: String
        @Named("enablePrivateDns")
        public var enablePrivateDns: Bool?

        public init(name: String, awsServiceName: String, enablePrivateDns: Bool? = nil) {
            self.name = name
            self.awsServiceName = awsServiceName
            self.enablePrivateDns = enablePrivateDns
        }
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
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

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("enablePrivateDns")
        public var enablePrivateDns: Bool?

        public init(name: String? = nil, enablePrivateDns: Bool? = nil) {
            self.name = name
            self.enablePrivateDns = enablePrivateDns
        }
    }
}

extension VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request {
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
