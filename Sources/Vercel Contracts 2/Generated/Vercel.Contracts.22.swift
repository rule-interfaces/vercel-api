import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts2.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(idOrName: String, _ query: VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Data2
            func update(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update
            ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.Data2>
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings: HTTP.Interface {}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/settings"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "feature-flags/settings"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Vercel.Data2.Codec>>, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Vercel.Data2.coder)), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Request {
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

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Request {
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

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var entities: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities]?
        public var environments: [String]?

        public init(entities: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities]? = nil, environments: [String]? = nil) {
            self.entities = entities
            self.environments = environments
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var labels: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes.Labels]?

        public init(key: String, type: String, labels: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes.Labels]? = nil) {
            self.key = key
            self.type = type
            self.labels = labels
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var label: String
        public var attributes: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes]

        public init(kind: String, label: String, attributes: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes]) {
            self.kind = kind
            self.label = label
            self.attributes = attributes
        }
    }
}
