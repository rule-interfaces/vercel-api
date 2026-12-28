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

extension VercelContracts10.V9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomEnvironments: CustomEnvironments.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.CreateQuery,
                _ request: VercelContracts10.V9.Projects.CustomEnvironments.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create
            func get(
                idOrName: String,
                environmentSlugOrId: String,
                _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get
            func update(
                idOrName: String,
                environmentSlugOrId: String,
                _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.UpdateQuery,
                _ request: VercelContracts10.V9.Projects.CustomEnvironments.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update
            func delete(
                idOrName: String,
                environmentSlugOrId: String,
                _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.DeleteQuery,
                _ request: VercelContracts10.V9.Projects.CustomEnvironments.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments: HTTP.Interface {}

extension VercelContracts10.V9.Projects.CustomEnvironments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        "custom-environments"
        HTTP.Query.form(VercelContracts10.V9.Projects.CustomEnvironments.Request.ListQuery.self)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v9/projects"
        \.idOrName
        "custom-environments"
        HTTP.Query.form(VercelContracts10.V9.Projects.CustomEnvironments.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.self)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        "custom-environments"
        \.environmentSlugOrId
        HTTP.Query.form(VercelContracts10.V9.Projects.CustomEnvironments.Request.GetQuery.self)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v9/projects"
        \.idOrName
        "custom-environments"
        \.environmentSlugOrId
        HTTP.Query.form(VercelContracts10.V9.Projects.CustomEnvironments.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.self)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v9/projects"
        \.idOrName
        "custom-environments"
        \.environmentSlugOrId
        HTTP.Query.form(VercelContracts10.V9.Projects.CustomEnvironments.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts10.V9.Projects.CustomEnvironments.Request.Delete.self)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments {
    public enum Request {}
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String?
        public var description: String?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher?
        @Named("copyEnvVarsFrom")
        public var copyEnvVarsFrom: String?

        public init(
            slug: String? = nil,
            description: String? = nil,
            branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher? = nil,
            copyEnvVarsFrom: String? = nil
        ) {
            self.slug = slug
            self.description = description
            self.branchMatcher = branchMatcher
            self.copyEnvVarsFrom = copyEnvVarsFrom
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var slug: String?
        public var description: String?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher?

        public init(slug: String? = nil, description: String? = nil, branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher? = nil) {
            self.slug = slug
            self.description = description
            self.branchMatcher = branchMatcher
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deleteUnassignedEnvironmentVariables")
        public var deleteUnassignedEnvironmentVariables: Bool?

        public init(deleteUnassignedEnvironmentVariables: Bool? = nil) {
            self.deleteUnassignedEnvironmentVariables = deleteUnassignedEnvironmentVariables
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments {
    public enum Reply {}
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("accountLimit")
        public var accountLimit: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.AccountLimit
        public var environments: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments]

        public init(accountLimit: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.AccountLimit, environments: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments]) {
            self.accountLimit = accountLimit
            self.environments = environments
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.Domains {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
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
        public var verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.Domains.Verification]?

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
            verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.Domains.Verification]? = nil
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLimit: Hashable, Sendable, JSON.Coded {
        public var total: Double

        public init(total: Double) {
            self.total = total
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.List.Environments.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher.TypeValue {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case endsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher.TypeValue
        public var pattern: String

        public init(type: VercelContracts10.V9.Projects.CustomEnvironments.Request.Create.BranchMatcher.TypeValue, pattern: String) {
            self.type = type
            self.pattern = pattern
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.Domains {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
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
        public var verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.Domains.Verification]?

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
            verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create.Domains.Verification]? = nil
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.Domains {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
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
        public var verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.Domains.Verification]?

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
            verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get.Domains.Verification]? = nil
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher.TypeValue {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case endsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher.TypeValue
        public var pattern: String

        public init(type: VercelContracts10.V9.Projects.CustomEnvironments.Request.Update.BranchMatcher.TypeValue, pattern: String) {
            self.type = type
            self.pattern = pattern
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.Domains {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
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
        public var verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.Domains.Verification]?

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
            verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update.Domains.Verification]? = nil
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.Domains {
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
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
        public var verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.Domains.Verification]?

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
            verification: [VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete.Domains.Verification]? = nil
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

extension VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}
