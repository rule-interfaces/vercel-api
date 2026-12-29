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
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts6.V13 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func get(idOrUrl: String, _ query: VercelContracts6.V13.Deployments.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V13.Deployments.Reply.Get
            func delete(idOrUrl: String, _ query: VercelContracts6.V13.Deployments.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts6.V13.Deployments.Reply.Delete
            func create(
                _ query: VercelContracts6.V13.Deployments.Request.CreateQuery,
                _ request: VercelContracts6.V13.Deployments.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V13.Deployments.Reply.Create
        }
    }
}

extension VercelContracts6.V13.Deployments: HTTP.Interface {}

extension VercelContracts6.V13.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v13/deployments"
        \.idOrUrl
        HTTP.Query.form(VercelContracts6.V13.Deployments.Request.GetQuery.self)
    }
}

extension VercelContracts6.V13.Deployments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v13/deployments"
        \.idOrUrl
        HTTP.Query.form(VercelContracts6.V13.Deployments.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V13.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v13/deployments"
        HTTP.Query.form(VercelContracts6.V13.Deployments.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V13.Deployments.Request.Create.self)
    }
}

extension VercelContracts6.V13.Deployments {
    public enum Request {}
}

extension VercelContracts6.V13.Deployments.Request {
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

extension VercelContracts6.V13.Deployments.Request {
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

extension VercelContracts6.V13.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("forceNew")
        public var forceNew: VercelContracts6.V13.Deployments.Request.CreateQuery.ForceNew?
        @Named("skipAutoDetectionConfirmation")
        public var skipAutoDetectionConfirmation: VercelContracts6.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            forceNew: VercelContracts6.V13.Deployments.Request.CreateQuery.ForceNew? = nil,
            skipAutoDetectionConfirmation: VercelContracts6.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation? = nil,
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

extension VercelContracts6.V13.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("buildMachine")
        public var buildMachine: String?
        @Named("customEnvironmentSlugOrId")
        public var customEnvironmentSlugOrId: String?
        @Named("deploymentId")
        public var deploymentId: String?
        public var files: [VercelContracts6.V13.Deployments.Request.Create.Files]?
        @Named("gitAccessToken")
        public var gitAccessToken: String?
        @Named("gitMetadata")
        public var gitMetadata: VercelContracts6.V13.Deployments.Request.Create.GitMetadata?
        @Named("gitSource")
        public var gitSource: VercelContracts6.V13.Deployments.Request.Create.GitSource?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        public var project: String?
        @Named("projectSettings")
        public var projectSettings: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings?
        public var target: String?
        @Named("withLatestCommit")
        public var withLatestCommit: Bool?

