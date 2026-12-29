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
public import Vercel_Types_2

extension VercelContracts2.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            var counts: VercelContracts2.V1.Projects.FeatureFlags.Labels.Counts { get }
            var lookup: VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup { get }
            func list(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Labels.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Labels.Reply.List
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Labels: HTTP.Interface {}

extension VercelContracts2.V1.Projects.FeatureFlags.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/labels"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Labels.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Labels {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Labels.Request {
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

extension VercelContracts2.V1.Projects.FeatureFlags.Labels {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Vercel.Data4]
        public var pagination: Vercel.Pagination5

        public init(data: [Vercel.Data4], pagination: Vercel.Pagination5) {
            self.data = data
            self.pagination = pagination
        }
    }
}
