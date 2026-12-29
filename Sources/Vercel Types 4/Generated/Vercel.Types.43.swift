import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    public enum GitSource: Hashable, Sendable, JSON.Coded {
        indirect case github(Vercel.GitSource.Github)
        indirect case github2(Vercel.GitSource.Github2)
        indirect case githubCustomHost(Vercel.GitSource.GithubCustomHost)
        indirect case githubCustomHost2(Vercel.GitSource.GithubCustomHost2)
        indirect case githubLimited(Vercel.GitSource.GithubLimited)
        indirect case githubLimited2(Vercel.GitSource.GithubLimited2)
        indirect case gitlab(Vercel.GitSource.Gitlab)
        indirect case bitbucket(Vercel.GitSource.Bitbucket)
        indirect case bitbucket2(Vercel.GitSource.Bitbucket2)
        indirect case vercel(Vercel.GitSource.VercelValue)
        indirect case cursorOrigin(Vercel.GitSource.CursorOrigin)
        indirect case entire(Vercel.GitSource.Entire)
        indirect case custom(Vercel.GitSource.Custom)
        indirect case github3(Vercel.GitSource.Github3)
        indirect case githubCustomHost3(Vercel.GitSource.GithubCustomHost3)
        indirect case githubLimited3(Vercel.GitSource.GithubLimited3)
        indirect case gitlab2(Vercel.GitSource.Gitlab2)
        indirect case bitbucket3(Vercel.GitSource.Bitbucket3)
        indirect case vercel2(Vercel.GitSource.Vercel2)
        indirect case cursorOrigin2(Vercel.GitSource.CursorOrigin2)
        indirect case entire2(Vercel.GitSource.Entire2)
        case other(JSON)
    }
}

