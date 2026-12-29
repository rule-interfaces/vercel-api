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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts5.V1.VercelCi.Invocations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tree: Tree.Interface, Sendable {
        public protocol Interface {
            func get(
                invocationId: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Tree.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Tree.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "tree"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Tree.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var attempt: String?
        public var follow: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(attempt: String? = nil, follow: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.attempt = attempt
            self.follow = follow
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var invocation: Vercel.Invocations
        public var repositories: JSON
        public var jobs: [VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs]

        public init(invocation: Vercel.Invocations, repositories: JSON, jobs: [VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs]) {
            self.invocation = invocation
            self.repositories = repositories
            self.jobs = jobs
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var definition: Vercel.Definition2
        public var run: Vercel.Run2?

        public init(definition: Vercel.Definition2, run: Vercel.Run2? = nil) {
            self.definition = definition
            self.run = run
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        public var definition: Vercel.Definition
        public var tasks: [VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks]
        public var run: Vercel.Run?

        public init(definition: Vercel.Definition, tasks: [VercelContracts5.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks], run: Vercel.Run? = nil) {
            self.definition = definition
            self.tasks = tasks
            self.run = run
        }
    }
}
