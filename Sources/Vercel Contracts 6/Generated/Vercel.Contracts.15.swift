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

extension VercelContracts6.V5.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func list(domain: String, _ query: VercelContracts6.V5.Domains.Records.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V5.Domains.Records.Reply.List
        }
    }
}

extension VercelContracts6.V5.Domains.Records: HTTP.Interface {}

extension VercelContracts6.V5.Domains.Records.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/domains"
        \.domain
        "records"
        HTTP.Query.form(VercelContracts6.V5.Domains.Records.Request.ListQuery.self)
    }
}

extension VercelContracts6.V5.Domains.Records {
    public enum Request {}
}

extension VercelContracts6.V5.Domains.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: String?
        public var since: String?
        public var until: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: String? = nil, since: String? = nil, until: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V5.Domains.Records {
    public enum Reply {}
}

extension VercelContracts6.V5.Domains.Records.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V5.Domains.Records.Reply.List.Object)
        indirect case pagination(VercelContracts6.V5.Domains.Records.Reply.List.Pagination)
        case other(JSON)
    }
}

extension VercelContracts6.V5.Domains.Records.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "records"]) { return .pagination(try VercelContracts6.V5.Domains.Records.Reply.List.Pagination.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["records"]) { return .object(try VercelContracts6.V5.Domains.Records.Reply.List.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V5.Domains.Records.Reply.List.Object.coder.json(value)
                case .pagination(let value): try VercelContracts6.V5.Domains.Records.Reply.List.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V5.Domains.Records.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var records: [Vercel.Records]

        public init(records: [Vercel.Records]) {
            self.records = records
        }
    }
}

extension VercelContracts6.V5.Domains.Records.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        public var records: [Vercel.Records]

        public init(pagination: Vercel.Pagination, records: [Vercel.Records]) {
            self.pagination = pagination
            self.records = records
        }
    }
}
