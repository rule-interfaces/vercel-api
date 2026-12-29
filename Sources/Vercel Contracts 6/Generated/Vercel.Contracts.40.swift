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
public import Vercel_Types_3

extension VercelContracts6.V10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var env: VercelContracts6.V10.Projects.Env { get }
            var promote: VercelContracts6.V10.Projects.Promote { get }
            func list(_ query: VercelContracts6.V10.Projects.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V10.Projects.Reply.List?
            func add(idOrName: String, _ query: VercelContracts6.V10.Projects.Request.AddQuery, _ request: VercelContracts6.V10.Projects.Request.Add) async throws(Vercel.Failure) -> Vercel.Domains
        }
    }
}

extension VercelContracts6.V10.Projects: HTTP.Interface {}

extension VercelContracts6.V10.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v10/projects"
        HTTP.Query.form(VercelContracts6.V10.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts6.V10.Projects.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v10/projects"
        \.idOrName
        "domains"
        HTTP.Query.form(VercelContracts6.V10.Projects.Request.AddQuery.self)
        HTTP.Body.json(VercelContracts6.V10.Projects.Request.Add.self)
    }
}

extension VercelContracts6.V10.Projects {
    public enum Request {}
}

extension VercelContracts6.V10.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var since: Double?
        public var until: Double?
        @Named("gitForkProtection")
        public var gitForkProtection: VercelContracts6.V10.Projects.Request.ListQuery.GitForkProtection?
        public var limit: String?
        public var search: String?
        public var ids: String?
        public var repo: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoUrl")
        public var repoUrl: String?
        @Named("excludeRepos")
        public var excludeRepos: String?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        public var deprecated: Bool?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: VercelContracts6.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled?
        @Named("staticIpsEnabled")
        public var staticIpsEnabled: VercelContracts6.V10.Projects.Request.ListQuery.StaticIpsEnabled?
        @Named("buildMachineTypes")
        public var buildMachineTypes: String?
        @Named("buildQueueConfiguration")
        public var buildQueueConfiguration: VercelContracts6.V10.Projects.Request.ListQuery.BuildQueueConfiguration?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            from: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            gitForkProtection: VercelContracts6.V10.Projects.Request.ListQuery.GitForkProtection? = nil,
            limit: String? = nil,
            search: String? = nil,
            ids: String? = nil,
            repo: String? = nil,
            repoId: String? = nil,
            repoUrl: String? = nil,
            excludeRepos: String? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            deprecated: Bool? = nil,
            elasticConcurrencyEnabled: VercelContracts6.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled? = nil,
            staticIpsEnabled: VercelContracts6.V10.Projects.Request.ListQuery.StaticIpsEnabled? = nil,
            buildMachineTypes: String? = nil,
            buildQueueConfiguration: VercelContracts6.V10.Projects.Request.ListQuery.BuildQueueConfiguration? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.from = from
            self.since = since
            self.until = until
            self.gitForkProtection = gitForkProtection
            self.limit = limit
            self.search = search
            self.ids = ids
            self.repo = repo
            self.repoId = repoId
            self.repoUrl = repoUrl
            self.excludeRepos = excludeRepos
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.deprecated = deprecated
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.staticIpsEnabled = staticIpsEnabled
            self.buildMachineTypes = buildMachineTypes
            self.buildQueueConfiguration = buildQueueConfiguration
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V10.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V10.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("gitBranch")
        public var gitBranch: String?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Int64?

        public init(name: String, gitBranch: String? = nil, customEnvironmentId: String? = nil, redirect: String? = nil, redirectStatusCode: Int64? = nil) {
            self.name = name
            self.gitBranch = gitBranch
            self.customEnvironmentId = customEnvironmentId
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension VercelContracts6.V10.Projects {
    public enum Reply {}
}

extension VercelContracts6.V10.Projects.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.GetProjectsReply])
        indirect case object(VercelContracts6.V10.Projects.Reply.List.Object)
        indirect case object2(VercelContracts6.V10.Projects.Reply.List.Object2)
        case other(JSON)
    }
}

extension VercelContracts6.V10.Projects.Request.ListQuery.GitForkProtection {
    public var description: String { rawValue }
}

extension VercelContracts6.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled {
    public var description: String { rawValue }
}

extension VercelContracts6.V10.Projects.Request.ListQuery.StaticIpsEnabled {
    public var description: String { rawValue }
}

extension VercelContracts6.V10.Projects.Request.ListQuery.BuildQueueConfiguration {
    public var description: String { rawValue }
}

extension VercelContracts6.V10.Projects.Request.ListQuery {
    public enum GitForkProtection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1 = "1"
        case _0 = "0"
    }
}

extension VercelContracts6.V10.Projects.Request.ListQuery {
    public enum ElasticConcurrencyEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1 = "1"
        case _0 = "0"
    }
}

extension VercelContracts6.V10.Projects.Request.ListQuery {
    public enum StaticIpsEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension VercelContracts6.V10.Projects.Request.ListQuery {
    public enum BuildQueueConfiguration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case skipNamespaceQueue = "SKIP_NAMESPACE_QUEUE"
        case waitForNamespaceQueue = "WAIT_FOR_NAMESPACE_QUEUE"
    }
}

extension VercelContracts6.V10.Projects.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "projects"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts6.V10.Projects.Reply.List.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["pagination", "projects"]) { return .object2(try VercelContracts6.V10.Projects.Reply.List.Object2.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Vercel.GetProjectsReply.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.GetProjectsReply.coder).json(value)
                case .object(let value): try VercelContracts6.V10.Projects.Reply.List.Object.coder.json(value)
                case .object2(let value): try VercelContracts6.V10.Projects.Reply.List.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V10.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination7
        public var projects: [Vercel.GetProjectsReply]

        public init(pagination: Vercel.Pagination7, projects: [Vercel.GetProjectsReply]) {
            self.pagination = pagination
            self.projects = projects
        }
    }
}

extension VercelContracts6.V10.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination7
        public var projects: [Vercel.Projects2]

        public init(pagination: Vercel.Pagination7, projects: [Vercel.Projects2]) {
            self.pagination = pagination
            self.projects = projects
        }
    }
}
