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

extension VercelContracts2.V1.Projects.Promote {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts2.V1.Projects.Promote.Aliases.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Promote.Aliases.Reply.List
        }
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Promote.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "promote/aliases"
        HTTP.Query.form(VercelContracts2.V1.Projects.Promote.Aliases.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: Double?
        public var until: Double?
        @Named("failedOnly")
        public var failedOnly: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Double? = nil, since: Double? = nil, until: Double? = nil, failedOnly: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
            self.failedOnly = failedOnly
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case aliases(VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.AliasesValue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.AliasesValue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case pending
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasesValue: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var id: String
        public var status: VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.AliasesValue.Status

        public init(alias: String, id: String, status: VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.AliasesValue.Status) {
            self.alias = alias
            self.id = id
            self.status = status
        }
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["aliases", "pagination"]) { return .aliases(try VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .aliases(let value): try VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Promote.Aliases.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var aliases: [VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.AliasesValue]
        public var pagination: Vercel.Pagination

        public init(aliases: [VercelContracts2.V1.Projects.Promote.Aliases.Reply.List.Aliases.AliasesValue], pagination: Vercel.Pagination) {
            self.aliases = aliases
            self.pagination = pagination
        }
    }
}
