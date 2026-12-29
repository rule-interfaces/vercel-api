import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum GitRepo: Hashable, Sendable, JSON.Coded {
        indirect case gitlab(Vercel.GitRepo.Gitlab)
        indirect case github(Vercel.GitRepo.Github)
        indirect case bitbucket(Vercel.GitRepo.Bitbucket)
        indirect case vercel(Vercel.GitRepo.VercelValue)
        indirect case cursorOrigin(Vercel.GitRepo.CursorOrigin)
        indirect case entire(Vercel.GitRepo.Entire)
        case other(JSON)
    }
}

extension Vercel.GitRepo.Gitlab.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.GitRepo.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitRepo.Gitlab {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.GitRepo.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.GitRepo.Github.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.GitRepo.Github.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitRepo.Github {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.GitRepo.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension Vercel.GitRepo.Bitbucket.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.GitRepo.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitRepo.Bitbucket {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.GitRepo.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension Vercel.GitRepo.VercelValue.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.GitRepo.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitRepo.VercelValue {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.GitRepo.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension Vercel.GitRepo.CursorOrigin.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.GitRepo.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitRepo.CursorOrigin {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.GitRepo.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension Vercel.GitRepo.Entire.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.GitRepo.Entire.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitRepo.Entire {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.GitRepo.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension Vercel.GitRepo {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("github") { return .github(try Vercel.GitRepo.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try Vercel.GitRepo.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try Vercel.GitRepo.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") { return .cursorOrigin(try Vercel.GitRepo.CursorOrigin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("entire") { return .entire(try Vercel.GitRepo.Entire.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try Vercel.GitRepo.VercelValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .gitlab(let value): try Vercel.GitRepo.Gitlab.coder.json(value)
                case .github(let value): try Vercel.GitRepo.Github.coder.json(value)
                case .bitbucket(let value): try Vercel.GitRepo.Bitbucket.coder.json(value)
                case .vercel(let value): try Vercel.GitRepo.VercelValue.coder.json(value)
                case .cursorOrigin(let value): try Vercel.GitRepo.CursorOrigin.coder.json(value)
                case .entire(let value): try Vercel.GitRepo.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var namespace: String
        @Named("ownerType")
        public var ownerType: Vercel.GitRepo.Gitlab.OwnerType
        public var path: String
        public var `private`: Bool
        @Named("projectId")
        public var projectId: Double
        public let type: Vercel.GitRepo.Gitlab.TypeValue
        public var url: String

        public init(defaultBranch: String, name: String, namespace: String, ownerType: Vercel.GitRepo.Gitlab.OwnerType, path: String, private: Bool, projectId: Double, url: String) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.namespace = namespace
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.projectId = projectId
            self.url = url
            self.type = .gitlab
        }

        private init(
            defaultBranch: String,
            name: String,
            namespace: String,
            ownerType: Vercel.GitRepo.Gitlab.OwnerType,
            path: String,
            private: Bool,
            projectId: Double,
            type: Vercel.GitRepo.Gitlab.TypeValue,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.namespace = namespace
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.projectId = projectId
            self.type = type
            self.url = url
        }
    }
}

extension Vercel.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var org: String
        @Named("ownerType")
        public var ownerType: Vercel.GitRepo.Github.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        @Named("repoId")
        public var repoId: Double
        @Named("repoOwnerId")
        public var repoOwnerId: Double
        public let type: Vercel.GitRepo.Github.TypeValue

        public init(defaultBranch: String, name: String, org: String, ownerType: Vercel.GitRepo.Github.OwnerType, path: String, private: Bool, repo: String, repoId: Double, repoOwnerId: Double) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.type = .github
        }

        private init(
            defaultBranch: String,
            name: String,
            org: String,
            ownerType: Vercel.GitRepo.Github.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: Double,
            repoOwnerId: Double,
            type: Vercel.GitRepo.Github.TypeValue
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.type = type
        }
    }
}

extension Vercel.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var owner: String
        @Named("ownerType")
        public var ownerType: Vercel.GitRepo.Bitbucket.OwnerType
        public var path: String
        public var `private`: Bool
        @Named("repoUuid")
        public var repoUuid: String
        public var slug: String
        public let type: Vercel.GitRepo.Bitbucket.TypeValue
        @Named("workspaceUuid")
        public var workspaceUuid: String

        public init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: Vercel.GitRepo.Bitbucket.OwnerType,
            path: String,
            private: Bool,
            repoUuid: String,
            slug: String,
            workspaceUuid: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repoUuid = repoUuid
            self.slug = slug
            self.workspaceUuid = workspaceUuid
            self.type = .bitbucket
        }

        private init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: Vercel.GitRepo.Bitbucket.OwnerType,
            path: String,
            private: Bool,
            repoUuid: String,
            slug: String,
            type: Vercel.GitRepo.Bitbucket.TypeValue,
            workspaceUuid: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repoUuid = repoUuid
            self.slug = slug
            self.type = type
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension Vercel.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var org: String
        @Named("ownerType")
        public var ownerType: Vercel.GitRepo.VercelValue.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        public let type: Vercel.GitRepo.VercelValue.TypeValue

        public init(defaultBranch: String, name: String, org: String, ownerType: Vercel.GitRepo.VercelValue.OwnerType, path: String, private: Bool, repo: String) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.type = .vercel
        }

        private init(
            defaultBranch: String,
            name: String,
            org: String,
            ownerType: Vercel.GitRepo.VercelValue.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            type: Vercel.GitRepo.VercelValue.TypeValue
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.type = type
        }
    }
}

extension Vercel.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var owner: String
        @Named("ownerType")
        public var ownerType: Vercel.GitRepo.CursorOrigin.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.GitRepo.CursorOrigin.TypeValue

        public init(defaultBranch: String, name: String, owner: String, ownerType: Vercel.GitRepo.CursorOrigin.OwnerType, path: String, private: Bool, repo: String, repoId: String) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.type = .cursorOrigin
        }

        private init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: Vercel.GitRepo.CursorOrigin.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String,
            type: Vercel.GitRepo.CursorOrigin.TypeValue
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.type = type
        }
    }
}

extension Vercel.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var owner: String
        @Named("ownerType")
        public var ownerType: Vercel.GitRepo.Entire.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.GitRepo.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?

        public init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: Vercel.GitRepo.Entire.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            entireCloneUrl: String? = nil
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.type = .entire
        }

        private init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: Vercel.GitRepo.Entire.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String,
            type: Vercel.GitRepo.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            entireCloneUrl: String?
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
        }
    }
}
