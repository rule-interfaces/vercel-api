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

extension VercelContracts4.V1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts4.V1.Connect.Networks.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.Network]
            func create(
                _ query: VercelContracts4.V1.Connect.Networks.Request.CreateQuery,
                _ request: VercelContracts4.V1.Connect.Networks.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.Network
            func get(networkId: String, _ query: VercelContracts4.V1.Connect.Networks.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Network
            func update(
                networkId: String,
                _ query: VercelContracts4.V1.Connect.Networks.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Connect.Networks.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Network
            func delete(networkId: String, _ query: VercelContracts4.V1.Connect.Networks.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Connect.Networks: HTTP.Interface {}

extension VercelContracts4.V1.Connect.Networks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/connect/networks"
        HTTP.Query.form(VercelContracts4.V1.Connect.Networks.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Connect.Networks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/networks"
        HTTP.Query.form(VercelContracts4.V1.Connect.Networks.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Connect.Networks.Request.Create.self)
    }
}

extension VercelContracts4.V1.Connect.Networks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/connect/networks"
        \.networkId
        HTTP.Query.form(VercelContracts4.V1.Connect.Networks.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Connect.Networks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/connect/networks"
        \.networkId
        HTTP.Query.form(VercelContracts4.V1.Connect.Networks.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Connect.Networks.Request.Update.self)
    }
}

extension VercelContracts4.V1.Connect.Networks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/connect/networks"
        \.networkId
        HTTP.Query.form(VercelContracts4.V1.Connect.Networks.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Connect.Networks {
    public enum Request {}
}

extension VercelContracts4.V1.Connect.Networks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeHostedZones")
        public var includeHostedZones: Bool?
        @Named("includePeeringConnections")
        public var includePeeringConnections: Bool?
        @Named("includeProjects")
        public var includeProjects: Bool?
        public var search: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeHostedZones: Bool? = nil, includePeeringConnections: Bool? = nil, includeProjects: Bool? = nil, search: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeHostedZones = includeHostedZones
            self.includePeeringConnections = includePeeringConnections
            self.includeProjects = includeProjects
            self.search = search
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Connect.Networks.Request {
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

extension VercelContracts4.V1.Connect.Networks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cidr: String
        public var name: String
        public var region: String
        @Named("awsAvailabilityZoneIds")
        public var awsAvailabilityZoneIds: [String]?

        public init(cidr: String, name: String, region: String, awsAvailabilityZoneIds: [String]? = nil) {
            self.cidr = cidr
            self.name = name
            self.region = region
            self.awsAvailabilityZoneIds = awsAvailabilityZoneIds
        }
    }
}

extension VercelContracts4.V1.Connect.Networks.Request {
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

extension VercelContracts4.V1.Connect.Networks.Request {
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

extension VercelContracts4.V1.Connect.Networks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts4.V1.Connect.Networks.Request {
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
