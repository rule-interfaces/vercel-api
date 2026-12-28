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

extension VercelContracts4.V1.Security.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bypass: Bypass.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts4.V1.Security.Firewall.Bypass.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.List
            func create(
                _ query: VercelContracts4.V1.Security.Firewall.Bypass.Request.CreateQuery,
                _ request: VercelContracts4.V1.Security.Firewall.Bypass.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create
            func delete(
                _ query: VercelContracts4.V1.Security.Firewall.Bypass.Request.DeleteQuery,
                _ request: VercelContracts4.V1.Security.Firewall.Bypass.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.Delete
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.Bypass.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/bypass"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Bypass.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/firewall/bypass"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Bypass.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.Bypass.Request.Create.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/security/firewall/bypass"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Bypass.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.Bypass.Request.Delete.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var limit: Double?
        @Named("sourceIp")
        public var sourceIp: String?
        public var domain: String?
        @Named("projectScope")
        public var projectScope: Bool?
        public var offset: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            limit: Double? = nil,
            sourceIp: String? = nil,
            domain: String? = nil,
            projectScope: Bool? = nil,
            offset: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.limit = limit
            self.sourceIp = sourceIp
            self.domain = domain
            self.projectScope = projectScope
            self.offset = offset
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Named("projectScope")
        public var projectScope: Bool?
        @Named("sourceIp")
        public var sourceIp: String?
        @Named("allSources")
        public var allSources: Bool?
        public var ttl: Double?
        public var note: String?

        public init(domain: String? = nil, projectScope: Bool? = nil, sourceIp: String? = nil, allSources: Bool? = nil, ttl: Double? = nil, note: String? = nil) {
            self.domain = domain
            self.projectScope = projectScope
            self.sourceIp = sourceIp
            self.allSources = allSources
            self.ttl = ttl
            self.note = note
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Named("projectScope")
        public var projectScope: Bool?
        @Named("sourceIp")
        public var sourceIp: String?
        @Named("allSources")
        public var allSources: Bool?
        public var note: String?

        public init(domain: String? = nil, projectScope: Bool? = nil, sourceIp: String? = nil, allSources: Bool? = nil, note: String? = nil) {
            self.domain = domain
            self.projectScope = projectScope
            self.sourceIp = sourceIp
            self.allSources = allSources
            self.note = note
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass {
    public enum Reply {}
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Result]
        public var pagination: VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Pagination?

        public init(result: [VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Result], pagination: VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Pagination? = nil) {
            self.result = result
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case pagination(VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Pagination)
        indirect case object(VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ok: Bool

        public init(ok: Bool) {
            self.ok = ok
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Result.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Result {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case bypass
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("OwnerId")
        public var ownerId: String

        public init(id: String, ownerId: String) {
            self.id = id
            self.ownerId = ownerId
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("CreatedAt")
        public var createdAt: String
        @Named("Domain")
        public var domain: String
        @Named("Id")
        public var id: String
        @Named("Ip")
        public var ip: String
        @Named("OwnerId")
        public var ownerId: String
        @Named("UpdatedAt")
        public var updatedAt: String
        @Named("UpdatedAtHour")
        public var updatedAtHour: String
        @Named("Action")
        public var action: VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Result.Action?
        @Named("ActorId")
        public var actorId: String?
        @Named("DeletedAt")
        public var deletedAt: String?
        @Named("ExpiresAt")
        public var expiresAt: Double?
        @Named("IsProjectRule")
        public var isProjectRule: Bool?
        @Named("Note")
        public var note: String?
        @Named("ProjectId")
        public var projectId: String?

        public init(
            createdAt: String,
            domain: String,
            id: String,
            ip: String,
            ownerId: String,
            updatedAt: String,
            updatedAtHour: String,
            action: VercelContracts4.V1.Security.Firewall.Bypass.Reply.List.Result.Action? = nil,
            actorId: String? = nil,
            deletedAt: String? = nil,
            expiresAt: Double? = nil,
            isProjectRule: Bool? = nil,
            note: String? = nil,
            projectId: String? = nil
        ) {
            self.createdAt = createdAt
            self.domain = domain
            self.id = id
            self.ip = ip
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.updatedAtHour = updatedAtHour
            self.action = action
            self.actorId = actorId
            self.deletedAt = deletedAt
            self.expiresAt = expiresAt
            self.isProjectRule = isProjectRule
            self.note = note
            self.projectId = projectId
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Pagination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("Domain")
        public var domain: String
        @Named("Id")
        public var id: String
        @Named("IsProjectRule")
        public var isProjectRule: Bool
        @Named("Note")
        public var note: String
        @Named("OwnerId")
        public var ownerId: String
        @Named("ProjectId")
        public var projectId: String
        @Named("Ip")
        public var ip: String?

        public init(domain: String, id: String, isProjectRule: Bool, note: String, ownerId: String, projectId: String, ip: String? = nil) {
            self.domain = domain
            self.id = id
            self.isProjectRule = isProjectRule
            self.note = note
            self.ownerId = ownerId
            self.projectId = projectId
            self.ip = ip
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.Result.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.Result {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case bypass
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("CreatedAt")
        public var createdAt: String
        @Named("Domain")
        public var domain: String
        @Named("Id")
        public var id: String
        @Named("Ip")
        public var ip: String
        @Named("OwnerId")
        public var ownerId: String
        @Named("UpdatedAt")
        public var updatedAt: String
        @Named("UpdatedAtHour")
        public var updatedAtHour: String
        @Named("Action")
        public var action: VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.Result.Action?
        @Named("ActorId")
        public var actorId: String?
        @Named("DeletedAt")
        public var deletedAt: String?
        @Named("ExpiresAt")
        public var expiresAt: Double?
        @Named("IsProjectRule")
        public var isProjectRule: Bool?
        @Named("Note")
        public var note: String?
        @Named("ProjectId")
        public var projectId: String?

        public init(
            createdAt: String,
            domain: String,
            id: String,
            ip: String,
            ownerId: String,
            updatedAt: String,
            updatedAtHour: String,
            action: VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.Result.Action? = nil,
            actorId: String? = nil,
            deletedAt: String? = nil,
            expiresAt: Double? = nil,
            isProjectRule: Bool? = nil,
            note: String? = nil,
            projectId: String? = nil
        ) {
            self.createdAt = createdAt
            self.domain = domain
            self.id = id
            self.ip = ip
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.updatedAtHour = updatedAtHour
            self.action = action
            self.actorId = actorId
            self.deletedAt = deletedAt
            self.expiresAt = expiresAt
            self.isProjectRule = isProjectRule
            self.note = note
            self.projectId = projectId
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["ok", "result"]) { return .pagination(try VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Pagination.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["ok"]) { return .object(try VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pagination(let value): try VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Pagination.coder.json(value)
                case .object(let value): try VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var ok: Bool
        public var result: [VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Pagination.Result]
        public var pagination: JSON?

        public init(ok: Bool, result: [VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Pagination.Result], pagination: JSON? = nil) {
            self.ok = ok
            self.result = result
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var ok: Bool
        public var result: [VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.Result]?

        public init(ok: Bool, result: [VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create.Object.Result]? = nil) {
            self.ok = ok
            self.result = result
        }
    }
}
