import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts10.V13.Deployments {
    public enum Request {}
}

extension VercelContracts10.V13.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("withGitRepoInfo")
        public var withGitRepoInfo: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(withGitRepoInfo: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.withGitRepoInfo = withGitRepoInfo
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V13.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var url: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(url: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.url = url
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V13.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("forceNew")
        public var forceNew: VercelContracts10.V13.Deployments.Request.CreateQuery.ForceNew?
        @Named("skipAutoDetectionConfirmation")
        public var skipAutoDetectionConfirmation: VercelContracts10.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            forceNew: VercelContracts10.V13.Deployments.Request.CreateQuery.ForceNew? = nil,
            skipAutoDetectionConfirmation: VercelContracts10.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.forceNew = forceNew
            self.skipAutoDetectionConfirmation = skipAutoDetectionConfirmation
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V13.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("buildMachine")
        public var buildMachine: String?
        @Named("customEnvironmentSlugOrId")
        public var customEnvironmentSlugOrId: String?
        @Named("deploymentId")
        public var deploymentId: String?
        public var files: [VercelContracts10.V13.Deployments.Request.Create.Files]?
        @Named("gitAccessToken")
        public var gitAccessToken: String?
        @Named("gitMetadata")
        public var gitMetadata: VercelContracts10.V13.Deployments.Request.Create.GitMetadata?
        @Named("gitSource")
        public var gitSource: VercelContracts10.V13.Deployments.Request.Create.GitSource?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        public var project: String?
        @Named("projectSettings")
        public var projectSettings: VercelContracts10.V13.Deployments.Request.Create.ProjectSettings?
        public var target: String?
        @Named("withLatestCommit")
        public var withLatestCommit: Bool?

        public init(
            name: String,
            buildMachine: String? = nil,
            customEnvironmentSlugOrId: String? = nil,
            deploymentId: String? = nil,
            files: [VercelContracts10.V13.Deployments.Request.Create.Files]? = nil,
            gitAccessToken: String? = nil,
            gitMetadata: VercelContracts10.V13.Deployments.Request.Create.GitMetadata? = nil,
            gitSource: VercelContracts10.V13.Deployments.Request.Create.GitSource? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            project: String? = nil,
            projectSettings: VercelContracts10.V13.Deployments.Request.Create.ProjectSettings? = nil,
            target: String? = nil,
            withLatestCommit: Bool? = nil
        ) {
            self.name = name
            self.buildMachine = buildMachine
            self.customEnvironmentSlugOrId = customEnvironmentSlugOrId
            self.deploymentId = deploymentId
            self.files = files
            self.gitAccessToken = gitAccessToken
            self.gitMetadata = gitMetadata
            self.gitSource = gitSource
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.project = project
            self.projectSettings = projectSettings
            self.target = target
            self.withLatestCommit = withLatestCommit
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.CreateQuery.ForceNew {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.CreateQuery {
    public enum ForceNew: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension VercelContracts10.V13.Deployments.Request.CreateQuery {
    public enum SkipAutoDetectionConfirmation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base64": .base64
            case "utf-8": .utf8
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base64: "base64"
        case .utf8: "utf-8"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base64
        case utf8
        case other(String)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.Files {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["file", "data"]) { return .inlinedFile(try VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["file"]) { return .uploadedFile(try VercelContracts10.V13.Deployments.Request.Create.Files.UploadedFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlinedFile(let value): try VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile.coder.json(value)
                case .uploadedFile(let value): try VercelContracts10.V13.Deployments.Request.Create.Files.UploadedFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlinedFile: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var file: String
        public var encoding: VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile.Encoding?

        public init(data: String, file: String, encoding: VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile.Encoding? = nil) {
            self.data = data
            self.file = file
            self.encoding = encoding
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadedFile: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var sha: String?
        public var size: Int64?

        public init(file: String, sha: String? = nil, size: Int64? = nil) {
            self.file = file
            self.sha = sha
            self.size = size
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.RepoId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Github {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab {
    public enum ProjectId: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github2(try VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited2(try VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .slug(try VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .repoUuid(try VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercel(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue.coder.json(value)
                case .github(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.coder.json(value)
                case .github2(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2.coder.json(value)
                case .githubLimited(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.coder.json(value)
                case .githubLimited2(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2.coder.json(value)
                case .gitlab(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.coder.json(value)
                case .repoUuid(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid.coder.json(value)
                case .slug(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue.TypeValue
        @Named("repoId")
        public var repoId: String
        public var sha: String

        public init(repoId: String, sha: String) {
            self.repoId = repoId
            self.sha = sha
            self.type = .vercel
        }

        private init(type: VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue.TypeValue, repoId: String, sha: String) {
            self.type = type
            self.repoId = repoId
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.RepoId
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.TypeValue
        public var sha: String?

        public init(ref: String, repoId: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.RepoId, sha: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = .github
        }

        private init(
            ref: String,
            repoId: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.RepoId,
            type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github.TypeValue,
            sha: String?
        ) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2.TypeValue
        public var sha: String?

        public init(org: String, ref: String, repo: String, sha: String? = nil) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .github
        }

        private init(org: String, ref: String, repo: String, type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2.TypeValue, sha: String?) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.TypeValue
        public var sha: String?

        public init(ref: String, repoId: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId, sha: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = .githubLimited
        }

        private init(
            ref: String,
            repoId: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId,
            type: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited.TypeValue,
            sha: String?
        ) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2.TypeValue
        public var sha: String?

        public init(org: String, ref: String, repo: String, sha: String? = nil) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .githubLimited
        }

        private init(org: String, ref: String, repo: String, type: VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2.TypeValue, sha: String?) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId
        public var ref: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.TypeValue
        public var sha: String?

        public init(projectId: VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId, ref: String, sha: String? = nil) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(
            projectId: VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId,
            ref: String,
            type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab.TypeValue,
            sha: String?
        ) {
            self.projectId = projectId
            self.ref = ref
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepoUuid: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoUuid")
        public var repoUuid: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid.TypeValue
        public var sha: String?
        @Named("workspaceUuid")
        public var workspaceUuid: String?

        public init(ref: String, repoUuid: String, sha: String? = nil, workspaceUuid: String? = nil) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.sha = sha
            self.workspaceUuid = workspaceUuid
            self.type = .bitbucket
        }

        private init(ref: String, repoUuid: String, type: VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid.TypeValue, sha: String?, workspaceUuid: String?) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.type = type
            self.sha = sha
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slug: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var slug: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug.TypeValue
        public var sha: String?

        public init(owner: String, ref: String, slug: String, sha: String? = nil) {
            self.owner = owner
            self.ref = ref
            self.slug = slug
            self.sha = sha
            self.type = .bitbucket
        }

        private init(owner: String, ref: String, slug: String, type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug.TypeValue, sha: String?) {
            self.owner = owner
            self.ref = ref
            self.slug = slug
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin.TypeValue
        public var owner: String?
        public var repo: String?
        public var sha: String?

        public init(ref: String, repoId: String, owner: String? = nil, repo: String? = nil, sha: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.owner = owner
            self.repo = repo
            self.sha = sha
            self.type = .cursorOrigin
        }

        private init(ref: String, repoId: String, type: VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin.TypeValue, owner: String?, repo: String?, sha: String?) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.owner = owner
            self.repo = repo
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire.TypeValue
        public var owner: String?
        public var repo: String?
        public var sha: String?

        public init(ref: String, repoId: String, owner: String? = nil, repo: String? = nil, sha: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.owner = owner
            self.repo = repo
            self.sha = sha
            self.type = .entire
        }

        private init(ref: String, repoId: String, type: VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire.TypeValue, owner: String?, repo: String?, sha: String?) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.owner = owner
            self.repo = repo
            self.sha = sha
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.ProjectSettings.Framework {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "services": .services
            case "container": .container
            case "blitzjs": .blitzjs
            case "nextjs": .nextjs
            case "gatsby": .gatsby
            case "remix": .remix
            case "react-router": .reactRouter
            case "astro": .astro
            case "hexo": .hexo
            case "eleventy": .eleventy
            case "docusaurus-2": .docusaurus2
            case "docusaurus": .docusaurus
            case "preact": .preact
            case "solidstart-1": .solidstart1
            case "solidstart": .solidstart
            case "dojo": .dojo
            case "ember": .ember
            case "vue": .vue
            case "scully": .scully
            case "ionic-angular": .ionicAngular
            case "angular": .angular
            case "polymer": .polymer
            case "svelte": .svelte
            case "sveltekit": .sveltekit
            case "sveltekit-1": .sveltekit1
            case "ionic-react": .ionicReact
            case "create-react-app": .createReactApp
            case "gridsome": .gridsome
            case "umijs": .umijs
            case "sapper": .sapper
            case "saber": .saber
            case "stencil": .stencil
            case "nuxtjs": .nuxtjs
            case "redwoodjs": .redwoodjs
            case "hugo": .hugo
            case "jekyll": .jekyll
            case "brunch": .brunch
            case "middleman": .middleman
            case "zola": .zola
            case "hydrogen": .hydrogen
            case "vite": .vite
            case "tanstack-start": .tanstackStart
            case "tanstack-start-lovable": .tanstackStartLovable
            case "vitepress": .vitepress
            case "vuepress": .vuepress
            case "parcel": .parcel
            case "fastapi": .fastapi
            case "flask": .flask
            case "fasthtml": .fasthtml
            case "django": .django
            case "ash": .ash
            case "factory-eve": .factoryEve
            case "eve": .eve
            case "sanity": .sanity
            case "sanity-v2": .sanityV2
            case "storybook": .storybook
            case "nitro": .nitro
            case "hono": .hono
            case "express": .express
            case "h3": .h3
            case "koa": .koa
            case "nestjs": .nestjs
            case "adonisjs": .adonisjs
            case "elysia": .elysia
            case "fastify": .fastify
            case "xmcp": .xmcp
            case "python": .python
            case "ruby": .ruby
            case "rust": .rust
            case "axum": .axum
            case "actix-web": .actixWeb
            case "bun": .bun
            case "node": .node
            case "go": .go
            case "mastra": .mastra
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .services: "services"
        case .container: "container"
        case .blitzjs: "blitzjs"
        case .nextjs: "nextjs"
        case .gatsby: "gatsby"
        case .remix: "remix"
        case .reactRouter: "react-router"
        case .astro: "astro"
        case .hexo: "hexo"
        case .eleventy: "eleventy"
        case .docusaurus2: "docusaurus-2"
        case .docusaurus: "docusaurus"
        case .preact: "preact"
        case .solidstart1: "solidstart-1"
        case .solidstart: "solidstart"
        case .dojo: "dojo"
        case .ember: "ember"
        case .vue: "vue"
        case .scully: "scully"
        case .ionicAngular: "ionic-angular"
        case .angular: "angular"
        case .polymer: "polymer"
        case .svelte: "svelte"
        case .sveltekit: "sveltekit"
        case .sveltekit1: "sveltekit-1"
        case .ionicReact: "ionic-react"
        case .createReactApp: "create-react-app"
        case .gridsome: "gridsome"
        case .umijs: "umijs"
        case .sapper: "sapper"
        case .saber: "saber"
        case .stencil: "stencil"
        case .nuxtjs: "nuxtjs"
        case .redwoodjs: "redwoodjs"
        case .hugo: "hugo"
        case .jekyll: "jekyll"
        case .brunch: "brunch"
        case .middleman: "middleman"
        case .zola: "zola"
        case .hydrogen: "hydrogen"
        case .vite: "vite"
        case .tanstackStart: "tanstack-start"
        case .tanstackStartLovable: "tanstack-start-lovable"
        case .vitepress: "vitepress"
        case .vuepress: "vuepress"
        case .parcel: "parcel"
        case .fastapi: "fastapi"
        case .flask: "flask"
        case .fasthtml: "fasthtml"
        case .django: "django"
        case .ash: "ash"
        case .factoryEve: "factory-eve"
        case .eve: "eve"
        case .sanity: "sanity"
        case .sanityV2: "sanity-v2"
        case .storybook: "storybook"
        case .nitro: "nitro"
        case .hono: "hono"
        case .express: "express"
        case .h3: "h3"
        case .koa: "koa"
        case .nestjs: "nestjs"
        case .adonisjs: "adonisjs"
        case .elysia: "elysia"
        case .fastify: "fastify"
        case .xmcp: "xmcp"
        case .python: "python"
        case .ruby: "ruby"
        case .rust: "rust"
        case .axum: "axum"
        case .actixWeb: "actix-web"
        case .bun: "bun"
        case .node: "node"
        case .go: "go"
        case .mastra: "mastra"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.ProjectSettings.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "26.x": ._26X
            case "24.x": ._24X
            case "22.x": ._22X
            case "20.x": ._20X
            case "18.x": ._18X
            case "16.x": ._16X
            case "14.x": ._14X
            case "12.x": ._12X
            case "10.x": ._10X
            case "8.10.x": ._810X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._26X: "26.x"
        case ._24X: "24.x"
        case ._22X: "22.x"
        case ._20X: "20.x"
        case ._18X: "18.x"
        case ._16X: "16.x"
        case ._14X: "14.x"
        case ._12X: "12.x"
        case ._10X: "10.x"
        case ._810X: "8.10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.ProjectSettings {
    public enum Framework: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case services
        case container
        case blitzjs
        case nextjs
        case gatsby
        case remix
        case reactRouter
        case astro
        case hexo
        case eleventy
        case docusaurus2
        case docusaurus
        case preact
        case solidstart1
        case solidstart
        case dojo
        case ember
        case vue
        case scully
        case ionicAngular
        case angular
        case polymer
        case svelte
        case sveltekit
        case sveltekit1
        case ionicReact
        case createReactApp
        case gridsome
        case umijs
        case sapper
        case saber
        case stencil
        case nuxtjs
        case redwoodjs
        case hugo
        case jekyll
        case brunch
        case middleman
        case zola
        case hydrogen
        case vite
        case tanstackStart
        case tanstackStartLovable
        case vitepress
        case vuepress
        case parcel
        case fastapi
        case flask
        case fasthtml
        case django
        case ash
        case factoryEve
        case eve
        case sanity
        case sanityV2
        case storybook
        case nitro
        case hono
        case express
        case h3
        case koa
        case nestjs
        case adonisjs
        case elysia
        case fastify
        case xmcp
        case python
        case ruby
        case rust
        case axum
        case actixWeb
        case bun
        case node
        case go
        case mastra
        case other(String)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create.ProjectSettings {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _26X
        case _24X
        case _22X
        case _20X
        case _18X
        case _16X
        case _14X
        case _12X
        case _10X
        case _810X
        case other(String)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create {
    public enum Files: Hashable, Sendable, JSON.Coded {
        indirect case inlinedFile(VercelContracts10.V13.Deployments.Request.Create.Files.InlinedFile)
        indirect case uploadedFile(VercelContracts10.V13.Deployments.Request.Create.Files.UploadedFile)
        case other(JSON)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitMetadata: Hashable, Sendable, JSON.Coded {
        @Named("remoteUrl")
        public var remoteUrl: String?
        @Named("commitAuthorName")
        public var commitAuthorName: String?
        @Named("commitAuthorEmail")
        public var commitAuthorEmail: String?
        @Named("commitMessage")
        public var commitMessage: String?
        @Named("commitRef")
        public var commitRef: String?
        @Named("commitSha")
        public var commitSha: String?
        public var dirty: Bool?
        public var ci: Bool?
        @Named("ciType")
        public var ciType: String?
        @Named("ciGitProviderUsername")
        public var ciGitProviderUsername: String?
        @Named("ciGitRepoVisibility")
        public var ciGitRepoVisibility: String?
        @Named("rootDirectory")
        public var rootDirectory: String?

        public init(
            remoteUrl: String? = nil,
            commitAuthorName: String? = nil,
            commitAuthorEmail: String? = nil,
            commitMessage: String? = nil,
            commitRef: String? = nil,
            commitSha: String? = nil,
            dirty: Bool? = nil,
            ci: Bool? = nil,
            ciType: String? = nil,
            ciGitProviderUsername: String? = nil,
            ciGitRepoVisibility: String? = nil,
            rootDirectory: String? = nil
        ) {
            self.remoteUrl = remoteUrl
            self.commitAuthorName = commitAuthorName
            self.commitAuthorEmail = commitAuthorEmail
            self.commitMessage = commitMessage
            self.commitRef = commitRef
            self.commitSha = commitSha
            self.dirty = dirty
            self.ci = ci
            self.ciType = ciType
            self.ciGitProviderUsername = ciGitProviderUsername
            self.ciGitRepoVisibility = ciGitRepoVisibility
            self.rootDirectory = rootDirectory
        }
    }
}

extension VercelContracts10.V13.Deployments.Request.Create {
    public enum GitSource: Hashable, Sendable, JSON.Coded {
        indirect case vercel(VercelContracts10.V13.Deployments.Request.Create.GitSource.VercelValue)
        indirect case github(VercelContracts10.V13.Deployments.Request.Create.GitSource.Github)
        indirect case github2(VercelContracts10.V13.Deployments.Request.Create.GitSource.Github2)
        indirect case githubLimited(VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited)
        indirect case githubLimited2(VercelContracts10.V13.Deployments.Request.Create.GitSource.GithubLimited2)
        indirect case gitlab(VercelContracts10.V13.Deployments.Request.Create.GitSource.Gitlab)
        indirect case repoUuid(VercelContracts10.V13.Deployments.Request.Create.GitSource.RepoUuid)
        indirect case slug(VercelContracts10.V13.Deployments.Request.Create.GitSource.Slug)
        indirect case cursorOrigin(VercelContracts10.V13.Deployments.Request.Create.GitSource.CursorOrigin)
        indirect case entire(VercelContracts10.V13.Deployments.Request.Create.GitSource.Entire)
        case other(JSON)
    }
}

extension VercelContracts10.V13.Deployments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("devCommand")
        public var devCommand: String?
        public var framework: VercelContracts10.V13.Deployments.Request.Create.ProjectSettings.Framework?
        @Named("installCommand")
        public var installCommand: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts10.V13.Deployments.Request.Create.ProjectSettings.NodeVersion?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?

        public init(
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            devCommand: String? = nil,
            framework: VercelContracts10.V13.Deployments.Request.Create.ProjectSettings.Framework? = nil,
            installCommand: String? = nil,
            nodeVersion: VercelContracts10.V13.Deployments.Request.Create.ProjectSettings.NodeVersion? = nil,
            outputDirectory: String? = nil,
            rootDirectory: String? = nil,
            serverlessFunctionRegion: String? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil
        ) {
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.devCommand = devCommand
            self.framework = framework
            self.installCommand = installCommand
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.rootDirectory = rootDirectory
            self.serverlessFunctionRegion = serverlessFunctionRegion
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
        }
    }
}
