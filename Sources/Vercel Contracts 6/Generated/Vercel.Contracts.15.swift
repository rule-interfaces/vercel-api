import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func create(teamId: String, _ request: VercelContracts6.V1.Teams.Request.Request.Create) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Request.Reply.Create
            func get(teamId: String, userId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Request.Reply.Get
        }
    }
}

extension VercelContracts6.V1.Teams.Request: HTTP.Interface {}

extension VercelContracts6.V1.Teams.Request.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "request"
        HTTP.Body.json(VercelContracts6.V1.Teams.Request.Request.Create.self)
    }
}

extension VercelContracts6.V1.Teams.Request.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "request"
        \.userId
    }
}

extension VercelContracts6.V1.Teams.Request {
    public enum Request {}
}

extension VercelContracts6.V1.Teams.Request.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("joinedFrom")
        public var joinedFrom: VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom

        public init(joinedFrom: VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom) {
            self.joinedFrom = joinedFrom
        }
    }
}

extension VercelContracts6.V1.Teams.Request {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.Request.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var confirmed: Bool
        @Named("teamName")
        public var teamName: String
        @Named("teamSlug")
        public var teamSlug: String
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var bitbucket: VercelContracts6.V1.Teams.Request.Reply.Create.Bitbucket?
        public var github: VercelContracts6.V1.Teams.Request.Reply.Create.Github?
        public var gitlab: VercelContracts6.V1.Teams.Request.Reply.Create.Gitlab?
        @Named("joinedFrom")
        public var joinedFrom: VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom?

