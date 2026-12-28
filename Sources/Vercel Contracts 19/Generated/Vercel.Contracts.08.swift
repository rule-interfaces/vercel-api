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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PatternSuggestions: PatternSuggestions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/page-integrity/resources/connect-src/pattern-suggestions"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Request.ListQuery.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var url: String?
        public var limit: Int64?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, url: String? = nil, limit: Int64? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.url = url
            self.limit = limit
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var suggestions: [VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List.Suggestions]

        public init(suggestions: [VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List.Suggestions]) {
            self.suggestions = suggestions
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alternatives: Hashable, Sendable, JSON.Coded {
        public var apex: String
        public var count: Double
        public var host: String
        public var lossy: Bool
        @Named("pathSegmentsWildcarded")
        public var pathSegmentsWildcarded: Double
        public var pattern: String
        @Named("pinnedPath")
        public var pinnedPath: String
        @Named("subLabelsWildcarded")
        public var subLabelsWildcarded: Double

        public init(apex: String, count: Double, host: String, lossy: Bool, pathSegmentsWildcarded: Double, pattern: String, pinnedPath: String, subLabelsWildcarded: Double) {
            self.apex = apex
            self.count = count
            self.host = host
            self.lossy = lossy
            self.pathSegmentsWildcarded = pathSegmentsWildcarded
            self.pattern = pattern
            self.pinnedPath = pinnedPath
            self.subLabelsWildcarded = subLabelsWildcarded
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suggestions: Hashable, Sendable, JSON.Coded {
        public var apex: String
        public var count: Double
        public var host: String
        public var lossy: Bool
        @Named("pathSegmentsWildcarded")
        public var pathSegmentsWildcarded: Double
        public var pattern: String
        @Named("pinnedPath")
        public var pinnedPath: String
        @Named("sampleUrl")
        public var sampleUrl: String
        @Named("subLabelsWildcarded")
        public var subLabelsWildcarded: Double
        public var alternatives: [VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List.Suggestions.Alternatives]?

        public init(
            apex: String,
            count: Double,
            host: String,
            lossy: Bool,
            pathSegmentsWildcarded: Double,
            pattern: String,
            pinnedPath: String,
            sampleUrl: String,
            subLabelsWildcarded: Double,
            alternatives: [VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List.Suggestions.Alternatives]? = nil
        ) {
            self.apex = apex
            self.count = count
            self.host = host
            self.lossy = lossy
            self.pathSegmentsWildcarded = pathSegmentsWildcarded
            self.pattern = pattern
            self.pinnedPath = pinnedPath
            self.sampleUrl = sampleUrl
            self.subLabelsWildcarded = subLabelsWildcarded
            self.alternatives = alternatives
        }
    }
}
