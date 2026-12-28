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

extension VercelContracts10.V8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certs: Certs.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: VercelContracts10.V8.Certs.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.Get
            func delete(id: String, _ query: VercelContracts10.V8.Certs.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
            func list(_ query: VercelContracts10.V8.Certs.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.List
            func create(
                _ query: VercelContracts10.V8.Certs.Request.CreateQuery,
                _ request: VercelContracts10.V8.Certs.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.Create
            func replace(
                _ query: VercelContracts10.V8.Certs.Request.ReplaceQuery,
                _ request: VercelContracts10.V8.Certs.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.Replace
        }
    }
}

extension VercelContracts10.V8.Certs: HTTP.Interface {}

extension VercelContracts10.V8.Certs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v8/certs"
        \.id
        HTTP.Query.form(VercelContracts10.V8.Certs.Request.GetQuery.self)
    }
}

extension VercelContracts10.V8.Certs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v8/certs"
        \.id
        HTTP.Query.form(VercelContracts10.V8.Certs.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.V8.Certs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v8/certs"
        HTTP.Query.form(VercelContracts10.V8.Certs.Request.ListQuery.self)
    }
}

extension VercelContracts10.V8.Certs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v8/certs"
        HTTP.Query.form(VercelContracts10.V8.Certs.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.V8.Certs.Request.Create.self)
    }
}

extension VercelContracts10.V8.Certs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v8/certs"
        HTTP.Query.form(VercelContracts10.V8.Certs.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts10.V8.Certs.Request.Replace.self)
    }
}

extension VercelContracts10.V8.Certs {
    public enum Request {}
}

extension VercelContracts10.V8.Certs.Request {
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

extension VercelContracts10.V8.Certs.Request {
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

extension VercelContracts10.V8.Certs.Request {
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

extension VercelContracts10.V8.Certs.Request {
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

extension VercelContracts10.V8.Certs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cns: [String]?

        public init(cns: [String]? = nil) {
            self.cns = cns
        }
    }
}

extension VercelContracts10.V8.Certs.Request {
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

extension VercelContracts10.V8.Certs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var ca: String
        public var key: String
        public var cert: String
        @Named("skipValidation")
        public var skipValidation: Bool?

        public init(ca: String, key: String, cert: String, skipValidation: Bool? = nil) {
            self.ca = ca
            self.key = key
            self.cert = cert
            self.skipValidation = skipValidation
        }
    }
}

extension VercelContracts10.V8.Certs {
    public enum Reply {}
}

extension VercelContracts10.V8.Certs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var cns: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("expiresAt")
        public var expiresAt: Double
        public var id: String

        public init(autoRenew: Bool, cns: [String], createdAt: Double, expiresAt: Double, id: String) {
            self.autoRenew = autoRenew
            self.cns = cns
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
        }
    }
}

extension VercelContracts10.V8.Certs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var certs: [VercelContracts10.V8.Certs.Reply.List.Certs]
        public var pagination: Vercel.Pagination

        public init(certs: [VercelContracts10.V8.Certs.Reply.List.Certs], pagination: Vercel.Pagination) {
            self.certs = certs
            self.pagination = pagination
        }
    }
}

extension VercelContracts10.V8.Certs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var cns: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("expiresAt")
        public var expiresAt: Double
        public var id: String

        public init(autoRenew: Bool, cns: [String], createdAt: Double, expiresAt: Double, id: String) {
            self.autoRenew = autoRenew
            self.cns = cns
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
        }
    }
}

extension VercelContracts10.V8.Certs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var cns: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("expiresAt")
        public var expiresAt: Double
        public var id: String

        public init(autoRenew: Bool, cns: [String], createdAt: Double, expiresAt: Double, id: String) {
            self.autoRenew = autoRenew
            self.cns = cns
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
        }
    }
}

extension VercelContracts10.V8.Certs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certs: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var cns: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("expiresAt")
        public var expiresAt: Double
        public var id: String

        public init(autoRenew: Bool, cns: [String], createdAt: Double, expiresAt: Double, id: String) {
            self.autoRenew = autoRenew
            self.cns = cns
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
        }
    }
}
