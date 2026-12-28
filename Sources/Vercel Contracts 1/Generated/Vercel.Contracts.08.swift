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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func move(
                idOrName: String,
                domain: String,
                _ query: VercelContracts1.V1.Projects.Domains.Request.MoveQuery,
                _ request: VercelContracts1.V1.Projects.Domains.Request.Move
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Domains.Reply.Move
        }
    }
}

extension VercelContracts1.V1.Projects.Domains: HTTP.Interface {}

extension VercelContracts1.V1.Projects.Domains.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "domains"
        \.domain
        "move"
        HTTP.Query.form(VercelContracts1.V1.Projects.Domains.Request.MoveQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.Domains.Request.Move.self)
    }
}

extension VercelContracts1.V1.Projects.Domains {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MoveQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Int64?

        public init(projectId: String, gitBranch: String? = nil, redirect: String? = nil, redirectStatusCode: Int64? = nil) {
            self.projectId = projectId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension VercelContracts1.V1.Projects.Domains {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        @Named("apexName")
        public var apexName: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var verified: Bool
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?
        public var verification: [VercelContracts1.V1.Projects.Domains.Reply.Move.Verification]?

        public init(
            apexName: String,
            name: String,
            projectId: String,
            verified: Bool,
            createdAt: Double? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil,
            verification: [VercelContracts1.V1.Projects.Domains.Reply.Move.Verification]? = nil
        ) {
            self.apexName = apexName
            self.name = name
            self.projectId = projectId
            self.verified = verified
            self.createdAt = createdAt
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
            self.verification = verification
        }
    }
}

extension VercelContracts1.V1.Projects.Domains.Reply.Move {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var reason: String
        public var type: String
        public var value: String

        public init(domain: String, reason: String, type: String, value: String) {
            self.domain = domain
            self.reason = reason
            self.type = type
            self.value = value
        }
    }
}
