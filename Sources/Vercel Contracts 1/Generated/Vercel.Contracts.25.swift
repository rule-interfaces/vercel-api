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

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            var counts: VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts { get }
            var lookup: VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup { get }
            func list(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Labels.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/labels"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Labels.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("entityKind")
        public var entityKind: String
        @Named("attributeKey")
        public var attributeKey: String
        public var limit: Int64?
        public var cursor: String?
        public var search: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(entityKind: String, attributeKey: String, limit: Int64? = nil, cursor: String? = nil, search: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.entityKind = entityKind
            self.attributeKey = attributeKey
            self.limit = limit
            self.cursor = cursor
            self.search = search
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List.Data]
        public var pagination: VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List.Pagination

        public init(data: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List.Data], pagination: VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