        public init(
            confirmed: Bool,
            teamName: String,
            teamSlug: String,
            accessRequestedAt: Double? = nil,
            bitbucket: VercelContracts6.V1.Teams.Request.Reply.Create.Bitbucket? = nil,
            github: VercelContracts6.V1.Teams.Request.Reply.Create.Github? = nil,
            gitlab: VercelContracts6.V1.Teams.Request.Reply.Create.Gitlab? = nil,
            joinedFrom: VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom? = nil
        ) {
            self.confirmed = confirmed
            self.teamName = teamName
            self.teamSlug = teamSlug
            self.accessRequestedAt = accessRequestedAt
            self.bitbucket = bitbucket
            self.github = github
            self.gitlab = gitlab
            self.joinedFrom = joinedFrom
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double
        public var confirmed: Bool
        @Named("joinedFrom")
        public var joinedFrom: VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom
        @Named("teamName")
        public var teamName: String
        @Named("teamSlug")
        public var teamSlug: String
        public var bitbucket: VercelContracts6.V1.Teams.Request.Reply.Get.Bitbucket?
        public var github: VercelContracts6.V1.Teams.Request.Reply.Get.Github?
        public var gitlab: VercelContracts6.V1.Teams.Request.Reply.Get.Gitlab?

        public init(
            accessRequestedAt: Double,
            confirmed: Bool,
            joinedFrom: VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom,
            teamName: String,
            teamSlug: String,
            bitbucket: VercelContracts6.V1.Teams.Request.Reply.Get.Bitbucket? = nil,
            github: VercelContracts6.V1.Teams.Request.Reply.Get.Github? = nil,
            gitlab: VercelContracts6.V1.Teams.Request.Reply.Get.Gitlab? = nil
        ) {
            self.accessRequestedAt = accessRequestedAt
            self.confirmed = confirmed
            self.joinedFrom = joinedFrom
            self.teamName = teamName
            self.teamSlug = teamSlug
            self.bitbucket = bitbucket
            self.github = github
            self.gitlab = gitlab
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "import": .`import`
            case "teams": .teams
            case "github": .github
            case "gitlab": .gitlab
            case "bitbucket": .bitbucket
            case "feedback": .feedback
            case "organization-teams": .organizationTeams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`import`: "import"
        case .teams: "teams"
        case .github: "github"
        case .gitlab: "gitlab"
        case .bitbucket: "bitbucket"
        case .feedback: "feedback"
        case .organizationTeams: "organization-teams"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom.GitUserId {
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

extension VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `import`
        case teams
        case github
        case gitlab
        case bitbucket
        case feedback
        case organizationTeams
        case other(String)
    }
}

extension VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Teams.Request.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPath")
        public var repoPath: String?
        @Named("gitUserId")
        public var gitUserId: VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom.GitUserId?
        @Named("gitUserLogin")
        public var gitUserLogin: String?

        public init(
            origin: VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom.Origin,
            commitId: String? = nil,
            repoId: String? = nil,
            repoPath: String? = nil,
            gitUserId: VercelContracts6.V1.Teams.Request.Request.Create.JoinedFrom.GitUserId? = nil,
            gitUserLogin: String? = nil
        ) {
            self.origin = origin
            self.commitId = commitId
            self.repoId = repoId
            self.repoPath = repoPath
            self.gitUserId = gitUserId
            self.gitUserLogin = gitUserLogin
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom.GitUserId {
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

extension VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-update": .accountUpdate
            case "bitbucket": .bitbucket
            case "dsync": .dsync
            case "feedback": .feedback
            case "github": .github
            case "gitlab": .gitlab
            case "import": .`import`
            case "link": .link
            case "mail": .mail
            case "nsnb-auto-approve": .nsnbAutoApprove
            case "nsnb-hobby-upgrade": .nsnbHobbyUpgrade
            case "nsnb-invite": .nsnbInvite
            case "nsnb-redeploy": .nsnbRedeploy
            case "nsnb-redeploy-attribution-card": .nsnbRedeployAttributionCard
            case "nsnb-request-access": .nsnbRequestAccess
            case "nsnb-viewer-upgrade": .nsnbViewerUpgrade
            case "org-admin-sync": .orgAdminSync
            case "organization-teams": .organizationTeams
            case "saml": .saml
            case "teams": .teams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountUpdate: "account-update"
        case .bitbucket: "bitbucket"
        case .dsync: "dsync"
        case .feedback: "feedback"
        case .github: "github"
        case .gitlab: "gitlab"
        case .`import`: "import"
        case .link: "link"
        case .mail: "mail"
        case .nsnbAutoApprove: "nsnb-auto-approve"
        case .nsnbHobbyUpgrade: "nsnb-hobby-upgrade"
        case .nsnbInvite: "nsnb-invite"
        case .nsnbRedeploy: "nsnb-redeploy"
        case .nsnbRedeployAttributionCard: "nsnb-redeploy-attribution-card"
        case .nsnbRequestAccess: "nsnb-request-access"
        case .nsnbViewerUpgrade: "nsnb-viewer-upgrade"
        case .orgAdminSync: "org-admin-sync"
        case .organizationTeams: "organization-teams"
        case .saml: "saml"
        case .teams: "teams"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountUpdate
        case bitbucket
        case dsync
        case feedback
        case github
        case gitlab
        case `import`
        case link
        case mail
        case nsnbAutoApprove
        case nsnbHobbyUpgrade
        case nsnbInvite
        case nsnbRedeploy
        case nsnbRedeployAttributionCard
        case nsnbRequestAccess
        case nsnbViewerUpgrade
        case orgAdminSync
        case organizationTeams
        case saml
        case teams
        case other(String)
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("dsyncConnectedAt")
        public var dsyncConnectedAt: Double?
        @Named("dsyncUserId")
        public var dsyncUserId: String?
        @Named("gitUserId")
        public var gitUserId: VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom.GitUserId?
        @Named("gitUserLogin")
        public var gitUserLogin: String?
        @Named("idpUserId")
        public var idpUserId: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPath")
        public var repoPath: String?
        @Named("ssoConnectedAt")
        public var ssoConnectedAt: Double?
        @Named("ssoIdFingerprint")
        public var ssoIdFingerprint: String?
        @Named("ssoUserId")
        public var ssoUserId: String?

        public init(
            origin: VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom.Origin,
            commitId: String? = nil,
            dsyncConnectedAt: Double? = nil,
            dsyncUserId: String? = nil,
            gitUserId: VercelContracts6.V1.Teams.Request.Reply.Create.JoinedFrom.GitUserId? = nil,
            gitUserLogin: String? = nil,
            idpUserId: String? = nil,
            repoId: String? = nil,
            repoPath: String? = nil,
            ssoConnectedAt: Double? = nil,
            ssoIdFingerprint: String? = nil,
            ssoUserId: String? = nil
        ) {
            self.origin = origin
            self.commitId = commitId
            self.dsyncConnectedAt = dsyncConnectedAt
            self.dsyncUserId = dsyncUserId
            self.gitUserId = gitUserId
            self.gitUserLogin = gitUserLogin
            self.idpUserId = idpUserId
            self.repoId = repoId
            self.repoPath = repoPath
            self.ssoConnectedAt = ssoConnectedAt
            self.ssoIdFingerprint = ssoIdFingerprint
            self.ssoUserId = ssoUserId
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom.GitUserId {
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

extension VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-update": .accountUpdate
            case "bitbucket": .bitbucket
            case "dsync": .dsync
            case "feedback": .feedback
            case "github": .github
            case "gitlab": .gitlab
            case "import": .`import`
            case "link": .link
            case "mail": .mail
            case "nsnb-auto-approve": .nsnbAutoApprove
            case "nsnb-hobby-upgrade": .nsnbHobbyUpgrade
            case "nsnb-invite": .nsnbInvite
            case "nsnb-redeploy": .nsnbRedeploy
            case "nsnb-redeploy-attribution-card": .nsnbRedeployAttributionCard
            case "nsnb-request-access": .nsnbRequestAccess
            case "nsnb-viewer-upgrade": .nsnbViewerUpgrade
            case "org-admin-sync": .orgAdminSync
            case "organization-teams": .organizationTeams
            case "saml": .saml
            case "teams": .teams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountUpdate: "account-update"
        case .bitbucket: "bitbucket"
        case .dsync: "dsync"
        case .feedback: "feedback"
        case .github: "github"
        case .gitlab: "gitlab"
        case .`import`: "import"
        case .link: "link"
        case .mail: "mail"
        case .nsnbAutoApprove: "nsnb-auto-approve"
        case .nsnbHobbyUpgrade: "nsnb-hobby-upgrade"
        case .nsnbInvite: "nsnb-invite"
        case .nsnbRedeploy: "nsnb-redeploy"
        case .nsnbRedeployAttributionCard: "nsnb-redeploy-attribution-card"
        case .nsnbRequestAccess: "nsnb-request-access"
        case .nsnbViewerUpgrade: "nsnb-viewer-upgrade"
        case .orgAdminSync: "org-admin-sync"
        case .organizationTeams: "organization-teams"
        case .saml: "saml"
        case .teams: "teams"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountUpdate
        case bitbucket
        case dsync
        case feedback
        case github
        case gitlab
        case `import`
        case link
        case mail
        case nsnbAutoApprove
        case nsnbHobbyUpgrade
        case nsnbInvite
        case nsnbRedeploy
        case nsnbRedeployAttributionCard
        case nsnbRequestAccess
        case nsnbViewerUpgrade
        case orgAdminSync
        case organizationTeams
        case saml
        case teams
        case other(String)
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts6.V1.Teams.Request.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("dsyncConnectedAt")
        public var dsyncConnectedAt: Double?
        @Named("dsyncUserId")
        public var dsyncUserId: String?
        @Named("gitUserId")
        public var gitUserId: VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom.GitUserId?
        @Named("gitUserLogin")
        public var gitUserLogin: String?
        @Named("idpUserId")
        public var idpUserId: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPath")
        public var repoPath: String?
        @Named("ssoConnectedAt")
        public var ssoConnectedAt: Double?
        @Named("ssoIdFingerprint")
        public var ssoIdFingerprint: String?
        @Named("ssoUserId")
        public var ssoUserId: String?

        public init(
            origin: VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom.Origin,
            commitId: String? = nil,
            dsyncConnectedAt: Double? = nil,
            dsyncUserId: String? = nil,
            gitUserId: VercelContracts6.V1.Teams.Request.Reply.Get.JoinedFrom.GitUserId? = nil,
            gitUserLogin: String? = nil,
            idpUserId: String? = nil,
            repoId: String? = nil,
            repoPath: String? = nil,
            ssoConnectedAt: Double? = nil,
            ssoIdFingerprint: String? = nil,
            ssoUserId: String? = nil
        ) {
            self.origin = origin
            self.commitId = commitId
            self.dsyncConnectedAt = dsyncConnectedAt
            self.dsyncUserId = dsyncUserId
            self.gitUserId = gitUserId
            self.gitUserLogin = gitUserLogin
            self.idpUserId = idpUserId
            self.repoId = repoId
            self.repoPath = repoPath
            self.ssoConnectedAt = ssoConnectedAt
            self.ssoIdFingerprint = ssoIdFingerprint
            self.ssoUserId = ssoUserId
        }
    }
}
