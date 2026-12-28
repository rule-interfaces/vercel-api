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
public import Vercel_Types_2

extension VercelContracts12.V4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts12.V4.Aliases.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts12.V4.Aliases.Reply.List
            func get(idOrAlias: String, _ query: VercelContracts12.V4.Aliases.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts12.V4.Aliases.Reply.Get
        }
    }
}

extension VercelContracts12.V4.Aliases: HTTP.Interface {}

extension VercelContracts12.V4.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/aliases"
        HTTP.Query.form(VercelContracts12.V4.Aliases.Request.ListQuery.self)
    }
}

extension VercelContracts12.V4.Aliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/aliases"
        \.idOrAlias
        HTTP.Query.form(VercelContracts12.V4.Aliases.Request.GetQuery.self)
    }
}

extension VercelContracts12.V4.Aliases {
    public enum Request {}
}

extension VercelContracts12.V4.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domain: VercelContracts12.V4.Aliases.Request.ListQuery.Domain?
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
            domain: VercelContracts12.V4.Aliases.Request.ListQuery.Domain? = nil,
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

extension VercelContracts12.V4.Aliases.Request {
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

extension VercelContracts12.V4.Aliases {
    public enum Reply {}
}

extension VercelContracts12.V4.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var aliases: [VercelContracts12.V4.Aliases.Reply.List.Aliases]
        public var pagination: Vercel.Pagination

