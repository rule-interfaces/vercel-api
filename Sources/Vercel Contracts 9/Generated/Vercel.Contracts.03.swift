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

extension VercelContracts9.V2.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(deploymentId: String, _ query: VercelContracts9.V2.Deployments.Aliases.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.Aliases.Reply.List
            func create(
                deploymentId: String,
                _ query: VercelContracts9.V2.Deployments.Aliases.Request.CreateQuery,
                _ request: VercelContracts9.V2.Deployments.Aliases.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.Aliases.Reply.Create
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases: HTTP.Interface {}

extension VercelContracts9.V2.Deployments.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/deployments"
        \.deploymentId
        "aliases"
        HTTP.Query.form(VercelContracts9.V2.Deployments.Aliases.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/deployments"
        \.deploymentId
        "aliases"
        HTTP.Query.form(VercelContracts9.V2.Deployments.Aliases.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Deployments.Aliases.Request.Create.self)
    }
}

extension VercelContracts9.V2.Deployments.Aliases {
    public enum Request {}
}

extension VercelContracts9.V2.Deployments.Aliases.Request {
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

extension VercelContracts9.V2.Deployments.Aliases.Request {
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

extension VercelContracts9.V2.Deployments.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var redirect: String?

        public init(alias: String? = nil, redirect: String? = nil) {
            self.alias = alias
            self.redirect = redirect
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases {
    public enum Reply {}
}

extension VercelContracts9.V2.Deployments.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var aliases: [VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases]

        public init(aliases: [VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases]) {
            self.aliases = aliases
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("oldDeploymentId")
        public var oldDeploymentId: String?

        public init(alias: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uid: String, oldDeploymentId: String? = nil) {
            self.alias = alias
            self.created = created
            self.uid = uid
            self.oldDeploymentId = oldDeploymentId
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.Scope {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareableLink = "shareable-link"
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access {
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

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Scope {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case granted
        case requested
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.Scope {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasProtectionOverride = "alias-protection-override"
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.Scope {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailInvite = "email_invite"
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("user") { return .user(try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("email_invite") {
                    return .emailInvite(try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("shareable-link") {
                    return .shareableLink(try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("alias-protection-override") {
                    return .aliasProtectionOverride(try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shareableLink(let value): try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.coder.json(value)
                case .user(let value): try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.coder.json(value)
                case .aliasProtectionOverride(let value): try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.coder.json(value)
                case .emailInvite(let value): try VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareableLink: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.Scope
        public var expires: Double?

        public init(createdAt: Double, createdBy: String, expires: Double? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.expires = expires
            self.scope = .shareableLink
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink.Scope, expires: Double?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.expires = expires
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var access: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Scope

        public init(access: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access, createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .user
        }

        private init(
            access: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Access,
            createdAt: Double,
            lastUpdatedAt: Double,
            lastUpdatedBy: String,
            scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User.Scope
        ) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasProtectionOverride: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.Scope

        public init(createdAt: Double, createdBy: String) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .aliasProtectionOverride
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride.Scope) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInvite: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.Scope

        public init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .emailInvite
        }

        private init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String, scope: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite.Scope) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case shareableLink(VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.ShareableLink)
        indirect case user(VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.User)
        indirect case aliasProtectionOverride(VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.AliasProtectionOverride)
        indirect case emailInvite(VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass.EmailInvite)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.Aliases.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass]?
        public var redirect: String?

        public init(
            alias: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uid: String,
            protectionBypass: [String: VercelContracts9.V2.Deployments.Aliases.Reply.List.Aliases.ProtectionBypass]? = nil,
            redirect: String? = nil
        ) {
            self.alias = alias
            self.created = created
            self.uid = uid
            self.protectionBypass = protectionBypass
            self.redirect = redirect
        }
    }
}
