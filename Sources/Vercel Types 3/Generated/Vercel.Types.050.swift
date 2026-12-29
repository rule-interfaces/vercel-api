import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case github(Vercel.Link.Github)
        indirect case githubLimited(Vercel.Link.GithubLimited)
        indirect case githubCustomHost(Vercel.Link.GithubCustomHost)
        indirect case gitlab(Vercel.Link.Gitlab)
        indirect case bitbucket(Vercel.Link.Bitbucket)
        indirect case vercel(Vercel.Link.VercelValue)
        indirect case v0(Vercel.Link.V0)
        indirect case cursorOrigin(Vercel.Link.CursorOrigin)
        indirect case entire(Vercel.Link.Entire)
        case other(JSON)
    }
}

extension Vercel.Link.Github.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension Vercel.Link.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension Vercel.Link.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension Vercel.Link.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.Link.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension Vercel.Link.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension Vercel.Link.V0.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.V0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v0
    }
}

extension Vercel.Link.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension Vercel.Link.Entire.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Link.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension Vercel.Link {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try Vercel.Link.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try Vercel.Link.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") { return .cursorOrigin(try Vercel.Link.CursorOrigin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("entire") { return .entire(try Vercel.Link.Entire.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try Vercel.Link.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("v0") { return .v0(try Vercel.Link.V0.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-custom-host") { return .githubCustomHost(try Vercel.Link.GithubCustomHost.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") { return .github(try Vercel.Link.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") { return .githubLimited(try Vercel.Link.GithubLimited.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try Vercel.Link.Github.coder.json(value)
                case .githubLimited(let value): try Vercel.Link.GithubLimited.coder.json(value)
                case .githubCustomHost(let value): try Vercel.Link.GithubCustomHost.coder.json(value)
                case .gitlab(let value): try Vercel.Link.Gitlab.coder.json(value)
                case .bitbucket(let value): try Vercel.Link.Bitbucket.coder.json(value)
                case .vercel(let value): try Vercel.Link.VercelValue.coder.json(value)
                case .v0(let value): try Vercel.Link.V0.coder.json(value)
                case .cursorOrigin(let value): try Vercel.Link.CursorOrigin.coder.json(value)
                case .entire(let value): try Vercel.Link.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: Vercel.Link.Github.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .github
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: Vercel.Link.Github.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: Vercel.Link.GithubLimited.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubLimited
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: Vercel.Link.GithubLimited.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var host: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: Vercel.Link.GithubCustomHost.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubCustomHost
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            type: Vercel.Link.GithubCustomHost.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        @Named("productionBranch")
        public var productionBranch: String
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String
        @Named("projectNamespace")
        public var projectNamespace: String
        @Named("projectNameWithNamespace")
        public var projectNameWithNamespace: String
        @Named("projectUrl")
        public var projectUrl: String
        public let type: Vercel.Link.Gitlab.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("projectOwnerId")
        public var projectOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            createdAt: Double? = nil,
            projectOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.createdAt = createdAt
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .gitlab
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            type: Vercel.Link.Gitlab.TypeValue,
            createdAt: Double?,
            projectOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.type = type
            self.createdAt = createdAt
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var name: String
        public var owner: String
        @Named("productionBranch")
        public var productionBranch: String
        public var slug: String
        public let type: Vercel.Link.Bitbucket.TypeValue
        public var uuid: String
        @Named("workspaceUuid")
        public var workspaceUuid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .bitbucket
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            type: Vercel.Link.Bitbucket.TypeValue,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.type = type
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.Link.VercelValue.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .vercel
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: Vercel.Link.VercelValue.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V0: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.Link.V0.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .v0
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: Vercel.Link.V0.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.Link.CursorOrigin.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .cursorOrigin
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: Vercel.Link.CursorOrigin.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [Vercel.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.Link.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var path: String?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            createdAt: Double? = nil,
            entireCloneUrl: String? = nil,
            path: String? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .entire
        }

        private init(
            deployHooks: [Vercel.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: Vercel.Link.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            createdAt: Double?,
            entireCloneUrl: String?,
            path: String?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}
