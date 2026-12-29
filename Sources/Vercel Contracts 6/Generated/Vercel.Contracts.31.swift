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

extension VercelContracts6.V9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts6.V9.Projects.Domains.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Domains.Reply.List
            func get(idOrName: String, domain: String, _ query: VercelContracts6.V9.Projects.Domains.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Domains
            func update(
                idOrName: String,
                domain: String,
                _ query: VercelContracts6.V9.Projects.Domains.Request.UpdateQuery,
                _ request: VercelContracts6.V9.Projects.Domains.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Domains
            func delete(
                idOrName: String,
                domain: String,
                _ query: VercelContracts6.V9.Projects.Domains.Request.DeleteQuery,
                _ request: VercelContracts6.V9.Projects.Domains.Request.Delete
            ) async throws(Vercel.Failure) -> JSON
            func verify(
                idOrName: String,
                domain: String,
                _ query: VercelContracts6.V9.Projects.Domains.Request.VerifyQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Domains.Reply.Verify
        }
    }
}

extension VercelContracts6.V9.Projects.Domains: HTTP.Interface {}

extension VercelContracts6.V9.Projects.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        "domains"
        HTTP.Query.form(VercelContracts6.V9.Projects.Domains.Request.ListQuery.self)
    }
}

extension VercelContracts6.V9.Projects.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        "domains"
        \.domain
        HTTP.Query.form(VercelContracts6.V9.Projects.Domains.Request.GetQuery.self)
    }
}

extension VercelContracts6.V9.Projects.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v9/projects"
        \.idOrName
        "domains"
        \.domain
        HTTP.Query.form(VercelContracts6.V9.Projects.Domains.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.Domains.Request.Update.self)
    }
}

extension VercelContracts6.V9.Projects.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v9/projects"
        \.idOrName
        "domains"
        \.domain
        HTTP.Query.form(VercelContracts6.V9.Projects.Domains.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.Domains.Request.Delete.self)
    }
}

extension VercelContracts6.V9.Projects.Domains.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v9/projects"
        \.idOrName
        "domains"
        \.domain
        "verify"
        HTTP.Query.form(VercelContracts6.V9.Projects.Domains.Request.VerifyQuery.self)
    }
}

extension VercelContracts6.V9.Projects.Domains {
    public enum Request {}
}

extension VercelContracts6.V9.Projects.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var production: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Production?
        public var target: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Target?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirects: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Redirects?
        public var redirect: String?
        public var verified: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Verified?
        public var limit: Double?
        public var since: Double?
        public var until: Double?
        public var order: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Order?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            production: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Production? = nil,
            target: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Target? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirects: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Redirects? = nil,
            redirect: String? = nil,
            verified: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Verified? = nil,
            limit: Double? = nil,
            since: Double? = nil,
            until: Double? = nil,
            order: VercelContracts6.V9.Projects.Domains.Request.ListQuery.Order? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.production = production
            self.target = target
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirects = redirects
            self.redirect = redirect
            self.verified = verified
            self.limit = limit
            self.since = since
            self.until = until
            self.order = order
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.Domains.Request {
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

extension VercelContracts6.V9.Projects.Domains.Request {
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

extension VercelContracts6.V9.Projects.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Int64?

        public init(gitBranch: String? = nil, redirect: String? = nil, redirectStatusCode: Int64? = nil) {
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension VercelContracts6.V9.Projects.Domains.Request {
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

extension VercelContracts6.V9.Projects.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("removeRedirects")
        public var removeRedirects: Bool?

        public init(removeRedirects: Bool? = nil) {
            self.removeRedirects = removeRedirects
        }
    }
}

extension VercelContracts6.V9.Projects.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VerifyQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.Domains {
    public enum Reply {}
}

extension VercelContracts6.V9.Projects.Domains.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V9.Projects.Domains.Reply.List.Object)
        indirect case object2(VercelContracts6.V9.Projects.Domains.Reply.List.Object2)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        @Named("apexName")
        public var apexName: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var verified: Bool
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            apexName: String,
            name: String,
            projectId: String,
            verified: Bool,
            createdAt: Double? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.apexName = apexName
            self.name = name
            self.projectId = projectId
            self.verified = verified
            self.createdAt = createdAt
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery.Production {
    public var description: String { rawValue }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery.Target {
    public var description: String { rawValue }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery.Redirects {
    public var description: String { rawValue }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery.Verified {
    public var description: String { rawValue }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery {
    public enum Production: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery {
    public enum Target: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production
        case preview
    }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery {
    public enum Redirects: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery {
    public enum Verified: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts6.V9.Projects.Domains.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension VercelContracts6.V9.Projects.Domains.Reply.List.Object {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: Double?
        public var prev: Double?

        public init(count: Double, next: Double? = nil, prev: Double? = nil) {
            self.count = count
            self.next = next
            self.prev = prev
        }
    }
}

extension VercelContracts6.V9.Projects.Domains.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["domains", "pagination"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts6.V9.Projects.Domains.Reply.List.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["domains", "pagination"]) { return .object2(try VercelContracts6.V9.Projects.Domains.Reply.List.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V9.Projects.Domains.Reply.List.Object.coder.json(value)
                case .object2(let value): try VercelContracts6.V9.Projects.Domains.Reply.List.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Domains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var domains: [Vercel.Domains]
        public var pagination: VercelContracts6.V9.Projects.Domains.Reply.List.Object.Pagination

        public init(domains: [Vercel.Domains], pagination: VercelContracts6.V9.Projects.Domains.Reply.List.Object.Pagination) {
            self.domains = domains
            self.pagination = pagination
        }
    }
}

extension VercelContracts6.V9.Projects.Domains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var domains: [Vercel.Domains]
        public var pagination: Vercel.Pagination

        public init(domains: [Vercel.Domains], pagination: Vercel.Pagination) {
            self.domains = domains
            self.pagination = pagination
        }
    }
}
