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

extension VercelContracts5.V2.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(deploymentId: String, _ query: VercelContracts5.V2.Deployments.Aliases.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Deployments.Aliases.Reply.List
            func create(
                deploymentId: String,
                _ query: VercelContracts5.V2.Deployments.Aliases.Request.CreateQuery,
                _ request: VercelContracts5.V2.Deployments.Aliases.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V2.Deployments.Aliases.Reply.Create
        }
    }
}

extension VercelContracts5.V2.Deployments.Aliases: HTTP.Interface {}

extension VercelContracts5.V2.Deployments.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/deployments"
        \.deploymentId
        "aliases"
        HTTP.Query.form(VercelContracts5.V2.Deployments.Aliases.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Deployments.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/deployments"
        \.deploymentId
        "aliases"
        HTTP.Query.form(VercelContracts5.V2.Deployments.Aliases.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Deployments.Aliases.Request.Create.self)
    }
}

extension VercelContracts5.V2.Deployments.Aliases {
    public enum Request {}
}

extension VercelContracts5.V2.Deployments.Aliases.Request {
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

extension VercelContracts5.V2.Deployments.Aliases.Request {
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

extension VercelContracts5.V2.Deployments.Aliases.Request {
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

extension VercelContracts5.V2.Deployments.Aliases {
    public enum Reply {}
}

extension VercelContracts5.V2.Deployments.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var aliases: [VercelContracts5.V2.Deployments.Aliases.Reply.List.Aliases]

        public init(aliases: [VercelContracts5.V2.Deployments.Aliases.Reply.List.Aliases]) {
            self.aliases = aliases
        }
    }
}

extension VercelContracts5.V2.Deployments.Aliases.Reply {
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

extension VercelContracts5.V2.Deployments.Aliases.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        @Named("protectionBypass")
        public var protectionBypass: [String: Vercel.ProtectionBypass2]?
        public var redirect: String?

        public init(alias: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uid: String, protectionBypass: [String: Vercel.ProtectionBypass2]? = nil, redirect: String? = nil) {
            self.alias = alias
            self.created = created
            self.uid = uid
            self.protectionBypass = protectionBypass
            self.redirect = redirect
        }
    }
}