        public init(
            name: String,
            buildMachine: String? = nil,
            customEnvironmentSlugOrId: String? = nil,
            deploymentId: String? = nil,
            files: [VercelContracts6.V13.Deployments.Request.Create.Files]? = nil,
            gitAccessToken: String? = nil,
            gitMetadata: VercelContracts6.V13.Deployments.Request.Create.GitMetadata? = nil,
            gitSource: VercelContracts6.V13.Deployments.Request.Create.GitSource? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            project: String? = nil,
            projectSettings: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings? = nil,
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

extension VercelContracts6.V13.Deployments {
    public enum Reply {}
}

extension VercelContracts6.V13.Deployments.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V13.Deployments.Reply.Get.Object)
        indirect case build(VercelContracts6.V13.Deployments.Reply.Get.Build)
        indirect case outOfMemory(VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let state: VercelContracts6.V13.Deployments.Reply.Delete.State
        public var uid: String

        public init(uid: String) {
            self.uid = uid
            self.state = .deleted
        }

        private init(state: VercelContracts6.V13.Deployments.Reply.Delete.State, uid: String) {
            self.state = state
            self.uid = uid
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V13.Deployments.Reply.Create.Object)
        indirect case outOfMemory(VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Object.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Object.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Object {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Object {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.AliasAssignedAt {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "10.x": ._10X
            case "12.x": ._12X
            case "14.x": ._14X
            case "16.x": ._16X
            case "18.x": ._18X
            case "20.x": ._20X
            case "22.x": ._22X
            case "24.x": ._24X
            case "26.x": ._26X
            case "8.10.x": ._810X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10X: "10.x"
        case ._12X: "12.x"
        case ._14X: "14.x"
        case ._16X: "16.x"
        case ._18X: "18.x"
        case ._20X: "20.x"
        case ._22X: "22.x"
        case ._24X: "24.x"
        case ._26X: "26.x"
        case ._810X: "8.10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "hobby": .hobby
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .hobby: "hobby"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum AliasAssignedAt: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10X
        case _12X
        case _14X
        case _16X
        case _18X
        case _20X
        case _22X
        case _24X
        case _26X
        case _810X
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.Build {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "10.x": ._10X
            case "12.x": ._12X
            case "14.x": ._14X
            case "16.x": ._16X
            case "18.x": ._18X
            case "20.x": ._20X
            case "22.x": ._22X
            case "24.x": ._24X
            case "26.x": ._26X
            case "8.10.x": ._810X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10X: "10.x"
        case ._12X: "12.x"
        case ._14X: "14.x"
        case ._16X: "16.x"
        case ._18X: "18.x"
        case ._20X: "20.x"
        case ._22X: "22.x"
        case ._24X: "24.x"
        case ._26X: "26.x"
        case ._810X: "8.10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10X
        case _12X
        case _14X
        case _16X
        case _18X
        case _20X
        case _22X
        case _24X
        case _26X
        case _810X
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("LAMBDAS") {
                    do throws(JSON.Error) {
                        return .build(try VercelContracts6.V13.Deployments.Reply.Get.Build.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("LAMBDAS") { return .outOfMemory(try VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["aliasAssigned", "duration", "id", "readyState"]) {
                    return .object(try VercelContracts6.V13.Deployments.Reply.Get.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V13.Deployments.Reply.Get.Object.coder.json(value)
                case .build(let value): try VercelContracts6.V13.Deployments.Reply.Get.Build.coder.json(value)
                case .outOfMemory(let value): try VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        public var duration: Vercel.Duration
        public var id: String
        @Named("readyState")
        public var readyState: VercelContracts6.V13.Deployments.Reply.Get.Object.ReadyState
        public var alias: [String]?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorMessage")
        public var errorMessage: String?
        public var target: VercelContracts6.V13.Deployments.Reply.Get.Object.Target?

        public init(
            aliasAssigned: Bool,
            duration: Vercel.Duration,
            id: String,
            readyState: VercelContracts6.V13.Deployments.Reply.Get.Object.ReadyState,
            alias: [String]? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasWarning: Vercel.AliasWarning? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            target: VercelContracts6.V13.Deployments.Reply.Get.Object.Target? = nil
        ) {
            self.aliasAssigned = aliasAssigned
            self.duration = duration
            self.id = id
            self.readyState = readyState
            self.alias = alias
            self.aliasError = aliasError
            self.aliasWarning = aliasWarning
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.target = target
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Build: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        @Named("bootedAt")
        public var bootedAt: Double
        public var build: Vercel.Build
        @Named("buildingAt")
        public var buildingAt: Double
        @Named("buildSkipped")
        public var buildSkipped: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        public var creator: Vercel.Creator
        public var duration: Vercel.Duration
        public var env: [String]
        public var id: String
        @Named("isInConcurrentBuildsQueue")
        public var isInConcurrentBuildsQueue: Bool
        @Named("isInSystemBuildsQueue")
        public var isInSystemBuildsQueue: Bool
        public var meta: [String: String]
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var plan: VercelContracts6.V13.Deployments.Reply.Get.Build.Plan
        @Named("projectId")
        public var projectId: String
        @Named("projectSettings")
        public var projectSettings: Vercel.ProjectSettings
        public var `public`: Bool
        @Named("readyState")
        public var readyState: VercelContracts6.V13.Deployments.Reply.Get.Build.ReadyState
        public var regions: [String]
        public var status: VercelContracts6.V13.Deployments.Reply.Get.Build.Status
        public let type: VercelContracts6.V13.Deployments.Reply.Get.Build.TypeValue
        public var url: String
        public var version: Double
        public var alias: [String]?
        @Named("aliasAssignedAt")
        public var aliasAssignedAt: VercelContracts6.V13.Deployments.Reply.Get.Build.AliasAssignedAt?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?
        @Named("alwaysRefuseToBuild")
        public var alwaysRefuseToBuild: Bool?
        public var atproto: Vercel.Atproto?
        public var attribution: Vercel.Attribution?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("buildArtifactUrls")
        public var buildArtifactUrls: [String]?
        @Named("buildContainerFinishedAt")
        public var buildContainerFinishedAt: Double?
        @Named("buildErrorAt")
        public var buildErrorAt: Double?
        public var builds: [Vercel.Builds]?
        @Named("canceledAt")
        public var canceledAt: Double?
        public var checks: Vercel.Checks?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksState?
        public var config: Vercel.Config?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var crons: [Vercel.Crons]?
        @Named("customEnvironment")
        public var customEnvironment: Vercel.CustomEnvironment?
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorLink")
        public var errorLink: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("errorStep")
        public var errorStep: String?
        public var flags: Vercel.Flags?
        public var functions: [String: Vercel.Functions]?
        @Named("gitRepo")
        public var gitRepo: Vercel.GitRepo?
        @Named("gitSource")
        public var gitSource: Vercel.GitSource?
        public var images: Vercel.Images?
        @Named("initReadyAt")
        public var initReadyAt: Double?
        @Named("inspectorUrl")
        public var inspectorUrl: String?
        public var integrations: Vercel.Integrations?
        @Named("isFirstBranchDeployment")
        public var isFirstBranchDeployment: Bool?
        @Named("isInstantStatic")
        public var isInstantStatic: Bool?
        public var lambdas: [Vercel.Lambdas]?
        @Named("manualProvisioning")
        public var manualProvisioning: Vercel.ManualProvisioning?
        public var microfrontends: Vercel.Microfrontends2?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V13.Deployments.Reply.Get.Build.NodeVersion?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: Vercel.OidcTokenClaims?
        @Named("oomReport")
        public var oomReport: String?
        @Named("originCacheRegion")
        public var originCacheRegion: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        @Named("passiveRegions")
        public var passiveRegions: [String]?
        public var platform: Vercel.Platform?
        public var prebuilt: Bool?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        public var project: Vercel.Project5?
        public var ready: Double?
        @Named("readyStateReason")
        public var readyStateReason: String?
        @Named("readySubstate")
        public var readySubstate: VercelContracts6.V13.Deployments.Reply.Get.Build.ReadySubstate?
        @Named("resourceConfig")
        public var resourceConfig: Vercel.ResourceConfig?
        public var routes: [Vercel.Routes2]?
        @Named("seatBlock")
        public var seatBlock: Vercel.SeatBlock?
        public var services: [Vercel.Services]?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts6.V13.Deployments.Reply.Get.Build.Source?
        public var target: VercelContracts6.V13.Deployments.Reply.Get.Build.Target?
        public var team: Vercel.Team2?
        @Named("undeletedAt")
        public var undeletedAt: Double?
        @Named("userAliases")
        public var userAliases: [String]?
        @Named("userConfiguredDeploymentId")
        public var userConfiguredDeploymentId: String?

        @inline(never)
        public init(
            aliasAssigned: Bool,
            bootedAt: Double,
            build: Vercel.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts6.V13.Deployments.Reply.Get.Build.Plan,
            projectId: String,
            projectSettings: Vercel.ProjectSettings,
            public: Bool,
            readyState: VercelContracts6.V13.Deployments.Reply.Get.Build.ReadyState,
            regions: [String],
            status: VercelContracts6.V13.Deployments.Reply.Get.Build.Status,
            url: String,
            version: Double,
            alias: [String]? = nil,
            aliasAssignedAt: VercelContracts6.V13.Deployments.Reply.Get.Build.AliasAssignedAt? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasFinal: String? = nil,
            aliasWarning: Vercel.AliasWarning? = nil,
            alwaysRefuseToBuild: Bool? = nil,
            atproto: Vercel.Atproto? = nil,
            attribution: Vercel.Attribution? = nil,
            autoAssignCustomDomains: Bool? = nil,
            automaticAliases: [String]? = nil,
            buildArtifactUrls: [String]? = nil,
            buildContainerFinishedAt: Double? = nil,
            buildErrorAt: Double? = nil,
            builds: [Vercel.Builds]? = nil,
            canceledAt: Double? = nil,
            checks: Vercel.Checks? = nil,
            checksConclusion: VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksConclusion? = nil,
            checksState: VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksState? = nil,
            config: Vercel.Config? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            crons: [Vercel.Crons]? = nil,
            customEnvironment: Vercel.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deletedAt: Double? = nil,
            errorCode: String? = nil,
            errorLink: String? = nil,
            errorMessage: String? = nil,
            errorStep: String? = nil,
            flags: Vercel.Flags? = nil,
            functions: [String: Vercel.Functions]? = nil,
            gitRepo: Vercel.GitRepo? = nil,
            gitSource: Vercel.GitSource? = nil,
            images: Vercel.Images? = nil,
            initReadyAt: Double? = nil,
            inspectorUrl: String? = nil,
            integrations: Vercel.Integrations? = nil,
            isFirstBranchDeployment: Bool? = nil,
            isInstantStatic: Bool? = nil,
            lambdas: [Vercel.Lambdas]? = nil,
            manualProvisioning: Vercel.ManualProvisioning? = nil,
            microfrontends: Vercel.Microfrontends2? = nil,
            monorepoManager: String? = nil,
            nodeVersion: VercelContracts6.V13.Deployments.Reply.Get.Build.NodeVersion? = nil,
            oidcTokenClaims: Vercel.OidcTokenClaims? = nil,
            oomReport: String? = nil,
            originCacheRegion: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passiveRegions: [String]? = nil,
            platform: Vercel.Platform? = nil,
            prebuilt: Bool? = nil,
            previewCommentsEnabled: Bool? = nil,
            project: Vercel.Project5? = nil,
            ready: Double? = nil,
            readyStateReason: String? = nil,
            readySubstate: VercelContracts6.V13.Deployments.Reply.Get.Build.ReadySubstate? = nil,
            resourceConfig: Vercel.ResourceConfig? = nil,
            routes: [Vercel.Routes2]? = nil,
            seatBlock: Vercel.SeatBlock? = nil,
            services: [Vercel.Services]? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts6.V13.Deployments.Reply.Get.Build.Source? = nil,
            target: VercelContracts6.V13.Deployments.Reply.Get.Build.Target? = nil,
            team: Vercel.Team2? = nil,
            undeletedAt: Double? = nil,
            userAliases: [String]? = nil,
            userConfiguredDeploymentId: String? = nil
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.build = build
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.creator = creator
            self.duration = duration
            self.env = env
            self.id = id
            self.isInConcurrentBuildsQueue = isInConcurrentBuildsQueue
            self.isInSystemBuildsQueue = isInSystemBuildsQueue
            self.meta = meta
            self.name = name
            self.ownerId = ownerId
            self.plan = plan
            self.projectId = projectId
            self.projectSettings = projectSettings
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasAssignedAt = aliasAssignedAt
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.alwaysRefuseToBuild = alwaysRefuseToBuild
            self.atproto = atproto
            self.attribution = attribution
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildArtifactUrls = buildArtifactUrls
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.builds = builds
            self.canceledAt = canceledAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.config = config
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.crons = crons
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.flags = flags
            self.functions = functions
            self.gitRepo = gitRepo
            self.gitSource = gitSource
            self.images = images
            self.initReadyAt = initReadyAt
            self.inspectorUrl = inspectorUrl
            self.integrations = integrations
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.isInstantStatic = isInstantStatic
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.microfrontends = microfrontends
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passiveRegions = passiveRegions
            self.platform = platform
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.resourceConfig = resourceConfig
            self.routes = routes
            self.seatBlock = seatBlock
            self.services = services
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
            self.type = .lambdas
        }

        private init(
            aliasAssigned: Bool,
            bootedAt: Double,
            build: Vercel.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts6.V13.Deployments.Reply.Get.Build.Plan,
            projectId: String,
            projectSettings: Vercel.ProjectSettings,
            public: Bool,
            readyState: VercelContracts6.V13.Deployments.Reply.Get.Build.ReadyState,
            regions: [String],
            status: VercelContracts6.V13.Deployments.Reply.Get.Build.Status,
            type: VercelContracts6.V13.Deployments.Reply.Get.Build.TypeValue,
            url: String,
            version: Double,
            alias: [String]?,
            aliasAssignedAt: VercelContracts6.V13.Deployments.Reply.Get.Build.AliasAssignedAt?,
            aliasError: Vercel.AliasError?,
            aliasFinal: String?,
            aliasWarning: Vercel.AliasWarning?,
            alwaysRefuseToBuild: Bool?,
            atproto: Vercel.Atproto?,
            attribution: Vercel.Attribution?,
            autoAssignCustomDomains: Bool?,
            automaticAliases: [String]?,
            buildArtifactUrls: [String]?,
            buildContainerFinishedAt: Double?,
            buildErrorAt: Double?,
            builds: [Vercel.Builds]?,
            canceledAt: Double?,
            checks: Vercel.Checks?,
            checksConclusion: VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksConclusion?,
            checksState: VercelContracts6.V13.Deployments.Reply.Get.Build.ChecksState?,
            config: Vercel.Config?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            crons: [Vercel.Crons]?,
            customEnvironment: Vercel.CustomEnvironment?,
            defaultRoute: String?,
            deletedAt: Double?,
            errorCode: String?,
            errorLink: String?,
            errorMessage: String?,
            errorStep: String?,
            flags: Vercel.Flags?,
            functions: [String: Vercel.Functions]?,
            gitRepo: Vercel.GitRepo?,
            gitSource: Vercel.GitSource?,
            images: Vercel.Images?,
            initReadyAt: Double?,
            inspectorUrl: String?,
            integrations: Vercel.Integrations?,
            isFirstBranchDeployment: Bool?,
            isInstantStatic: Bool?,
            lambdas: [Vercel.Lambdas]?,
            manualProvisioning: Vercel.ManualProvisioning?,
            microfrontends: Vercel.Microfrontends2?,
            monorepoManager: String?,
            nodeVersion: VercelContracts6.V13.Deployments.Reply.Get.Build.NodeVersion?,
            oidcTokenClaims: Vercel.OidcTokenClaims?,
            oomReport: String?,
            originCacheRegion: String?,
            passiveConnectConfigurationId: String?,
            passiveRegions: [String]?,
            platform: Vercel.Platform?,
            prebuilt: Bool?,
            previewCommentsEnabled: Bool?,
            project: Vercel.Project5?,
            ready: Double?,
            readyStateReason: String?,
            readySubstate: VercelContracts6.V13.Deployments.Reply.Get.Build.ReadySubstate?,
            resourceConfig: Vercel.ResourceConfig?,
            routes: [Vercel.Routes2]?,
            seatBlock: Vercel.SeatBlock?,
            services: [Vercel.Services]?,
            softDeletedByRetention: Bool?,
            source: VercelContracts6.V13.Deployments.Reply.Get.Build.Source?,
            target: VercelContracts6.V13.Deployments.Reply.Get.Build.Target?,
            team: Vercel.Team2?,
            undeletedAt: Double?,
            userAliases: [String]?,
            userConfiguredDeploymentId: String?
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.build = build
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.creator = creator
            self.duration = duration
            self.env = env
            self.id = id
            self.isInConcurrentBuildsQueue = isInConcurrentBuildsQueue
            self.isInSystemBuildsQueue = isInSystemBuildsQueue
            self.meta = meta
            self.name = name
            self.ownerId = ownerId
            self.plan = plan
            self.projectId = projectId
            self.projectSettings = projectSettings
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.type = type
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasAssignedAt = aliasAssignedAt
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.alwaysRefuseToBuild = alwaysRefuseToBuild
            self.atproto = atproto
            self.attribution = attribution
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildArtifactUrls = buildArtifactUrls
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.builds = builds
            self.canceledAt = canceledAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.config = config
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.crons = crons
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.flags = flags
            self.functions = functions
            self.gitRepo = gitRepo
            self.gitSource = gitSource
            self.images = images
            self.initReadyAt = initReadyAt
            self.inspectorUrl = inspectorUrl
            self.integrations = integrations
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.isInstantStatic = isInstantStatic
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.microfrontends = microfrontends
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passiveRegions = passiveRegions
            self.platform = platform
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.resourceConfig = resourceConfig
            self.routes = routes
            self.seatBlock = seatBlock
            self.services = services
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutOfMemory: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        @Named("bootedAt")
        public var bootedAt: Double
        @Named("buildingAt")
        public var buildingAt: Double
        @Named("buildSkipped")
        public var buildSkipped: Bool
        @Named("createdAt")
        public var createdAt: Double
        public var creator: Vercel.Creator
        public var duration: Vercel.Duration
        public var id: String
        public var meta: [String: String]
        public var name: String
        public var `public`: Bool
        @Named("readyState")
        public var readyState: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadyState
        public var regions: [String]
        public var status: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Status
        public let type: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.TypeValue
        public var url: String
        public var version: Double
        public var alias: [String]?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("buildContainerFinishedAt")
        public var buildContainerFinishedAt: Double?
        @Named("buildErrorAt")
        public var buildErrorAt: Double?
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksState?
        @Named("customEnvironment")
        public var customEnvironment: Vercel.CustomEnvironment?
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorLink")
        public var errorLink: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("errorStep")
        public var errorStep: String?
        @Named("gitSource")
        public var gitSource: Vercel.GitSource?
        @Named("initReadyAt")
        public var initReadyAt: Double?
        @Named("isFirstBranchDeployment")
        public var isFirstBranchDeployment: Bool?
        public var lambdas: [Vercel.Lambdas]?
        @Named("manualProvisioning")
        public var manualProvisioning: Vercel.ManualProvisioning?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.NodeVersion?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: Vercel.OidcTokenClaims?
        @Named("oomReport")
        public var oomReport: String?
        @Named("originCacheRegion")
        public var originCacheRegion: String?
        @Named("passiveRegions")
        public var passiveRegions: [String]?
        public var prebuilt: Bool?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        public var project: Vercel.Project5?
        public var ready: Double?
        @Named("readyStateReason")
        public var readyStateReason: String?
        @Named("readySubstate")
        public var readySubstate: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadySubstate?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Source?
        public var target: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Target?
        public var team: Vercel.Team2?
        @Named("undeletedAt")
        public var undeletedAt: Double?
        @Named("userAliases")
        public var userAliases: [String]?
        @Named("userConfiguredDeploymentId")
        public var userConfiguredDeploymentId: String?

        @inline(never)
        public init(
            aliasAssigned: Bool,
            bootedAt: Double,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            id: String,
            meta: [String: String],
            name: String,
            public: Bool,
            readyState: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadyState,
            regions: [String],
            status: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Status,
            url: String,
            version: Double,
            alias: [String]? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasFinal: String? = nil,
            aliasWarning: Vercel.AliasWarning? = nil,
            autoAssignCustomDomains: Bool? = nil,
            automaticAliases: [String]? = nil,
            buildContainerFinishedAt: Double? = nil,
            buildErrorAt: Double? = nil,
            canceledAt: Double? = nil,
            checksConclusion: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksConclusion? = nil,
            checksState: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksState? = nil,
            customEnvironment: Vercel.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deletedAt: Double? = nil,
            errorCode: String? = nil,
            errorLink: String? = nil,
            errorMessage: String? = nil,
            errorStep: String? = nil,
            gitSource: Vercel.GitSource? = nil,
            initReadyAt: Double? = nil,
            isFirstBranchDeployment: Bool? = nil,
            lambdas: [Vercel.Lambdas]? = nil,
            manualProvisioning: Vercel.ManualProvisioning? = nil,
            nodeVersion: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.NodeVersion? = nil,
            oidcTokenClaims: Vercel.OidcTokenClaims? = nil,
            oomReport: String? = nil,
            originCacheRegion: String? = nil,
            passiveRegions: [String]? = nil,
            prebuilt: Bool? = nil,
            previewCommentsEnabled: Bool? = nil,
            project: Vercel.Project5? = nil,
            ready: Double? = nil,
            readyStateReason: String? = nil,
            readySubstate: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadySubstate? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Source? = nil,
            target: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Target? = nil,
            team: Vercel.Team2? = nil,
            undeletedAt: Double? = nil,
            userAliases: [String]? = nil,
            userConfiguredDeploymentId: String? = nil
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.creator = creator
            self.duration = duration
            self.id = id
            self.meta = meta
            self.name = name
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.canceledAt = canceledAt
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.gitSource = gitSource
            self.initReadyAt = initReadyAt
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveRegions = passiveRegions
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
            self.type = .lambdas
        }

        private init(
            aliasAssigned: Bool,
            bootedAt: Double,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            id: String,
            meta: [String: String],
            name: String,
            public: Bool,
            readyState: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadyState,
            regions: [String],
            status: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Status,
            type: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.TypeValue,
            url: String,
            version: Double,
            alias: [String]?,
            aliasError: Vercel.AliasError?,
            aliasFinal: String?,
            aliasWarning: Vercel.AliasWarning?,
            autoAssignCustomDomains: Bool?,
            automaticAliases: [String]?,
            buildContainerFinishedAt: Double?,
            buildErrorAt: Double?,
            canceledAt: Double?,
            checksConclusion: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksConclusion?,
            checksState: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ChecksState?,
            customEnvironment: Vercel.CustomEnvironment?,
            defaultRoute: String?,
            deletedAt: Double?,
            errorCode: String?,
            errorLink: String?,
            errorMessage: String?,
            errorStep: String?,
            gitSource: Vercel.GitSource?,
            initReadyAt: Double?,
            isFirstBranchDeployment: Bool?,
            lambdas: [Vercel.Lambdas]?,
            manualProvisioning: Vercel.ManualProvisioning?,
            nodeVersion: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.NodeVersion?,
            oidcTokenClaims: Vercel.OidcTokenClaims?,
            oomReport: String?,
            originCacheRegion: String?,
            passiveRegions: [String]?,
            prebuilt: Bool?,
            previewCommentsEnabled: Bool?,
            project: Vercel.Project5?,
            ready: Double?,
            readyStateReason: String?,
            readySubstate: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.ReadySubstate?,
            softDeletedByRetention: Bool?,
            source: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Source?,
            target: VercelContracts6.V13.Deployments.Reply.Get.OutOfMemory.Target?,
            team: Vercel.Team2?,
            undeletedAt: Double?,
            userAliases: [String]?,
            userConfiguredDeploymentId: String?
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.creator = creator
            self.duration = duration
            self.id = id
            self.meta = meta
            self.name = name
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.type = type
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.canceledAt = canceledAt
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.gitSource = gitSource
            self.initReadyAt = initReadyAt
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveRegions = passiveRegions
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Delete.State {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Reply.Delete {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted = "DELETED"
    }
}

extension VercelContracts6.V13.Deployments.Request.CreateQuery.ForceNew {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.CreateQuery.SkipAutoDetectionConfirmation {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.CreateQuery {
    public enum ForceNew: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension VercelContracts6.V13.Deployments.Request.CreateQuery {
    public enum SkipAutoDetectionConfirmation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile.Encoding {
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

extension VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base64
        case utf8
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.Files {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["file", "data"]) { return .inlinedFile(try VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["file"]) { return .uploadedFile(try VercelContracts6.V13.Deployments.Request.Create.Files.UploadedFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlinedFile(let value): try VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile.coder.json(value)
                case .uploadedFile(let value): try VercelContracts6.V13.Deployments.Request.Create.Files.UploadedFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlinedFile: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var file: String
        public var encoding: VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile.Encoding?

        public init(data: String, file: String, encoding: VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile.Encoding? = nil) {
            self.data = data
            self.file = file
            self.encoding = encoding
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.Files {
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

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.RepoId {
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

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Github {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId {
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

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId {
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

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab {
    public enum ProjectId: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github2(try VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited2(try VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .slug(try VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .repoUuid(try VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercel(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue.coder.json(value)
                case .github(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.coder.json(value)
                case .github2(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2.coder.json(value)
                case .githubLimited(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.coder.json(value)
                case .githubLimited2(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2.coder.json(value)
                case .gitlab(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.coder.json(value)
                case .repoUuid(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid.coder.json(value)
                case .slug(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue.TypeValue
        @Named("repoId")
        public var repoId: String
        public var sha: String

        public init(repoId: String, sha: String) {
            self.repoId = repoId
            self.sha = sha
            self.type = .vercel
        }

        private init(type: VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue.TypeValue, repoId: String, sha: String) {
            self.type = type
            self.repoId = repoId
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.RepoId
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.TypeValue
        public var sha: String?

        public init(ref: String, repoId: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.RepoId, sha: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = .github
        }

        private init(
            ref: String,
            repoId: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.RepoId,
            type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github.TypeValue,
            sha: String?
        ) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2.TypeValue
        public var sha: String?

        public init(org: String, ref: String, repo: String, sha: String? = nil) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .github
        }

        private init(org: String, ref: String, repo: String, type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2.TypeValue, sha: String?) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.TypeValue
        public var sha: String?

        public init(ref: String, repoId: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId, sha: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = .githubLimited
        }

        private init(
            ref: String,
            repoId: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.RepoId,
            type: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited.TypeValue,
            sha: String?
        ) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2.TypeValue
        public var sha: String?

        public init(org: String, ref: String, repo: String, sha: String? = nil) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .githubLimited
        }

        private init(org: String, ref: String, repo: String, type: VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2.TypeValue, sha: String?) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId
        public var ref: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.TypeValue
        public var sha: String?

        public init(projectId: VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId, ref: String, sha: String? = nil) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(
            projectId: VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.ProjectId,
            ref: String,
            type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab.TypeValue,
            sha: String?
        ) {
            self.projectId = projectId
            self.ref = ref
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepoUuid: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoUuid")
        public var repoUuid: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid.TypeValue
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

        private init(ref: String, repoUuid: String, type: VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid.TypeValue, sha: String?, workspaceUuid: String?) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.type = type
            self.sha = sha
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slug: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var slug: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug.TypeValue
        public var sha: String?

        public init(owner: String, ref: String, slug: String, sha: String? = nil) {
            self.owner = owner
            self.ref = ref
            self.slug = slug
            self.sha = sha
            self.type = .bitbucket
        }

        private init(owner: String, ref: String, slug: String, type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug.TypeValue, sha: String?) {
            self.owner = owner
            self.ref = ref
            self.slug = slug
            self.type = type
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin.TypeValue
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

        private init(ref: String, repoId: String, type: VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin.TypeValue, owner: String?, repo: String?, sha: String?) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.owner = owner
            self.repo = repo
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire.TypeValue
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

        private init(ref: String, repoId: String, type: VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire.TypeValue, owner: String?, repo: String?, sha: String?) {
            self.ref = ref
            self.repoId = repoId
            self.type = type
            self.owner = owner
            self.repo = repo
            self.sha = sha
        }
    }
}

extension VercelContracts6.V13.Deployments.Request.Create.ProjectSettings.Framework {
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

extension VercelContracts6.V13.Deployments.Request.Create.ProjectSettings.NodeVersion {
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

extension VercelContracts6.V13.Deployments.Request.Create.ProjectSettings {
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

extension VercelContracts6.V13.Deployments.Request.Create.ProjectSettings {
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

extension VercelContracts6.V13.Deployments.Request.Create {
    public enum Files: Hashable, Sendable, JSON.Coded {
        indirect case inlinedFile(VercelContracts6.V13.Deployments.Request.Create.Files.InlinedFile)
        indirect case uploadedFile(VercelContracts6.V13.Deployments.Request.Create.Files.UploadedFile)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Request.Create {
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

extension VercelContracts6.V13.Deployments.Request.Create {
    public enum GitSource: Hashable, Sendable, JSON.Coded {
        indirect case vercel(VercelContracts6.V13.Deployments.Request.Create.GitSource.VercelValue)
        indirect case github(VercelContracts6.V13.Deployments.Request.Create.GitSource.Github)
        indirect case github2(VercelContracts6.V13.Deployments.Request.Create.GitSource.Github2)
        indirect case githubLimited(VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited)
        indirect case githubLimited2(VercelContracts6.V13.Deployments.Request.Create.GitSource.GithubLimited2)
        indirect case gitlab(VercelContracts6.V13.Deployments.Request.Create.GitSource.Gitlab)
        indirect case repoUuid(VercelContracts6.V13.Deployments.Request.Create.GitSource.RepoUuid)
        indirect case slug(VercelContracts6.V13.Deployments.Request.Create.GitSource.Slug)
        indirect case cursorOrigin(VercelContracts6.V13.Deployments.Request.Create.GitSource.CursorOrigin)
        indirect case entire(VercelContracts6.V13.Deployments.Request.Create.GitSource.Entire)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("devCommand")
        public var devCommand: String?
        public var framework: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings.Framework?
        @Named("installCommand")
        public var installCommand: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings.NodeVersion?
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
            framework: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings.Framework? = nil,
            installCommand: String? = nil,
            nodeVersion: VercelContracts6.V13.Deployments.Request.Create.ProjectSettings.NodeVersion? = nil,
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

extension VercelContracts6.V13.Deployments.Reply.Create.Object.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.Object.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.Object {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.Object {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.AliasAssignedAt {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "10.x": ._10X
            case "12.x": ._12X
            case "14.x": ._14X
            case "16.x": ._16X
            case "18.x": ._18X
            case "20.x": ._20X
            case "22.x": ._22X
            case "24.x": ._24X
            case "26.x": ._26X
            case "8.10.x": ._810X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10X: "10.x"
        case ._12X: "12.x"
        case ._14X: "14.x"
        case ._16X: "16.x"
        case ._18X: "18.x"
        case ._20X: "20.x"
        case ._22X: "22.x"
        case ._24X: "24.x"
        case ._26X: "26.x"
        case ._810X: "8.10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "hobby": .hobby
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .hobby: "hobby"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum AliasAssignedAt: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10X
        case _12X
        case _14X
        case _16X
        case _18X
        case _20X
        case _22X
        case _24X
        case _26X
        case _810X
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("LAMBDAS") { return .outOfMemory(try VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["aliasAssigned", "duration", "id", "readyState"]) {
                    return .object(try VercelContracts6.V13.Deployments.Reply.Create.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V13.Deployments.Reply.Create.Object.coder.json(value)
                case .outOfMemory(let value): try VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        public var duration: Vercel.Duration
        public var id: String
        @Named("readyState")
        public var readyState: VercelContracts6.V13.Deployments.Reply.Create.Object.ReadyState
        public var alias: [String]?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorMessage")
        public var errorMessage: String?
        public var target: VercelContracts6.V13.Deployments.Reply.Create.Object.Target?

        public init(
            aliasAssigned: Bool,
            duration: Vercel.Duration,
            id: String,
            readyState: VercelContracts6.V13.Deployments.Reply.Create.Object.ReadyState,
            alias: [String]? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasWarning: Vercel.AliasWarning? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            target: VercelContracts6.V13.Deployments.Reply.Create.Object.Target? = nil
        ) {
            self.aliasAssigned = aliasAssigned
            self.duration = duration
            self.id = id
            self.readyState = readyState
            self.alias = alias
            self.aliasError = aliasError
            self.aliasWarning = aliasWarning
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.target = target
        }
    }
}

extension VercelContracts6.V13.Deployments.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutOfMemory: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        @Named("bootedAt")
        public var bootedAt: Double
        public var build: Vercel.Build
        @Named("buildingAt")
        public var buildingAt: Double
        @Named("buildSkipped")
        public var buildSkipped: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        public var creator: Vercel.Creator
        public var duration: Vercel.Duration
        public var env: [String]
        public var id: String
        @Named("isInConcurrentBuildsQueue")
        public var isInConcurrentBuildsQueue: Bool
        @Named("isInSystemBuildsQueue")
        public var isInSystemBuildsQueue: Bool
        public var meta: [String: String]
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var plan: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Plan
        @Named("projectId")
        public var projectId: String
        @Named("projectSettings")
        public var projectSettings: Vercel.ProjectSettings
        public var `public`: Bool
        @Named("readyState")
        public var readyState: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadyState
        public var regions: [String]
        public var status: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Status
        public let type: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.TypeValue
        public var url: String
        public var version: Double
        public var alias: [String]?
        @Named("aliasAssignedAt")
        public var aliasAssignedAt: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.AliasAssignedAt?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?
        @Named("alwaysRefuseToBuild")
        public var alwaysRefuseToBuild: Bool?
        public var atproto: Vercel.Atproto?
        public var attribution: Vercel.Attribution?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("buildArtifactUrls")
        public var buildArtifactUrls: [String]?
        @Named("buildContainerFinishedAt")
        public var buildContainerFinishedAt: Double?
        @Named("buildErrorAt")
        public var buildErrorAt: Double?
        public var builds: [Vercel.Builds]?
        @Named("canceledAt")
        public var canceledAt: Double?
        public var checks: Vercel.Checks?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksState?
        public var config: Vercel.Config?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var crons: [Vercel.Crons]?
        @Named("customEnvironment")
        public var customEnvironment: Vercel.CustomEnvironment?
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorLink")
        public var errorLink: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("errorStep")
        public var errorStep: String?
        public var flags: Vercel.Flags?
        public var functions: [String: Vercel.Functions]?
        @Named("gitRepo")
        public var gitRepo: Vercel.GitRepo?
        @Named("gitSource")
        public var gitSource: Vercel.GitSource?
        public var images: Vercel.Images?
        @Named("initReadyAt")
        public var initReadyAt: Double?
        @Named("inspectorUrl")
        public var inspectorUrl: String?
        public var integrations: Vercel.Integrations?
        @Named("isFirstBranchDeployment")
        public var isFirstBranchDeployment: Bool?
        @Named("isInstantStatic")
        public var isInstantStatic: Bool?
        public var lambdas: [Vercel.Lambdas]?
        @Named("manualProvisioning")
        public var manualProvisioning: Vercel.ManualProvisioning?
        public var microfrontends: Vercel.Microfrontends2?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.NodeVersion?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: Vercel.OidcTokenClaims?
        @Named("oomReport")
        public var oomReport: String?
        @Named("originCacheRegion")
        public var originCacheRegion: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        @Named("passiveRegions")
        public var passiveRegions: [String]?
        public var platform: Vercel.Platform?
        public var prebuilt: Bool?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        public var project: Vercel.Project5?
        public var ready: Double?
        @Named("readyStateReason")
        public var readyStateReason: String?
        @Named("readySubstate")
        public var readySubstate: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadySubstate?
        @Named("resourceConfig")
        public var resourceConfig: Vercel.ResourceConfig?
        public var routes: [Vercel.Routes2]?
        @Named("seatBlock")
        public var seatBlock: Vercel.SeatBlock?
        public var services: [Vercel.Services]?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Source?
        public var target: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Target?
        public var team: Vercel.Team2?
        @Named("undeletedAt")
        public var undeletedAt: Double?
        @Named("userAliases")
        public var userAliases: [String]?
        @Named("userConfiguredDeploymentId")
        public var userConfiguredDeploymentId: String?

        @inline(never)
        public init(
            aliasAssigned: Bool,
            bootedAt: Double,
            build: Vercel.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Plan,
            projectId: String,
            projectSettings: Vercel.ProjectSettings,
            public: Bool,
            readyState: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadyState,
            regions: [String],
            status: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Status,
            url: String,
            version: Double,
            alias: [String]? = nil,
            aliasAssignedAt: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.AliasAssignedAt? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasFinal: String? = nil,
            aliasWarning: Vercel.AliasWarning? = nil,
            alwaysRefuseToBuild: Bool? = nil,
            atproto: Vercel.Atproto? = nil,
            attribution: Vercel.Attribution? = nil,
            autoAssignCustomDomains: Bool? = nil,
            automaticAliases: [String]? = nil,
            buildArtifactUrls: [String]? = nil,
            buildContainerFinishedAt: Double? = nil,
            buildErrorAt: Double? = nil,
            builds: [Vercel.Builds]? = nil,
            canceledAt: Double? = nil,
            checks: Vercel.Checks? = nil,
            checksConclusion: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksConclusion? = nil,
            checksState: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksState? = nil,
            config: Vercel.Config? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            crons: [Vercel.Crons]? = nil,
            customEnvironment: Vercel.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deletedAt: Double? = nil,
            errorCode: String? = nil,
            errorLink: String? = nil,
            errorMessage: String? = nil,
            errorStep: String? = nil,
            flags: Vercel.Flags? = nil,
            functions: [String: Vercel.Functions]? = nil,
            gitRepo: Vercel.GitRepo? = nil,
            gitSource: Vercel.GitSource? = nil,
            images: Vercel.Images? = nil,
            initReadyAt: Double? = nil,
            inspectorUrl: String? = nil,
            integrations: Vercel.Integrations? = nil,
            isFirstBranchDeployment: Bool? = nil,
            isInstantStatic: Bool? = nil,
            lambdas: [Vercel.Lambdas]? = nil,
            manualProvisioning: Vercel.ManualProvisioning? = nil,
            microfrontends: Vercel.Microfrontends2? = nil,
            monorepoManager: String? = nil,
            nodeVersion: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.NodeVersion? = nil,
            oidcTokenClaims: Vercel.OidcTokenClaims? = nil,
            oomReport: String? = nil,
            originCacheRegion: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passiveRegions: [String]? = nil,
            platform: Vercel.Platform? = nil,
            prebuilt: Bool? = nil,
            previewCommentsEnabled: Bool? = nil,
            project: Vercel.Project5? = nil,
            ready: Double? = nil,
            readyStateReason: String? = nil,
            readySubstate: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadySubstate? = nil,
            resourceConfig: Vercel.ResourceConfig? = nil,
            routes: [Vercel.Routes2]? = nil,
            seatBlock: Vercel.SeatBlock? = nil,
            services: [Vercel.Services]? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Source? = nil,
            target: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Target? = nil,
            team: Vercel.Team2? = nil,
            undeletedAt: Double? = nil,
            userAliases: [String]? = nil,
            userConfiguredDeploymentId: String? = nil
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.build = build
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.creator = creator
            self.duration = duration
            self.env = env
            self.id = id
            self.isInConcurrentBuildsQueue = isInConcurrentBuildsQueue
            self.isInSystemBuildsQueue = isInSystemBuildsQueue
            self.meta = meta
            self.name = name
            self.ownerId = ownerId
            self.plan = plan
            self.projectId = projectId
            self.projectSettings = projectSettings
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasAssignedAt = aliasAssignedAt
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.alwaysRefuseToBuild = alwaysRefuseToBuild
            self.atproto = atproto
            self.attribution = attribution
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildArtifactUrls = buildArtifactUrls
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.builds = builds
            self.canceledAt = canceledAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.config = config
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.crons = crons
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.flags = flags
            self.functions = functions
            self.gitRepo = gitRepo
            self.gitSource = gitSource
            self.images = images
            self.initReadyAt = initReadyAt
            self.inspectorUrl = inspectorUrl
            self.integrations = integrations
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.isInstantStatic = isInstantStatic
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.microfrontends = microfrontends
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passiveRegions = passiveRegions
            self.platform = platform
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.resourceConfig = resourceConfig
            self.routes = routes
            self.seatBlock = seatBlock
            self.services = services
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
            self.type = .lambdas
        }

        private init(
            aliasAssigned: Bool,
            bootedAt: Double,
            build: Vercel.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Plan,
            projectId: String,
            projectSettings: Vercel.ProjectSettings,
            public: Bool,
            readyState: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadyState,
            regions: [String],
            status: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Status,
            type: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.TypeValue,
            url: String,
            version: Double,
            alias: [String]?,
            aliasAssignedAt: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.AliasAssignedAt?,
            aliasError: Vercel.AliasError?,
            aliasFinal: String?,
            aliasWarning: Vercel.AliasWarning?,
            alwaysRefuseToBuild: Bool?,
            atproto: Vercel.Atproto?,
            attribution: Vercel.Attribution?,
            autoAssignCustomDomains: Bool?,
            automaticAliases: [String]?,
            buildArtifactUrls: [String]?,
            buildContainerFinishedAt: Double?,
            buildErrorAt: Double?,
            builds: [Vercel.Builds]?,
            canceledAt: Double?,
            checks: Vercel.Checks?,
            checksConclusion: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksConclusion?,
            checksState: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ChecksState?,
            config: Vercel.Config?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            crons: [Vercel.Crons]?,
            customEnvironment: Vercel.CustomEnvironment?,
            defaultRoute: String?,
            deletedAt: Double?,
            errorCode: String?,
            errorLink: String?,
            errorMessage: String?,
            errorStep: String?,
            flags: Vercel.Flags?,
            functions: [String: Vercel.Functions]?,
            gitRepo: Vercel.GitRepo?,
            gitSource: Vercel.GitSource?,
            images: Vercel.Images?,
            initReadyAt: Double?,
            inspectorUrl: String?,
            integrations: Vercel.Integrations?,
            isFirstBranchDeployment: Bool?,
            isInstantStatic: Bool?,
            lambdas: [Vercel.Lambdas]?,
            manualProvisioning: Vercel.ManualProvisioning?,
            microfrontends: Vercel.Microfrontends2?,
            monorepoManager: String?,
            nodeVersion: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.NodeVersion?,
            oidcTokenClaims: Vercel.OidcTokenClaims?,
            oomReport: String?,
            originCacheRegion: String?,
            passiveConnectConfigurationId: String?,
            passiveRegions: [String]?,
            platform: Vercel.Platform?,
            prebuilt: Bool?,
            previewCommentsEnabled: Bool?,
            project: Vercel.Project5?,
            ready: Double?,
            readyStateReason: String?,
            readySubstate: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.ReadySubstate?,
            resourceConfig: Vercel.ResourceConfig?,
            routes: [Vercel.Routes2]?,
            seatBlock: Vercel.SeatBlock?,
            services: [Vercel.Services]?,
            softDeletedByRetention: Bool?,
            source: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Source?,
            target: VercelContracts6.V13.Deployments.Reply.Create.OutOfMemory.Target?,
            team: Vercel.Team2?,
            undeletedAt: Double?,
            userAliases: [String]?,
            userConfiguredDeploymentId: String?
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.build = build
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.creator = creator
            self.duration = duration
            self.env = env
            self.id = id
            self.isInConcurrentBuildsQueue = isInConcurrentBuildsQueue
            self.isInSystemBuildsQueue = isInSystemBuildsQueue
            self.meta = meta
            self.name = name
            self.ownerId = ownerId
            self.plan = plan
            self.projectId = projectId
            self.projectSettings = projectSettings
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.type = type
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasAssignedAt = aliasAssignedAt
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.alwaysRefuseToBuild = alwaysRefuseToBuild
            self.atproto = atproto
            self.attribution = attribution
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildArtifactUrls = buildArtifactUrls
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.builds = builds
            self.canceledAt = canceledAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.config = config
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.crons = crons
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.flags = flags
            self.functions = functions
            self.gitRepo = gitRepo
            self.gitSource = gitSource
            self.images = images
            self.initReadyAt = initReadyAt
            self.inspectorUrl = inspectorUrl
            self.integrations = integrations
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.isInstantStatic = isInstantStatic
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.microfrontends = microfrontends
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passiveRegions = passiveRegions
            self.platform = platform
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.resourceConfig = resourceConfig
            self.routes = routes
            self.seatBlock = seatBlock
            self.services = services
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
        }
    }
}
