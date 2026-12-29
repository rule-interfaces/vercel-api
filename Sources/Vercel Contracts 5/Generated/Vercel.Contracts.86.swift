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
public import Vercel_Types_4

extension VercelContracts5.V2.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invocations: Invocations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.VercelCi.Invocations.Reply.List
        }
    }
}

extension VercelContracts5.V2.VercelCi.Invocations: HTTP.Interface {}

extension VercelContracts5.V2.VercelCi.Invocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vercel-ci/invocations"
        HTTP.Query.form(
            VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.self
        ).minimum(1, "status") { $0.status?.count }.minimum(1, "conclusion") { $0.conclusion?.count }.minimum(1, "source") {
            $0.source?.count
        }
    }
}

extension VercelContracts5.V2.VercelCi.Invocations {
    public enum Request {}
}

extension VercelContracts5.V2.VercelCi.Invocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var provider: VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Provider?
        public var repository: String?
        @Named("branchName")
        public var branchName: String?
        public var snapshot: String?
        public var status: [VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Status]?
        public var conclusion: [VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Conclusion]?
        public var source: [VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Source]?
        @Named("authorGitHubId")
        public var authorGitHubId: String?
        public var author: String?
        @Named("createdAfter")
        public var createdAfter: Double?
        @Named("createdBefore")
        public var createdBefore: Double?
        public var limit: Double?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            provider: VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Provider? = nil,
            repository: String? = nil,
            branchName: String? = nil,
            snapshot: String? = nil,
            status: [VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Status]? = nil,
            conclusion: [VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Conclusion]? = nil,
            source: [VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Source]? = nil,
            authorGitHubId: String? = nil,
            author: String? = nil,
            createdAfter: Double? = nil,
            createdBefore: Double? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.provider = provider
            self.repository = repository
            self.branchName = branchName
            self.snapshot = snapshot
            self.status = status
            self.conclusion = conclusion
            self.source = source
            self.authorGitHubId = authorGitHubId
            self.author = author
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.VercelCi.Invocations {
    public enum Reply {}
}

extension VercelContracts5.V2.VercelCi.Invocations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var invocations: [Vercel.Invocations]
        public var repositories: JSON
        public var pagination: Vercel.Pagination8

        public init(invocations: [Vercel.Invocations], repositories: JSON, pagination: Vercel.Pagination8) {
            self.invocations = invocations
            self.repositories = repositories
            self.pagination = pagination
        }
    }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Conclusion {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case github
        case gitlab
        case bitbucket
        case vercel
        case cursorOrigin = "cursor-origin"
        case entire
    }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case awaitingAdmission = "awaiting_admission"
        case awaitingApproval = "awaiting_approval"
        case skipped
        case bootstrapping
        case bootstrappingFailed = "bootstrapping_failed"
        case snapshotted
        case sandboxNamed = "sandbox_named"
        case jobsOnHiveCloneDispatched = "jobs_on_hive_clone_dispatched"
        case jobsOnHiveDispatched = "jobs_on_hive_dispatched"
        case jobsOnHiveCompleted = "jobs_on_hive_completed"
        case jobsOnHiveFailed = "jobs_on_hive_failed"
        case awaitingJobs = "awaiting_jobs"
        case completed
    }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Conclusion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case failed
        case skipped
        case canceled
    }
}

extension VercelContracts5.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
        case vercelNativeChecks = "vercel-native-checks"
    }
}