extension Vercel.GitSource.Github.RepoId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitSource.Github.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Github {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.GitSource.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension Vercel.GitSource.Github2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Github2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension Vercel.GitSource.GithubCustomHost.RepoId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitSource.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.GithubCustomHost {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.GitSource.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension Vercel.GitSource.GithubCustomHost2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.GithubCustomHost2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension Vercel.GitSource.GithubLimited.RepoId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitSource.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.GithubLimited {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.GitSource.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension Vercel.GitSource.GithubLimited2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.GithubLimited2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension Vercel.GitSource.Gitlab.ProjectId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitSource.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Gitlab {
    public enum ProjectId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.GitSource.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.GitSource.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension Vercel.GitSource.Bitbucket2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Bitbucket2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension Vercel.GitSource.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension Vercel.GitSource.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension Vercel.GitSource.Entire.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension Vercel.GitSource.Custom.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Vercel.GitSource.Github3.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Github3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension Vercel.GitSource.GithubCustomHost3.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.GithubCustomHost3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension Vercel.GitSource.GithubLimited3.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.GithubLimited3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension Vercel.GitSource.Gitlab2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Gitlab2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.GitSource.Bitbucket3.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Bitbucket3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension Vercel.GitSource.Vercel2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Vercel2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension Vercel.GitSource.CursorOrigin2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.CursorOrigin2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension Vercel.GitSource.Entire2.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GitSource.Entire2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension Vercel.GitSource {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cursor-origin") {
                    do throws(JSON.Error) {
                        return .cursorOrigin2(try Vercel.GitSource.CursorOrigin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("entire") {
                    do throws(JSON.Error) {
                        return .entire2(try Vercel.GitSource.Entire2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    do throws(JSON.Error) {
                        return .githubCustomHost3(try Vercel.GitSource.GithubCustomHost3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .bitbucket3(try Vercel.GitSource.Bitbucket3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") {
                    do throws(JSON.Error) {
                        return .vercel2(try Vercel.GitSource.Vercel2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    do throws(JSON.Error) {
                        return .githubCustomHost2(try Vercel.GitSource.GithubCustomHost2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("custom") { return .custom(try Vercel.GitSource.Custom.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github3(try Vercel.GitSource.Github3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited3(try Vercel.GitSource.GithubLimited3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("gitlab") {
                    do throws(JSON.Error) {
                        return .gitlab2(try Vercel.GitSource.Gitlab2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github2(try Vercel.GitSource.Github2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") { return .githubCustomHost(try Vercel.GitSource.GithubCustomHost.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited2(try Vercel.GitSource.GithubLimited2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .bitbucket2(try Vercel.GitSource.Bitbucket2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try Vercel.GitSource.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") { return .github(try Vercel.GitSource.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") { return .githubLimited(try Vercel.GitSource.GithubLimited.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try Vercel.GitSource.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try Vercel.GitSource.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") { return .cursorOrigin(try Vercel.GitSource.CursorOrigin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("entire") { return .entire(try Vercel.GitSource.Entire.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try Vercel.GitSource.Github.coder.json(value)
                case .github2(let value): try Vercel.GitSource.Github2.coder.json(value)
                case .githubCustomHost(let value): try Vercel.GitSource.GithubCustomHost.coder.json(value)
                case .githubCustomHost2(let value): try Vercel.GitSource.GithubCustomHost2.coder.json(value)
                case .githubLimited(let value): try Vercel.GitSource.GithubLimited.coder.json(value)
                case .githubLimited2(let value): try Vercel.GitSource.GithubLimited2.coder.json(value)
                case .gitlab(let value): try Vercel.GitSource.Gitlab.coder.json(value)
                case .bitbucket(let value): try Vercel.GitSource.Bitbucket.coder.json(value)
                case .bitbucket2(let value): try Vercel.GitSource.Bitbucket2.coder.json(value)
                case .vercel(let value): try Vercel.GitSource.VercelValue.coder.json(value)
                case .cursorOrigin(let value): try Vercel.GitSource.CursorOrigin.coder.json(value)
                case .entire(let value): try Vercel.GitSource.Entire.coder.json(value)
                case .custom(let value): try Vercel.GitSource.Custom.coder.json(value)
                case .github3(let value): try Vercel.GitSource.Github3.coder.json(value)
                case .githubCustomHost3(let value): try Vercel.GitSource.GithubCustomHost3.coder.json(value)
                case .githubLimited3(let value): try Vercel.GitSource.GithubLimited3.coder.json(value)
                case .gitlab2(let value): try Vercel.GitSource.Gitlab2.coder.json(value)
                case .bitbucket3(let value): try Vercel.GitSource.Bitbucket3.coder.json(value)
                case .vercel2(let value): try Vercel.GitSource.Vercel2.coder.json(value)
                case .cursorOrigin2(let value): try Vercel.GitSource.CursorOrigin2.coder.json(value)
                case .entire2(let value): try Vercel.GitSource.Entire2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: Vercel.GitSource.Github.RepoId
        public let type: Vercel.GitSource.Github.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(repoId: Vercel.GitSource.Github.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .github
        }

        private init(repoId: Vercel.GitSource.Github.RepoId, type: Vercel.GitSource.Github.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.repoId = repoId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var repo: String
        public let type: Vercel.GitSource.Github2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(org: String, repo: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.org = org
            self.repo = repo
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .github
        }

        private init(org: String, repo: String, type: Vercel.GitSource.Github2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        public var host: String
        @Named("repoId")
        public var repoId: Vercel.GitSource.GithubCustomHost.RepoId
        public let type: Vercel.GitSource.GithubCustomHost.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(host: String, repoId: Vercel.GitSource.GithubCustomHost.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.host = host
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubCustomHost
        }

        private init(host: String, repoId: Vercel.GitSource.GithubCustomHost.RepoId, type: Vercel.GitSource.GithubCustomHost.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.host = host
            self.repoId = repoId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost2: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var org: String
        public var repo: String
        public let type: Vercel.GitSource.GithubCustomHost2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(host: String, org: String, repo: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.host = host
            self.org = org
            self.repo = repo
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubCustomHost
        }

        private init(host: String, org: String, repo: String, type: Vercel.GitSource.GithubCustomHost2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.host = host
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: Vercel.GitSource.GithubLimited.RepoId
        public let type: Vercel.GitSource.GithubLimited.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(repoId: Vercel.GitSource.GithubLimited.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubLimited
        }

        private init(repoId: Vercel.GitSource.GithubLimited.RepoId, type: Vercel.GitSource.GithubLimited.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.repoId = repoId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var repo: String
        public let type: Vercel.GitSource.GithubLimited2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(org: String, repo: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.org = org
            self.repo = repo
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubLimited
        }

        private init(org: String, repo: String, type: Vercel.GitSource.GithubLimited2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Vercel.GitSource.Gitlab.ProjectId
        public let type: Vercel.GitSource.Gitlab.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(projectId: Vercel.GitSource.Gitlab.ProjectId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.projectId = projectId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(projectId: Vercel.GitSource.Gitlab.ProjectId, type: Vercel.GitSource.Gitlab.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.projectId = projectId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("repoUuid")
        public var repoUuid: String
        public let type: Vercel.GitSource.Bitbucket.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?
        @Named("workspaceUuid")
        public var workspaceUuid: String?

        public init(repoUuid: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil, workspaceUuid: String? = nil) {
            self.repoUuid = repoUuid
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.workspaceUuid = workspaceUuid
            self.type = .bitbucket
        }

        private init(repoUuid: String, type: Vercel.GitSource.Bitbucket.TypeValue, prId: Double?, ref: String?, sha: String?, workspaceUuid: String?) {
            self.repoUuid = repoUuid
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var slug: String
        public let type: Vercel.GitSource.Bitbucket2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(owner: String, slug: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.owner = owner
            self.slug = slug
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .bitbucket
        }

        private init(owner: String, slug: String, type: Vercel.GitSource.Bitbucket2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.owner = owner
            self.slug = slug
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: Vercel.GitSource.VercelValue.TypeValue
        @Named("commitMetadata")
        public var commitMetadata: Vercel.CommitMetadata?
        public var org: String?
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var repo: String?
        @Named("repoPushedAt")
        public var repoPushedAt: Double?

        public init(
            repoId: String,
            sha: String,
            commitMetadata: Vercel.CommitMetadata? = nil,
            org: String? = nil,
            prId: Double? = nil,
            ref: String? = nil,
            repo: String? = nil,
            repoPushedAt: Double? = nil
        ) {
            self.repoId = repoId
            self.sha = sha
            self.commitMetadata = commitMetadata
            self.org = org
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.repoPushedAt = repoPushedAt
            self.type = .vercel
        }

        private init(
            repoId: String,
            sha: String,
            type: Vercel.GitSource.VercelValue.TypeValue,
            commitMetadata: Vercel.CommitMetadata?,
            org: String?,
            prId: Double?,
            ref: String?,
            repo: String?,
            repoPushedAt: Double?
        ) {
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.commitMetadata = commitMetadata
            self.org = org
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.repoPushedAt = repoPushedAt
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.GitSource.CursorOrigin.TypeValue
        public var owner: String?
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var repo: String?
        public var sha: String?

        public init(repoId: String, owner: String? = nil, prId: Double? = nil, ref: String? = nil, repo: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.owner = owner
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .cursorOrigin
        }

        private init(repoId: String, type: Vercel.GitSource.CursorOrigin.TypeValue, owner: String?, prId: Double?, ref: String?, repo: String?, sha: String?) {
            self.repoId = repoId
            self.type = type
            self.owner = owner
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public let type: Vercel.GitSource.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var owner: String?
        public var path: String?
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var repo: String?
        public var sha: String?

        public init(
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            entireCloneUrl: String? = nil,
            owner: String? = nil,
            path: String? = nil,
            prId: Double? = nil,
            ref: String? = nil,
            repo: String? = nil,
            sha: String? = nil
        ) {
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.owner = owner
            self.path = path
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .entire
        }

        private init(
            repoId: String,
            type: Vercel.GitSource.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            entireCloneUrl: String?,
            owner: String?,
            path: String?,
            prId: Double?,
            ref: String?,
            repo: String?,
            sha: String?
        ) {
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.owner = owner
            self.path = path
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("gitUrl")
        public var gitUrl: String
        public var ref: String
        public var sha: String
        public let type: Vercel.GitSource.Custom.TypeValue

        public init(gitUrl: String, ref: String, sha: String) {
            self.gitUrl = gitUrl
            self.ref = ref
            self.sha = sha
            self.type = .custom
        }

        private init(gitUrl: String, ref: String, sha: String, type: Vercel.GitSource.Custom.TypeValue) {
            self.gitUrl = gitUrl
            self.ref = ref
            self.sha = sha
            self.type = type
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: Vercel.GitSource.Github3.TypeValue
        public var org: String?
        public var repo: String?

        public init(ref: String, repoId: Double, sha: String, org: String? = nil, repo: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.org = org
            self.repo = repo
            self.type = .github
        }

        private init(ref: String, repoId: Double, sha: String, type: Vercel.GitSource.Github3.TypeValue, org: String?, repo: String?) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost3: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: Vercel.GitSource.GithubCustomHost3.TypeValue
        public var org: String?
        public var repo: String?

        public init(host: String, ref: String, repoId: Double, sha: String, org: String? = nil, repo: String? = nil) {
            self.host = host
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.org = org
            self.repo = repo
            self.type = .githubCustomHost
        }

        private init(host: String, ref: String, repoId: Double, sha: String, type: Vercel.GitSource.GithubCustomHost3.TypeValue, org: String?, repo: String?) {
            self.host = host
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: Vercel.GitSource.GithubLimited3.TypeValue
        public var org: String?
        public var repo: String?

        public init(ref: String, repoId: Double, sha: String, org: String? = nil, repo: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.org = org
            self.repo = repo
            self.type = .githubLimited
        }

        private init(ref: String, repoId: Double, sha: String, type: Vercel.GitSource.GithubLimited3.TypeValue, org: String?, repo: String?) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab2: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Double
        public var ref: String
        public var sha: String
        public let type: Vercel.GitSource.Gitlab2.TypeValue

        public init(projectId: Double, ref: String, sha: String) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(projectId: Double, ref: String, sha: String, type: Vercel.GitSource.Gitlab2.TypeValue) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = type
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoUuid")
        public var repoUuid: String
        public var sha: String
        public let type: Vercel.GitSource.Bitbucket3.TypeValue
        @Named("workspaceUuid")
        public var workspaceUuid: String
        public var owner: String?
        public var slug: String?

        public init(ref: String, repoUuid: String, sha: String, workspaceUuid: String, owner: String? = nil, slug: String? = nil) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.sha = sha
            self.workspaceUuid = workspaceUuid
            self.owner = owner
            self.slug = slug
            self.type = .bitbucket
        }

        private init(ref: String, repoUuid: String, sha: String, type: Vercel.GitSource.Bitbucket3.TypeValue, workspaceUuid: String, owner: String?, slug: String?) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.sha = sha
            self.type = type
            self.workspaceUuid = workspaceUuid
            self.owner = owner
            self.slug = slug
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vercel2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public var sha: String
        public let type: Vercel.GitSource.Vercel2.TypeValue
        @Named("commitMetadata")
        public var commitMetadata: Vercel.CommitMetadata?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPushedAt")
        public var repoPushedAt: Double?

        public init(org: String, ref: String, repo: String, sha: String, commitMetadata: Vercel.CommitMetadata? = nil, repoId: String? = nil, repoPushedAt: Double? = nil) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.commitMetadata = commitMetadata
            self.repoId = repoId
            self.repoPushedAt = repoPushedAt
            self.type = .vercel
        }

        private init(org: String, ref: String, repo: String, sha: String, type: Vercel.GitSource.Vercel2.TypeValue, commitMetadata: Vercel.CommitMetadata?, repoId: String?, repoPushedAt: Double?) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = type
            self.commitMetadata = commitMetadata
            self.repoId = repoId
            self.repoPushedAt = repoPushedAt
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: Vercel.GitSource.CursorOrigin2.TypeValue

        public init(owner: String, ref: String, repo: String, repoId: String, sha: String) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = .cursorOrigin
        }

        private init(owner: String, ref: String, repo: String, repoId: String, sha: String, type: Vercel.GitSource.CursorOrigin2.TypeValue) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = type
        }
    }
}

extension Vercel.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: Vercel.GitSource.Entire2.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var path: String?

        public init(owner: String, ref: String, repo: String, repoId: String, sha: String, apiBaseUrl: String? = nil, cloneUrl: String? = nil, entireCloneUrl: String? = nil, path: String? = nil) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.type = .entire
        }

        private init(
            owner: String,
            ref: String,
            repo: String,
            repoId: String,
            sha: String,
            type: Vercel.GitSource.Entire2.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            entireCloneUrl: String?,
            path: String?
        ) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.path = path
        }
    }
}
