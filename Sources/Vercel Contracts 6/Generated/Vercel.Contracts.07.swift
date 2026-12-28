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

extension VercelContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalConfig: GlobalConfig.Interface, Sendable {
        public protocol Interface {
            var items: VercelContracts6.V1.GlobalConfig.Items { get }
            var schema: VercelContracts6.V1.GlobalConfig.Schema { get }
            var item: VercelContracts6.V1.GlobalConfig.Item { get }
            var tokens: VercelContracts6.V1.GlobalConfig.Tokens { get }
            var token: VercelContracts6.V1.GlobalConfig.Token { get }
            var backups: VercelContracts6.V1.GlobalConfig.Backups { get }
            func list(_ query: VercelContracts6.V1.GlobalConfig.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts6.V1.GlobalConfig.Reply.List]
            func create(
                _ query: VercelContracts6.V1.GlobalConfig.Request.CreateQuery,
                _ request: VercelContracts6.V1.GlobalConfig.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Reply.Create
            func get(edgeConfigId: String, _ query: VercelContracts6.V1.GlobalConfig.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Reply.Get
            func replace(
                edgeConfigId: String,
                _ query: VercelContracts6.V1.GlobalConfig.Request.ReplaceQuery,
                _ request: VercelContracts6.V1.GlobalConfig.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Reply.Replace
            func delete(edgeConfigId: String, _ query: VercelContracts6.V1.GlobalConfig.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.GlobalConfig: HTTP.Interface {}

extension VercelContracts6.V1.GlobalConfig.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/global-config"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V1.GlobalConfig.Request.Create.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Request.GetQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/global-config"
        \.edgeConfigId
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts6.V1.GlobalConfig.Request.Replace.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/global-config"
        \.edgeConfigId
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig {
    public enum Request {}
}

extension VercelContracts6.V1.GlobalConfig.Request {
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

extension VercelContracts6.V1.GlobalConfig.Request {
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

extension VercelContracts6.V1.GlobalConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var items: JSON?

        public init(slug: String, items: JSON? = nil) {
            self.slug = slug
            self.items = items
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Request {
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

extension VercelContracts6.V1.GlobalConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Request {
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

extension VercelContracts6.V1.GlobalConfig {
    public enum Reply {}
}

extension VercelContracts6.V1.GlobalConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var digest: String
        public var id: String
        @Named("itemCount")
        public var itemCount: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?

        public init(createdAt: Double, digest: String, id: String, itemCount: Double, ownerId: String, sizeInBytes: Double, slug: String, updatedAt: Double, createdBy: String? = nil) {
            self.createdAt = createdAt
            self.digest = digest
            self.id = id
            self.itemCount = itemCount
            self.ownerId = ownerId
            self.sizeInBytes = sizeInBytes
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var digest: String
        public var id: String
        @Named("itemCount")
        public var itemCount: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?

        public init(createdAt: Double, digest: String, id: String, itemCount: Double, ownerId: String, sizeInBytes: Double, slug: String, updatedAt: Double, createdBy: String? = nil) {
            self.createdAt = createdAt
            self.digest = digest
            self.id = id
            self.itemCount = itemCount
            self.ownerId = ownerId
            self.sizeInBytes = sizeInBytes
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var digest: String
        public var id: String
        @Named("itemCount")
        public var itemCount: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?

        public init(createdAt: Double, digest: String, id: String, itemCount: Double, ownerId: String, sizeInBytes: Double, slug: String, updatedAt: Double, createdBy: String? = nil) {
            self.createdAt = createdAt
            self.digest = digest
            self.id = id
            self.itemCount = itemCount
            self.ownerId = ownerId
            self.sizeInBytes = sizeInBytes
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var digest: String
        public var id: String
        @Named("itemCount")
        public var itemCount: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?

        public init(createdAt: Double, digest: String, id: String, itemCount: Double, ownerId: String, sizeInBytes: Double, slug: String, updatedAt: Double, createdBy: String? = nil) {
            self.createdAt = createdAt
            self.digest = digest
            self.id = id
            self.itemCount = itemCount
            self.ownerId = ownerId
            self.sizeInBytes = sizeInBytes
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
        }
    }
}
