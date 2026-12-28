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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PatternSuggestions: PatternSuggestions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/page-integrity/resources/script-src/pattern-suggestions"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Request.ListQuery.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Request {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var suggestions: VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions

        public init(suggestions: VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions) {
            self.suggestions = suggestions
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    return .objectList2(try JSON.Array(VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions.ObjectList2.coder).parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions.ObjectList2.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("alreadyApproved")
        public var alreadyApproved: Double
        public var approved: Double
        @Named("awaitingContent")
        public var awaitingContent: Double
        @Named("eligiblePending")
        public var eligiblePending: Double
        @Named("leftForReview")
        public var leftForReview: Double
        public var pattern: String
        public var rejected: Double

        public init(alreadyApproved: Double, approved: Double, awaitingContent: Double, eligiblePending: Double, leftForReview: Double, pattern: String, rejected: Double) {
            self.alreadyApproved = alreadyApproved
            self.approved = approved
            self.awaitingContent = awaitingContent
            self.eligiblePending = eligiblePending
            self.leftForReview = leftForReview
            self.pattern = pattern
            self.rejected = rejected
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var pattern: String
        @Named("sampleUrls")
        public var sampleUrls: [String]

        public init(count: Double, pattern: String, sampleUrls: [String]) {
            self.count = count
            self.pattern = pattern
            self.sampleUrls = sampleUrls
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List {
    public enum Suggestions: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions.ObjectList])
        indirect case objectList2([VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List.Suggestions.ObjectList2])
        case other(JSON)
    }
}
