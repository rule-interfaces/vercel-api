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

extension VercelContracts11.V5.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func list(domain: String, _ query: VercelContracts11.V5.Domains.Records.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts11.V5.Domains.Records.Reply.List
        }
    }
}

extension VercelContracts11.V5.Domains.Records: HTTP.Interface {}

extension VercelContracts11.V5.Domains.Records.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/domains"
        \.domain
        "records"
        HTTP.Query.form(VercelContracts11.V5.Domains.Records.Request.ListQuery.self)
    }
}

extension VercelContracts11.V5.Domains.Records {
    public enum Request {}
}

extension VercelContracts11.V5.Domains.Records.Request {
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

extension VercelContracts11.V5.Domains.Records {
    public enum Reply {}
}

extension VercelContracts11.V5.Domains.Records.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V5.Domains.Records.Reply.List.Object)
        indirect case pagination(VercelContracts11.V5.Domains.Records.Reply.List.Pagination)
        case other(JSON)
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List.Object.Records.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "ALIAS": .alias
            case "CAA": .caa
            case "CNAME": .cname
            case "HTTPS": .https
            case "MX": .mx
            case "NS": .ns
            case "SRV": .srv
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .alias: "ALIAS"
        case .caa: "CAA"
        case .cname: "CNAME"
        case .https: "HTTPS"
        case .mx: "MX"
        case .ns: "NS"
        case .srv: "SRV"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List.Object.Records {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case alias
        case caa
        case cname
        case https
        case mx
        case ns
        case srv
        case txt
        case other(String)
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var id: String
        public var name: String
        public var slug: String
        public var type: VercelContracts11.V5.Domains.Records.Reply.List.Object.Records.TypeValue
        public var value: String
        public var comment: String?
        public var created: Double?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("mxPriority")
        public var mxPriority: Double?
        public var priority: Double?
        public var ttl: Double?
        public var updated: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            creator: String,
            id: String,
            name: String,
            slug: String,
            type: VercelContracts11.V5.Domains.Records.Reply.List.Object.Records.TypeValue,
            value: String,
            comment: String? = nil,
            created: Double? = nil,
            createdAt: Double? = nil,
            mxPriority: Double? = nil,
            priority: Double? = nil,
            ttl: Double? = nil,
            updated: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.creator = creator
            self.id = id
            self.name = name
            self.slug = slug
            self.type = type
            self.value = value
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.mxPriority = mxPriority
            self.priority = priority
            self.ttl = ttl
            self.updated = updated
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List.Pagination.Records.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "ALIAS": .alias
            case "CAA": .caa
            case "CNAME": .cname
            case "HTTPS": .https
            case "MX": .mx
            case "NS": .ns
            case "SRV": .srv
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .alias: "ALIAS"
        case .caa: "CAA"
        case .cname: "CNAME"
        case .https: "HTTPS"
        case .mx: "MX"
        case .ns: "NS"
        case .srv: "SRV"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List.Pagination.Records {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case alias
        case caa
        case cname
        case https
        case mx
        case ns
        case srv
        case txt
        case other(String)
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List.Pagination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var id: String
        public var name: String
        public var slug: String
        public var type: VercelContracts11.V5.Domains.Records.Reply.List.Pagination.Records.TypeValue
        public var value: String
        public var comment: String?
        public var created: Double?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("mxPriority")
        public var mxPriority: Double?
        public var priority: Double?
        public var ttl: Double?
        public var updated: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            creator: String,
            id: String,
            name: String,
            slug: String,
            type: VercelContracts11.V5.Domains.Records.Reply.List.Pagination.Records.TypeValue,
            value: String,
            comment: String? = nil,
            created: Double? = nil,
            createdAt: Double? = nil,
            mxPriority: Double? = nil,
            priority: Double? = nil,
            ttl: Double? = nil,
            updated: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.creator = creator
            self.id = id
            self.name = name
            self.slug = slug
            self.type = type
            self.value = value
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.mxPriority = mxPriority
            self.priority = priority
            self.ttl = ttl
            self.updated = updated
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "records"]) { return .pagination(try VercelContracts11.V5.Domains.Records.Reply.List.Pagination.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["records"]) { return .object(try VercelContracts11.V5.Domains.Records.Reply.List.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V5.Domains.Records.Reply.List.Object.coder.json(value)
                case .pagination(let value): try VercelContracts11.V5.Domains.Records.Reply.List.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var records: [VercelContracts11.V5.Domains.Records.Reply.List.Object.Records]

        public init(records: [VercelContracts11.V5.Domains.Records.Reply.List.Object.Records]) {
            self.records = records
        }
    }
}

extension VercelContracts11.V5.Domains.Records.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        public var records: [VercelContracts11.V5.Domains.Records.Reply.List.Pagination.Records]

        public init(pagination: Vercel.Pagination, records: [VercelContracts11.V5.Domains.Records.Reply.List.Pagination.Records]) {
            self.pagination = pagination
            self.records = records
        }
    }
}
