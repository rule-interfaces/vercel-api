import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: Vercel.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("dsyncConnectedAt")
        public var dsyncConnectedAt: Double?
        @Named("dsyncUserId")
        public var dsyncUserId: String?
        @Named("gitUserId")
        public var gitUserId: Vercel.JoinedFrom.GitUserId?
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
            origin: Vercel.JoinedFrom.Origin,
            commitId: String? = nil,
            dsyncConnectedAt: Double? = nil,
            dsyncUserId: String? = nil,
            gitUserId: Vercel.JoinedFrom.GitUserId? = nil,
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

extension Vercel.JoinedFrom.GitUserId {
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

extension Vercel.JoinedFrom.Origin {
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

extension Vercel.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.JoinedFrom {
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
