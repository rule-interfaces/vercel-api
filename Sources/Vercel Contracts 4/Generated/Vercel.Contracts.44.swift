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

extension VercelContracts4.V1.Security.PageIntegrity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var connectSrc: VercelContracts4.V1.Security.PageIntegrity.Resources.ConnectSrc { get }
            var scriptSrc: VercelContracts4.V1.Security.PageIntegrity.Resources.ScriptSrc { get }
            var approve: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve { get }
            var reject: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject { get }
            var delete: VercelContracts4.V1.Security.PageIntegrity.Resources.Delete { get }
            func list(_ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources: HTTP.Interface {}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/page-integrity/resources"
        HTTP.Query.form(VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources {
    public enum Request {}
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind?
        public var status: String?
        public var environment: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment?
        @Named("approvalScope")
        public var approvalScope: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope?
        public var q: String?
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind? = nil,
            status: String? = nil,
            environment: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment? = nil,
            approvalScope: VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope? = nil,
            q: String? = nil,
            approvalRuleKey: String? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.kind = kind
            self.status = status
            self.environment = environment
            self.approvalScope = approvalScope
            self.q = q
            self.approvalRuleKey = approvalRuleKey
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources {
    public enum Reply {}
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.ListPageIntegrityItemsReply])
        indirect case object(VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List.Object)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case script
        case header
        case connectSrc
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production
        case preview
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Request.ListQuery {
    public enum ApprovalScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case preview
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List.Object {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var total: Double
        public var next: String?

        public init(count: Double, total: Double, next: String? = nil) {
            self.count = count
            self.total = total
            self.next = next
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["items", "pagination"]) { return .object(try VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Vercel.ListPageIntegrityItemsReply.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.ListPageIntegrityItemsReply.coder).json(value)
                case .object(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var items: [Vercel.ListPageIntegrityItemsReply]
        public var pagination: VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List.Object.Pagination

        public init(items: [Vercel.ListPageIntegrityItemsReply], pagination: VercelContracts4.V1.Security.PageIntegrity.Resources.Reply.List.Object.Pagination) {
            self.items = items
            self.pagination = pagination
        }
    }
}
