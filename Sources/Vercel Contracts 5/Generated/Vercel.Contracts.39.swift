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
public import Vercel_Types_2

extension VercelContracts5.V8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certs: Certs.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: VercelContracts5.V8.Certs.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply
            func delete(id: String, _ query: VercelContracts5.V8.Certs.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
            func list(_ query: VercelContracts5.V8.Certs.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V8.Certs.Reply.List
            func create(_ query: VercelContracts5.V8.Certs.Request.CreateQuery, _ request: VercelContracts5.V8.Certs.Request.Create) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply
            func replace(_ query: VercelContracts5.V8.Certs.Request.ReplaceQuery, _ request: VercelContracts5.V8.Certs.Request.Replace) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply
        }
    }
}

extension VercelContracts5.V8.Certs: HTTP.Interface {}

extension VercelContracts5.V8.Certs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v8/certs"
        \.id
        HTTP.Query.form(VercelContracts5.V8.Certs.Request.GetQuery.self)
    }
}

extension VercelContracts5.V8.Certs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v8/certs"
        \.id
        HTTP.Query.form(VercelContracts5.V8.Certs.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V8.Certs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v8/certs"
        HTTP.Query.form(VercelContracts5.V8.Certs.Request.ListQuery.self)
    }
}

extension VercelContracts5.V8.Certs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v8/certs"
        HTTP.Query.form(VercelContracts5.V8.Certs.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V8.Certs.Request.Create.self)
    }
}

extension VercelContracts5.V8.Certs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v8/certs"
        HTTP.Query.form(VercelContracts5.V8.Certs.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts5.V8.Certs.Request.Replace.self)
    }
}

extension VercelContracts5.V8.Certs {
    public enum Request {}
}

extension VercelContracts5.V8.Certs.Request {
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

extension VercelContracts5.V8.Certs.Request {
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

extension VercelContracts5.V8.Certs.Request {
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

extension VercelContracts5.V8.Certs.Request {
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

extension VercelContracts5.V8.Certs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cns: [String]?

        public init(cns: [String]? = nil) {
            self.cns = cns
        }
    }
}

extension VercelContracts5.V8.Certs.Request {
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

extension VercelContracts5.V8.Certs.Request {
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

extension VercelContracts5.V8.Certs {
    public enum Reply {}
}

extension VercelContracts5.V8.Certs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var certs: [Vercel.GetCertByIdReply]
        public var pagination: Vercel.Pagination

        public init(certs: [Vercel.GetCertByIdReply], pagination: Vercel.Pagination) {
            self.certs = certs
            self.pagination = pagination
        }
    }
}