        public init(aliases: [VercelContracts12.V4.Aliases.Reply.List.Aliases], pagination: Vercel.Pagination) {
            self.aliases = aliases
            self.pagination = pagination
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: VercelContracts12.V4.Aliases.Reply.Get.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var deployment: VercelContracts12.V4.Aliases.Reply.Get.Deployment?
        @Named("deploymentId")
        public var deploymentId: String?
        public var microfrontends: VercelContracts12.V4.Aliases.Reply.Get.Microfrontends?
        @Named("projectId")
        public var projectId: String?
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass]?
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
            creator: VercelContracts12.V4.Aliases.Reply.Get.Creator? = nil,
            deletedAt: Double? = nil,
            deployment: VercelContracts12.V4.Aliases.Reply.Get.Deployment? = nil,
            deploymentId: String? = nil,
            microfrontends: VercelContracts12.V4.Aliases.Reply.Get.Microfrontends? = nil,
            projectId: String? = nil,
            protectionBypass: [String: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass]? = nil,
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

extension VercelContracts12.V4.Aliases.Request.ListQuery.Domain {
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

extension VercelContracts12.V4.Aliases.Request.ListQuery {
    public indirect enum Domain: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList2(try JSON.Array(VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList2.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList3(try JSON.Array(VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList3.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList2.coder).json(value)
                case .objectList3(let value): try JSON.Array(VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList3.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("fallbackHost")
        public var fallbackHost: String
        @Named("projectId")
        public var projectId: String

        public init(fallbackHost: String, projectId: String) {
            self.fallbackHost = fallbackHost
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
        @Named("branchAlias")
        public var branchAlias: String
        @Named("fallbackHost")
        public var fallbackHost: String
        @Named("projectId")
        public var projectId: String

        public init(branchAlias: String, fallbackHost: String, projectId: String) {
            self.branchAlias = branchAlias
            self.fallbackHost = fallbackHost
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList3: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("branchAlias")
        public var branchAlias: String?
        @Named("branchDeploymentId")
        public var branchDeploymentId: String?
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("fallbackDeploymentId")
        public var fallbackDeploymentId: String?
        @Named("fallbackHost")
        public var fallbackHost: String?

        public init(projectId: String, branchAlias: String? = nil, branchDeploymentId: String? = nil, deploymentId: String? = nil, fallbackDeploymentId: String? = nil, fallbackHost: String? = nil) {
            self.projectId = projectId
            self.branchAlias = branchAlias
            self.branchDeploymentId = branchDeploymentId
            self.deploymentId = deploymentId
            self.fallbackDeploymentId = fallbackDeploymentId
            self.fallbackHost = fallbackHost
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends {
    public enum Applications: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList])
        indirect case objectList2([VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList2])
        indirect case objectList3([VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications.ObjectList3])
        case other(JSON)
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultApp: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareableLink = "shareable-link"
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "granted": .granted
            case "requested": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .granted: "granted"
        case .requested: "requested"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case granted
        case requested
        case other(String)
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasProtectionOverride = "alias-protection-override"
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailInvite = "email_invite"
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("user") { return .user(try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("email_invite") {
                    return .emailInvite(try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("shareable-link") {
                    return .shareableLink(try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("alias-protection-override") {
                    return .aliasProtectionOverride(try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shareableLink(let value): try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.coder.json(value)
                case .user(let value): try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.coder.json(value)
                case .aliasProtectionOverride(let value): try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.coder.json(value)
                case .emailInvite(let value): try VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareableLink: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.Scope
        public var expires: Double?

        public init(createdAt: Double, createdBy: String, expires: Double? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.expires = expires
            self.scope = .shareableLink
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.Scope, expires: Double?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.expires = expires
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var access: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Scope

        public init(access: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access, createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .user
        }

        private init(
            access: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access,
            createdAt: Double,
            lastUpdatedAt: Double,
            lastUpdatedBy: String,
            scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User.Scope
        ) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasProtectionOverride: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.Scope

        public init(createdAt: Double, createdBy: String) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .aliasProtectionOverride
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.Scope) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInvite: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.Scope

        public init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .emailInvite
        }

        private init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String, scope: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.Scope) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var email: String?
        public var username: String?

        public init(uid: String, email: String? = nil, username: String? = nil) {
            self.uid = uid
            self.email = email
            self.username = username
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meta: String?
        public var url: String?

        public init(id: String, meta: String? = nil, url: String? = nil) {
            self.id = id
            self.meta = meta
            self.url = url
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Microfrontends: Hashable, Sendable, JSON.Coded {
        public var applications: VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications
        @Named("defaultApp")
        public var defaultApp: VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.DefaultApp
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?

        public init(
            applications: VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.Applications,
            defaultApp: VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends.DefaultApp,
            inheritStandardProtectionAsAll: Bool? = nil
        ) {
            self.applications = applications
            self.defaultApp = defaultApp
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.List.Aliases {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case shareableLink(VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink)
        indirect case user(VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.User)
        indirect case aliasProtectionOverride(VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride)
        indirect case emailInvite(VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite)
        case other(JSON)
    }
}

extension VercelContracts12.V4.Aliases.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: VercelContracts12.V4.Aliases.Reply.List.Aliases.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var deployment: VercelContracts12.V4.Aliases.Reply.List.Aliases.Deployment?
        @Named("deploymentId")
        public var deploymentId: String?
        public var microfrontends: VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends?
        @Named("projectId")
        public var projectId: String?
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass]?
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
            creator: VercelContracts12.V4.Aliases.Reply.List.Aliases.Creator? = nil,
            deletedAt: Double? = nil,
            deployment: VercelContracts12.V4.Aliases.Reply.List.Aliases.Deployment? = nil,
            deploymentId: String? = nil,
            microfrontends: VercelContracts12.V4.Aliases.Reply.List.Aliases.Microfrontends? = nil,
            projectId: String? = nil,
            protectionBypass: [String: VercelContracts12.V4.Aliases.Reply.List.Aliases.ProtectionBypass]? = nil,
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

extension VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList2(try JSON.Array(VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList2.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList3(try JSON.Array(VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList3.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList2.coder).json(value)
                case .objectList3(let value): try JSON.Array(VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList3.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("fallbackHost")
        public var fallbackHost: String
        @Named("projectId")
        public var projectId: String

        public init(fallbackHost: String, projectId: String) {
            self.fallbackHost = fallbackHost
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
        @Named("branchAlias")
        public var branchAlias: String
        @Named("fallbackHost")
        public var fallbackHost: String
        @Named("projectId")
        public var projectId: String

        public init(branchAlias: String, fallbackHost: String, projectId: String) {
            self.branchAlias = branchAlias
            self.fallbackHost = fallbackHost
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList3: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("branchAlias")
        public var branchAlias: String?
        @Named("branchDeploymentId")
        public var branchDeploymentId: String?
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("fallbackDeploymentId")
        public var fallbackDeploymentId: String?
        @Named("fallbackHost")
        public var fallbackHost: String?

        public init(projectId: String, branchAlias: String? = nil, branchDeploymentId: String? = nil, deploymentId: String? = nil, fallbackDeploymentId: String? = nil, fallbackHost: String? = nil) {
            self.projectId = projectId
            self.branchAlias = branchAlias
            self.branchDeploymentId = branchDeploymentId
            self.deploymentId = deploymentId
            self.fallbackDeploymentId = fallbackDeploymentId
            self.fallbackHost = fallbackHost
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.Microfrontends {
    public enum Applications: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList])
        indirect case objectList2([VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList2])
        indirect case objectList3([VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications.ObjectList3])
        case other(JSON)
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultApp: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareableLink = "shareable-link"
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "granted": .granted
            case "requested": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .granted: "granted"
        case .requested: "requested"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case granted
        case requested
        case other(String)
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasProtectionOverride = "alias-protection-override"
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailInvite = "email_invite"
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("user") { return .user(try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("email_invite") { return .emailInvite(try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("shareable-link") {
                    return .shareableLink(try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("alias-protection-override") {
                    return .aliasProtectionOverride(try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shareableLink(let value): try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink.coder.json(value)
                case .user(let value): try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.coder.json(value)
                case .aliasProtectionOverride(let value): try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride.coder.json(value)
                case .emailInvite(let value): try VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareableLink: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink.Scope
        public var expires: Double?

        public init(createdAt: Double, createdBy: String, expires: Double? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.expires = expires
            self.scope = .shareableLink
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink.Scope, expires: Double?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.expires = expires
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var access: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Access
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Scope

        public init(access: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Access, createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .user
        }

        private init(
            access: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Access,
            createdAt: Double,
            lastUpdatedAt: Double,
            lastUpdatedBy: String,
            scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User.Scope
        ) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasProtectionOverride: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride.Scope

        public init(createdAt: Double, createdBy: String) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .aliasProtectionOverride
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride.Scope) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInvite: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite.Scope

        public init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .emailInvite
        }

        private init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String, scope: VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite.Scope) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var email: String?
        public var username: String?

        public init(uid: String, email: String? = nil, username: String? = nil) {
            self.uid = uid
            self.email = email
            self.username = username
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meta: String?
        public var url: String?

        public init(id: String, meta: String? = nil, url: String? = nil) {
            self.id = id
            self.meta = meta
            self.url = url
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Microfrontends: Hashable, Sendable, JSON.Coded {
        public var applications: VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications
        @Named("defaultApp")
        public var defaultApp: VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.DefaultApp
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?

        public init(
            applications: VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.Applications,
            defaultApp: VercelContracts12.V4.Aliases.Reply.Get.Microfrontends.DefaultApp,
            inheritStandardProtectionAsAll: Bool? = nil
        ) {
            self.applications = applications
            self.defaultApp = defaultApp
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
        }
    }
}

extension VercelContracts12.V4.Aliases.Reply.Get {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case shareableLink(VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.ShareableLink)
        indirect case user(VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.User)
        indirect case aliasProtectionOverride(VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.AliasProtectionOverride)
        indirect case emailInvite(VercelContracts12.V4.Aliases.Reply.Get.ProtectionBypass.EmailInvite)
        case other(JSON)
    }
}
