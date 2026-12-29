public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts6.V4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts6.V4.Aliases.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V4.Aliases.Reply.List
            func get(idOrAlias: String, _ query: VercelContracts6.V4.Aliases.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V4.Aliases.Reply.Get
        }
    }
}

extension VercelContracts6.V4.Aliases: HTTP.Interface {}

extension VercelContracts6.V4.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/aliases"
        HTTP.Query.form(VercelContracts6.V4.Aliases.Request.ListQuery.self)
    }
}

extension VercelContracts6.V4.Aliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/aliases"
        \.idOrAlias
        HTTP.Query.form(VercelContracts6.V4.Aliases.Request.GetQuery.self)
    }
}

extension VercelContracts6.V4.Aliases {
    public enum Request {}
}

extension VercelContracts6.V4.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domain: VercelContracts6.V4.Aliases.Request.ListQuery.Domain?
        public var from: Double?
        public var limit: Double?
        @Named("projectId")
        public var projectId: String?
        public var since: Double?
        public var until: Double?
        @Named("rollbackDeploymentId")
        public var rollbackDeploymentId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            domain: VercelContracts6.V4.Aliases.Request.ListQuery.Domain? = nil,
            from: Double? = nil,
            limit: Double? = nil,
            projectId: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            rollbackDeploymentId: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.domain = domain
            self.from = from
            self.limit = limit
            self.projectId = projectId
            self.since = since
            self.until = until
            self.rollbackDeploymentId = rollbackDeploymentId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V4.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: Double?
        @Named("projectId")
        public var projectId: String?
        public var since: Double?
        public var until: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(from: Double? = nil, projectId: String? = nil, since: Double? = nil, until: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.from = from
            self.projectId = projectId
            self.since = since
            self.until = until
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V4.Aliases {
    public enum Reply {}
}

extension VercelContracts6.V4.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var aliases: [VercelContracts6.V4.Aliases.Reply.List.Aliases]
        public var pagination: Vercel.Pagination

        public init(aliases: [VercelContracts6.V4.Aliases.Reply.List.Aliases], pagination: Vercel.Pagination) {
            self.aliases = aliases
            self.pagination = pagination
        }
    }
}

extension VercelContracts6.V4.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: Vercel.Creator6?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var deployment: Vercel.Deployment3?
        @Named("deploymentId")
        public var deploymentId: String?
        public var microfrontends: Vercel.Microfrontends3?
        @Named("projectId")
        public var projectId: String?
        @Named("protectionBypass")
        public var protectionBypass: [String: Vercel.ProtectionBypass2]?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            alias: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uid: String,
            createdAt: Double? = nil,
            creator: Vercel.Creator6? = nil,
            deletedAt: Double? = nil,
            deployment: Vercel.Deployment3? = nil,
            deploymentId: String? = nil,
            microfrontends: Vercel.Microfrontends3? = nil,
            projectId: String? = nil,
            protectionBypass: [String: Vercel.ProtectionBypass2]? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.alias = alias
            self.created = created
            self.uid = uid
            self.createdAt = createdAt
            self.creator = creator
            self.deletedAt = deletedAt
            self.deployment = deployment
            self.deploymentId = deploymentId
            self.microfrontends = microfrontends
            self.projectId = projectId
            self.protectionBypass = protectionBypass
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts6.V4.Aliases.Request.ListQuery.Domain {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Vercel.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension VercelContracts6.V4.Aliases.Request.ListQuery {
    public indirect enum Domain: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension VercelContracts6.V4.Aliases.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: Vercel.Creator6?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var deployment: Vercel.Deployment3?
        @Named("deploymentId")
        public var deploymentId: String?
        public var microfrontends: Vercel.Microfrontends3?
        @Named("projectId")
        public var projectId: String?
        @Named("protectionBypass")
        public var protectionBypass: [String: Vercel.ProtectionBypass2]?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            alias: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uid: String,
            createdAt: Double? = nil,
            creator: Vercel.Creator6? = nil,
            deletedAt: Double? = nil,
            deployment: Vercel.Deployment3? = nil,
            deploymentId: String? = nil,
            microfrontends: Vercel.Microfrontends3? = nil,
            projectId: String? = nil,
            protectionBypass: [String: Vercel.ProtectionBypass2]? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.alias = alias
            self.created = created
            self.uid = uid
            self.createdAt = createdAt
            self.creator = creator
            self.deletedAt = deletedAt
            self.deployment = deployment
            self.deploymentId = deploymentId
            self.microfrontends = microfrontends
            self.projectId = projectId
            self.protectionBypass = protectionBypass
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
        }
    }
}
