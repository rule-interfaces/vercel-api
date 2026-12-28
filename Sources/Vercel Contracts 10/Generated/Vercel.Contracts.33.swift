import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension VercelContracts10.V10.Projects {
    public enum Request {}
}

extension VercelContracts10.V10.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var since: Double?
        public var until: Double?
        @Named("gitForkProtection")
        public var gitForkProtection: VercelContracts10.V10.Projects.Request.ListQuery.GitForkProtection?
        public var limit: String?
        public var search: String?
        public var ids: String?
        public var repo: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoUrl")
        public var repoUrl: String?
        @Named("excludeRepos")
        public var excludeRepos: String?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        public var deprecated: Bool?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: VercelContracts10.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled?
        @Named("staticIpsEnabled")
        public var staticIpsEnabled: VercelContracts10.V10.Projects.Request.ListQuery.StaticIpsEnabled?
        @Named("buildMachineTypes")
        public var buildMachineTypes: String?
        @Named("buildQueueConfiguration")
        public var buildQueueConfiguration: VercelContracts10.V10.Projects.Request.ListQuery.BuildQueueConfiguration?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            from: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            gitForkProtection: VercelContracts10.V10.Projects.Request.ListQuery.GitForkProtection? = nil,
            limit: String? = nil,
            search: String? = nil,
            ids: String? = nil,
            repo: String? = nil,
            repoId: String? = nil,
            repoUrl: String? = nil,
            excludeRepos: String? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            deprecated: Bool? = nil,
            elasticConcurrencyEnabled: VercelContracts10.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled? = nil,
            staticIpsEnabled: VercelContracts10.V10.Projects.Request.ListQuery.StaticIpsEnabled? = nil,
            buildMachineTypes: String? = nil,
            buildQueueConfiguration: VercelContracts10.V10.Projects.Request.ListQuery.BuildQueueConfiguration? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.from = from
            self.since = since
            self.until = until
            self.gitForkProtection = gitForkProtection
            self.limit = limit
            self.search = search
            self.ids = ids
            self.repo = repo
            self.repoId = repoId
            self.repoUrl = repoUrl
            self.excludeRepos = excludeRepos
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.deprecated = deprecated
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.staticIpsEnabled = staticIpsEnabled
            self.buildMachineTypes = buildMachineTypes
            self.buildQueueConfiguration = buildQueueConfiguration
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V10.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V10.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("gitBranch")
        public var gitBranch: String?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Int64?

        public init(name: String, gitBranch: String? = nil, customEnvironmentId: String? = nil, redirect: String? = nil, redirectStatusCode: Int64? = nil) {
            self.name = name
            self.gitBranch = gitBranch
            self.customEnvironmentId = customEnvironmentId
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension VercelContracts10.V10.Projects.Request.ListQuery.GitForkProtection {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Request.ListQuery.ElasticConcurrencyEnabled {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Request.ListQuery.StaticIpsEnabled {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Request.ListQuery.BuildQueueConfiguration {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Request.ListQuery {
    public enum GitForkProtection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1 = "1"
        case _0 = "0"
    }
}

extension VercelContracts10.V10.Projects.Request.ListQuery {
    public enum ElasticConcurrencyEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1 = "1"
        case _0 = "0"
    }
}

extension VercelContracts10.V10.Projects.Request.ListQuery {
    public enum StaticIpsEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension VercelContracts10.V10.Projects.Request.ListQuery {
    public enum BuildQueueConfiguration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case skipNamespaceQueue = "SKIP_NAMESPACE_QUEUE"
        case waitForNamespaceQueue = "WAIT_FOR_NAMESPACE_QUEUE"
    }
}
