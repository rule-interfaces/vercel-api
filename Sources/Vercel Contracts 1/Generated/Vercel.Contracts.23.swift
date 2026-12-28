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
    public struct Counts: Counts.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/labels/counts"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("entityKind")
        public var entityKind: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(entityKind: String? = nil, limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.entityKind = entityKind
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List.Data]
        public var pagination: VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List.Pagination

        public init(data: [VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List.Data], pagination: VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("attributeKey")
        public var attributeKey: String
        @Named("entityKind")
        public var entityKind: String
        public var count: Double

        public init(attributeKey: String, entityKind: String, count: Double) {
            self.attributeKey = attributeKey
            self.entityKind = entityKind
            self.count = count
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
