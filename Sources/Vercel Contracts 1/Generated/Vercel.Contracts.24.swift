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

extension VercelContracts1.V1.Projects.FeatureFlags.Labels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func create(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.CreateQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "feature-flags/labels/lookup"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create.Items]

        public init(items: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create.Items]) {
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create.Data]
        public var missing: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create.Missing]

        public init(data: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create.Data], missing: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create.Missing]) {
            self.data = data
            self.missing = missing
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("entityKind")
        public var entityKind: String
        @Named("attributeKey")
        public var attributeKey: String

        public init(value: String, entityKind: String, attributeKey: String) {
            self.value = value
            self.entityKind = entityKind
            self.attributeKey = attributeKey
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("attributeKey")
        public var attributeKey: String
        @Named("entityKind")
        public var entityKind: String
        public var label: String
        public var value: String

        public init(attributeKey: String, entityKind: String, label: String, value: String) {
            self.attributeKey = attributeKey
            self.entityKind = entityKind
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Missing: Hashable, Sendable, JSON.Coded {
        @Named("attributeKey")
        public var attributeKey: String
        @Named("entityKind")
        public var entityKind: String
        public var value: String

        public init(attributeKey: String, entityKind: String, value: String) {
            self.attributeKey = attributeKey
            self.entityKind = entityKind
            self.value = value
        }
    }
}
