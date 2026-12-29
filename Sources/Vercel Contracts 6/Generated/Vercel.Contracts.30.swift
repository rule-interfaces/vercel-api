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
public import Vercel_Types_3

extension VercelContracts6.V9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomEnvironments: CustomEnvironments.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts6.V9.Projects.CustomEnvironments.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.CustomEnvironments.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts6.V9.Projects.CustomEnvironments.Request.CreateQuery,
                _ request: VercelContracts6.V9.Projects.CustomEnvironments.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.CustomEnvironments2
            func get(
                idOrName: String,
                environmentSlugOrId: String,
                _ query: VercelContracts6.V9.Projects.CustomEnvironments.Request.GetQuery
            ) async throws(Vercel.Failure) -> Vercel.CustomEnvironments2
            func update(
                idOrName: String,
                environmentSlugOrId: String,
                _ query: VercelContracts6.V9.Projects.CustomEnvironments.Request.UpdateQuery,
                _ request: VercelContracts6.V9.Projects.CustomEnvironments.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.CustomEnvironments2
            func delete(
                idOrName: String,
                environmentSlugOrId: String,
                _ query: VercelContracts6.V9.Projects.CustomEnvironments.Request.DeleteQuery,
                _ request: VercelContracts6.V9.Projects.CustomEnvironments.Request.Delete
            ) async throws(Vercel.Failure) -> Vercel.CustomEnvironments2
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments: HTTP.Interface {}

extension VercelContracts6.V9.Projects.CustomEnvironments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        "custom-environments"
        HTTP.Query.form(VercelContracts6.V9.Projects.CustomEnvironments.Request.ListQuery.self)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v9/projects"
        \.idOrName
        "custom-environments"
        HTTP.Query.form(VercelContracts6.V9.Projects.CustomEnvironments.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.self)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        "custom-environments"
        \.environmentSlugOrId
        HTTP.Query.form(VercelContracts6.V9.Projects.CustomEnvironments.Request.GetQuery.self)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v9/projects"
        \.idOrName
        "custom-environments"
        \.environmentSlugOrId
        HTTP.Query.form(VercelContracts6.V9.Projects.CustomEnvironments.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.self)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v9/projects"
        \.idOrName
        "custom-environments"
        \.environmentSlugOrId
        HTTP.Query.form(VercelContracts6.V9.Projects.CustomEnvironments.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.CustomEnvironments.Request.Delete.self)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments {
    public enum Request {}
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("gitBranch")
        public var gitBranch: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(gitBranch: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.gitBranch = gitBranch
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String?
        public var description: String?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher?
        @Named("copyEnvVarsFrom")
        public var copyEnvVarsFrom: String?

        public init(
            slug: String? = nil,
            description: String? = nil,
            branchMatcher: VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher? = nil,
            copyEnvVarsFrom: String? = nil
        ) {
            self.slug = slug
            self.description = description
            self.branchMatcher = branchMatcher
            self.copyEnvVarsFrom = copyEnvVarsFrom
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var slug: String?
        public var description: String?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher?

        public init(slug: String? = nil, description: String? = nil, branchMatcher: VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher? = nil) {
            self.slug = slug
            self.description = description
            self.branchMatcher = branchMatcher
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deleteUnassignedEnvironmentVariables")
        public var deleteUnassignedEnvironmentVariables: Bool?

        public init(deleteUnassignedEnvironmentVariables: Bool? = nil) {
            self.deleteUnassignedEnvironmentVariables = deleteUnassignedEnvironmentVariables
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments {
    public enum Reply {}
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("accountLimit")
        public var accountLimit: VercelContracts6.V9.Projects.CustomEnvironments.Reply.List.AccountLimit
        public var environments: [Vercel.CustomEnvironments2]

        public init(accountLimit: VercelContracts6.V9.Projects.CustomEnvironments.Reply.List.AccountLimit, environments: [Vercel.CustomEnvironments2]) {
            self.accountLimit = accountLimit
            self.environments = environments
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLimit: Hashable, Sendable, JSON.Coded {
        public var total: Double

        public init(total: Double) {
            self.total = total
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "startsWith": .startsWith
            case "endsWith": .endsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .endsWith: "endsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case endsWith
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher.TypeValue
        public var pattern: String

        public init(type: VercelContracts6.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher.TypeValue, pattern: String) {
            self.type = type
            self.pattern = pattern
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "startsWith": .startsWith
            case "endsWith": .endsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .endsWith: "endsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case endsWith
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.CustomEnvironments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher.TypeValue
        public var pattern: String

        public init(type: VercelContracts6.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher.TypeValue, pattern: String) {
            self.type = type
            self.pattern = pattern
        }
    }
}
