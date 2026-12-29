import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanaryDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: Vercel.CanaryDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: Vercel.CanaryDeployment.Source?
        public var target: Vercel.CanaryDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: Vercel.CanaryDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: Vercel.CanaryDeployment.Source? = nil,
            target: Vercel.CanaryDeployment.Target? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.readyState = readyState
            self.url = url
            self.readyStateAt = readyStateAt
            self.source = source
            self.target = target
        }
    }
}

extension Vercel.CanaryDeployment.ReadyState {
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

extension Vercel.CanaryDeployment.Source {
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

extension Vercel.CanaryDeployment.Target {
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

extension Vercel.CanaryDeployment {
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

extension Vercel.CanaryDeployment {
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

extension Vercel.CanaryDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}
