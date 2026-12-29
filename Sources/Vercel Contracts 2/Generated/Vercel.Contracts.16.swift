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

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtectionBypass: ProtectionBypass.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.ProtectionBypass.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.ProtectionBypass.Reply.Update
        }
    }
}

extension VercelContracts2.V1.Projects.ProtectionBypass: HTTP.Interface {}

extension VercelContracts2.V1.Projects.ProtectionBypass.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "protection-bypass"
        HTTP.Query.form(VercelContracts2.V1.Projects.ProtectionBypass.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.ProtectionBypass {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.ProtectionBypass.Request {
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

extension VercelContracts2.V1.Projects.ProtectionBypass.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var revoke: Vercel.Revoke?
        public var generate: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.Generate?
        public var update: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.UpdateValue?

        public init(
            revoke: Vercel.Revoke? = nil,
            generate: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.Generate? = nil,
            update: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.UpdateValue? = nil
        ) {
            self.revoke = revoke
            self.generate = generate
            self.update = update
        }
    }
}

extension VercelContracts2.V1.Projects.ProtectionBypass {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.ProtectionBypass.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("protectionBypass")
        public var protectionBypass: [String: Vercel.ProtectionBypass]?

        public init(protectionBypass: [String: Vercel.ProtectionBypass]? = nil) {
            self.protectionBypass = protectionBypass
        }
    }
}

extension VercelContracts2.V1.Projects.ProtectionBypass.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var secret: String?
        public var note: String?

        public init(secret: String? = nil, note: String? = nil) {
            self.secret = secret
            self.note = note
        }
    }
}

extension VercelContracts2.V1.Projects.ProtectionBypass.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateValue: Hashable, Sendable, JSON.Coded {
        public var secret: String
        @Named("isEnvVar")
        public var isEnvVar: Bool?
        public var note: String?

        public init(secret: String, isEnvVar: Bool? = nil, note: String? = nil) {
            self.secret = secret
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}
