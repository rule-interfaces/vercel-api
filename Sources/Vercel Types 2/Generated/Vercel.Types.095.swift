import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next5: Hashable, Sendable, JSON.Coded {
        @Named("gitProvider")
        public var gitProvider: Vercel.Next5.GitProvider
        @Named("gitRepoId")
        public var gitRepoId: String
        @Named("gitRepositoryName")
        public var gitRepositoryName: String

        public init(gitProvider: Vercel.Next5.GitProvider, gitRepoId: String, gitRepositoryName: String) {
            self.gitProvider = gitProvider
            self.gitRepoId = gitRepoId
            self.gitRepositoryName = gitRepositoryName
        }
    }
}

extension Vercel.Next5.GitProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "cursor-origin": .cursorOrigin
            case "entire": .entire
            case "github": .github
            case "github-custom-host": .githubCustomHost
            case "github-limited": .githubLimited
            case "gitlab": .gitlab
            case "v0": .v0
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .cursorOrigin: "cursor-origin"
        case .entire: "entire"
        case .github: "github"
        case .githubCustomHost: "github-custom-host"
        case .githubLimited: "github-limited"
        case .gitlab: "gitlab"
        case .v0: "v0"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension Vercel.Next5 {
    public enum GitProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case cursorOrigin
        case entire
        case github
        case githubCustomHost
        case githubLimited
        case gitlab
        case v0
        case vercel
        case other(String)
    }
}
