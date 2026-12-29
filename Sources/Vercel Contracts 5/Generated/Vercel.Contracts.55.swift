public import Coder
import Coder_Macros
public import Domain
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_Domain
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var featureFlags: VercelContracts5.V2.Teams.FeatureFlags { get }
            func invite(
                teamId: String,
                _ query: VercelContracts5.V2.Teams.Request.InviteQuery,
                _ request: [VercelContracts5.V2.Teams.Request.InviteBody]
            ) async throws(Vercel.Failure) -> Vercel.InvitedTeamMember
            func get(teamId: String, _ query: VercelContracts5.V2.Teams.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Team
            func update(teamId: String, _ query: VercelContracts5.V2.Teams.Request.UpdateQuery, _ request: VercelContracts5.V2.Teams.Request.Update) async throws(Vercel.Failure) -> Vercel.Team
            func list(_ query: VercelContracts5.V2.Teams.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Teams.Reply.List
        }
    }
}

extension VercelContracts5.V2.Teams: HTTP.Interface {}

extension VercelContracts5.V2.Teams.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/teams"
        \.teamId
        "members"
        HTTP.Query.form(VercelContracts5.V2.Teams.Request.InviteQuery.self)
        HTTP.Body.json([VercelContracts5.V2.Teams.Request.InviteBody].self)
    }
}

extension VercelContracts5.V2.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
        \.teamId
        HTTP.Query.form(VercelContracts5.V2.Teams.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Teams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/teams"
        \.teamId
        HTTP.Query.form(VercelContracts5.V2.Teams.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Teams.Request.Update.self)
    }
}

extension VercelContracts5.V2.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
        HTTP.Query.form(VercelContracts5.V2.Teams.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Teams {
    public enum Request {}
}

extension VercelContracts5.V2.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InviteQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteBody: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var role: VercelContracts5.V2.Teams.Request.InviteBody.Role?
        public var projects: [VercelContracts5.V2.Teams.Request.InviteBody.Projects]?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            role: VercelContracts5.V2.Teams.Request.InviteBody.Role? = nil,
            projects: [VercelContracts5.V2.Teams.Request.InviteBody.Projects]? = nil
        ) {
            self.email = email
            self.role = role
            self.projects = projects
        }
    }
}

extension VercelContracts5.V2.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var avatar: String?
        public var description: String?
        @Named("emailDomain")
        public var emailDomain: String?
        public var name: String?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: Coder::Coder.Text<Domain::Domain>?
        @Named("regenerateInviteCode")
        public var regenerateInviteCode: Bool?
        public var saml: VercelContracts5.V2.Teams.Request.Update.Saml?
        public var slug: String?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: String?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: String?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: String?
        @Named("disjunctiveProductionSecretPolicy")
        public var disjunctiveProductionSecretPolicy: String?
        @Named("remoteCaching")
        public var remoteCaching: Vercel.CodeChannels?
        @Named("hideIpAddresses")
        public var hideIpAddresses: Bool?
        @Named("hideIpAddressesInLogDrains")
        public var hideIpAddressesInLogDrains: Bool?
        @Named("dpAccessRequestsMode")
        public var dpAccessRequestsMode: VercelContracts5.V2.Teams.Request.Update.DpAccessRequestsMode?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("defaultDeploymentProtection")
        public var defaultDeploymentProtection: VercelContracts5.V2.Teams.Request.Update.DefaultDeploymentProtection?
        @Named("defaultPassport")
        public var defaultPassport: Vercel.Passport2?
        @Named("defaultExpirationSettings")
        public var defaultExpirationSettings: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings?
        @Named("deploymentPolicy")
        public var deploymentPolicy: Vercel.DeploymentPolicy2?
        @Named("strictDeploymentProtectionSettings")
        public var strictDeploymentProtectionSettings: Vercel.RefreshTokens?
        @Named("strictShareableLinks")
        public var strictShareableLinks: Vercel.RefreshTokens?
        @Named("strictPasswordProtectionSettings")
        public var strictPasswordProtectionSettings: Vercel.RefreshTokens?
        @Named("strictConnectors")
        public var strictConnectors: Vercel.RefreshTokens?
        @Named("nsnbConfig")
        public var nsnbConfig: VercelContracts5.V2.Teams.Request.Update.NsnbConfig?
        @Named("defaultProjectJobs")
        public var defaultProjectJobs: VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts5.V2.Teams.Request.Update.ResourceConfig?

        public init(
            avatar: String? = nil,
            description: String? = nil,
            emailDomain: String? = nil,
            name: String? = nil,
            previewDeploymentSuffix: Coder::Coder.Text<Domain::Domain>? = nil,
            regenerateInviteCode: Bool? = nil,
            saml: VercelContracts5.V2.Teams.Request.Update.Saml? = nil,
            slug: String? = nil,
            enablePreviewFeedback: String? = nil,
            enableProductionFeedback: String? = nil,
            sensitiveEnvironmentVariablePolicy: String? = nil,
            disjunctiveProductionSecretPolicy: String? = nil,
            remoteCaching: Vercel.CodeChannels? = nil,
            hideIpAddresses: Bool? = nil,
            hideIpAddressesInLogDrains: Bool? = nil,
            dpAccessRequestsMode: VercelContracts5.V2.Teams.Request.Update.DpAccessRequestsMode? = nil,
            requireVerifiedCommits: Bool? = nil,
            disableRepositoryDispatchEvents: Bool? = nil,
            defaultDeploymentProtection: VercelContracts5.V2.Teams.Request.Update.DefaultDeploymentProtection? = nil,
            defaultPassport: Vercel.Passport2? = nil,
            defaultExpirationSettings: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings? = nil,
            deploymentPolicy: Vercel.DeploymentPolicy2? = nil,
            strictDeploymentProtectionSettings: Vercel.RefreshTokens? = nil,
            strictShareableLinks: Vercel.RefreshTokens? = nil,
            strictPasswordProtectionSettings: Vercel.RefreshTokens? = nil,
            strictConnectors: Vercel.RefreshTokens? = nil,
            nsnbConfig: VercelContracts5.V2.Teams.Request.Update.NsnbConfig? = nil,
            defaultProjectJobs: VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs? = nil,
            resourceConfig: VercelContracts5.V2.Teams.Request.Update.ResourceConfig? = nil
        ) {
            self.avatar = avatar
            self.description = description
            self.emailDomain = emailDomain
            self.name = name
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.regenerateInviteCode = regenerateInviteCode
            self.saml = saml
            self.slug = slug
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.sensitiveEnvironmentVariablePolicy = sensitiveEnvironmentVariablePolicy
            self.disjunctiveProductionSecretPolicy = disjunctiveProductionSecretPolicy
            self.remoteCaching = remoteCaching
            self.hideIpAddresses = hideIpAddresses
            self.hideIpAddressesInLogDrains = hideIpAddressesInLogDrains
            self.dpAccessRequestsMode = dpAccessRequestsMode
            self.requireVerifiedCommits = requireVerifiedCommits
            self.disableRepositoryDispatchEvents = disableRepositoryDispatchEvents
            self.defaultDeploymentProtection = defaultDeploymentProtection
            self.defaultPassport = defaultPassport
            self.defaultExpirationSettings = defaultExpirationSettings
            self.deploymentPolicy = deploymentPolicy
            self.strictDeploymentProtectionSettings = strictDeploymentProtectionSettings
            self.strictShareableLinks = strictShareableLinks
            self.strictPasswordProtectionSettings = strictPasswordProtectionSettings
            self.strictConnectors = strictConnectors
            self.nsnbConfig = nsnbConfig
            self.defaultProjectJobs = defaultProjectJobs
            self.resourceConfig = resourceConfig
        }
    }
}

extension VercelContracts5.V2.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: Double?
        public var until: Double?

        public init(limit: Double? = nil, since: Double? = nil, until: Double? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
        }
    }
}

extension VercelContracts5.V2.Teams {
    public enum Reply {}
}

extension VercelContracts5.V2.Teams.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V2.Teams.Reply.List.Object)
        indirect case object2(VercelContracts5.V2.Teams.Reply.List.Object2)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Teams.Request.InviteBody.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "MEMBER": .member
            case "DEVELOPER": .developer
            case "SECURITY": .security
            case "BILLING": .billing
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            case "CONTRIBUTOR": .contributor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .member: "MEMBER"
        case .developer: "DEVELOPER"
        case .security: "SECURITY"
        case .billing: "BILLING"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .contributor: "CONTRIBUTOR"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.InviteBody.Projects.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "PROJECT_VIEWER": .projectViewer
            case "PROJECT_DEVELOPER": .projectDeveloper
            case "PROJECT_GUEST": .projectGuest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .projectViewer: "PROJECT_VIEWER"
        case .projectDeveloper: "PROJECT_DEVELOPER"
        case .projectGuest: "PROJECT_GUEST"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.InviteBody.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case projectGuest
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.InviteBody {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case developer
        case security
        case billing
        case viewer
        case viewerForPlus
        case contributor
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.InviteBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts5.V2.Teams.Request.InviteBody.Projects.Role

        public init(projectId: String, role: VercelContracts5.V2.Teams.Request.InviteBody.Projects.Role) {
            self.projectId = projectId
            self.role = role
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DpAccessRequestsMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "email-domain": .emailDomain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .emailDomain: "email-domain"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.Expiration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "3y": ._3Y
            case "2y": ._2Y
            case "1y": ._1Y
            case "6m": ._6M
            case "3m": ._3M
            case "2m": ._2M
            case "1m": ._1M
            case "2w": ._2W
            case "1w": ._1W
            case "1d": ._1D
            case "unlimited": .unlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._3Y: "3y"
        case ._2Y: "2y"
        case ._1Y: "1y"
        case ._6M: "6m"
        case ._3M: "3m"
        case ._2M: "2m"
        case ._1M: "1m"
        case ._2W: "2w"
        case ._1W: "1w"
        case ._1D: "1d"
        case .unlimited: "unlimited"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "3y": ._3Y
            case "2y": ._2Y
            case "1y": ._1Y
            case "6m": ._6M
            case "3m": ._3M
            case "2m": ._2M
            case "1m": ._1M
            case "2w": ._2W
            case "1w": ._1W
            case "1d": ._1D
            case "unlimited": .unlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._3Y: "3y"
        case ._2Y: "2y"
        case ._1Y: "1y"
        case ._6M: "6m"
        case ._3M: "3m"
        case ._2M: "2m"
        case ._1M: "1m"
        case ._2W: "2w"
        case ._1W: "1w"
        case ._1D: "1d"
        case .unlimited: "unlimited"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationCanceled {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1y": ._1Y
            case "6m": ._6M
            case "3m": ._3M
            case "2m": ._2M
            case "1m": ._1M
            case "2w": ._2W
            case "1w": ._1W
            case "1d": ._1D
            case "unlimited": .unlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Y: "1y"
        case ._6M: "6m"
        case ._3M: "3m"
        case ._2M: "2m"
        case ._1M: "1m"
        case ._2W: "2w"
        case ._1W: "1w"
        case ._1D: "1d"
        case .unlimited: "unlimited"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationErrored {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1y": ._1Y
            case "6m": ._6M
            case "3m": ._3M
            case "2m": ._2M
            case "1m": ._1M
            case "2w": ._2W
            case "1w": ._1W
            case "1d": ._1D
            case "unlimited": .unlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Y: "1y"
        case ._6M: "6m"
        case ._3M: "3m"
        case ._2M: "2m"
        case ._1M: "1m"
        case ._2W: "2w"
        case ._1W: "1w"
        case ._1D: "1d"
        case .unlimited: "unlimited"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings {
    public enum Expiration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _3Y
        case _2Y
        case _1Y
        case _6M
        case _3M
        case _2M
        case _1M
        case _2W
        case _1W
        case _1D
        case unlimited
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings {
    public enum ExpirationProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _3Y
        case _2Y
        case _1Y
        case _6M
        case _3M
        case _2M
        case _1M
        case _2W
        case _1W
        case _1D
        case unlimited
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings {
    public enum ExpirationCanceled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Y
        case _6M
        case _3M
        case _2M
        case _1M
        case _2W
        case _1W
        case _1D
        case unlimited
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings {
    public enum ExpirationErrored: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Y
        case _6M
        case _3M
        case _2M
        case _1M
        case _2W
        case _1W
        case _1D
        case unlimited
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object.Preference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-approval": .autoApproval
            case "manual-approval": .manualApproval
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoApproval: "auto-approval"
        case .manualApproval: "manual-approval"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object {
    public enum Preference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproval
        case manualApproval
        case block
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update.NsnbConfig {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["preference"]) { return .object(try VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Teams.Request.Update.NsnbConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var preference: VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object.Preference

        public init(preference: VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object.Preference) {
            self.preference = preference
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var lint: Vercel.Lint?
        public var typecheck: Vercel.Lint?

        public init(lint: Vercel.Lint? = nil, typecheck: Vercel.Lint? = nil) {
            self.lint = lint
            self.typecheck = typecheck
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.ResourceConfig.BuildMachine.Default {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "enhanced": .enhanced
            case "turbo": .turbo
            case "standard": .standard
            case "elastic": .elastic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .turbo: "turbo"
        case .standard: "standard"
        case .elastic: "elastic"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update.ResourceConfig.BuildMachine {
    public enum Default: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case turbo
        case standard
        case elastic
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var `default`: VercelContracts5.V2.Teams.Request.Update.ResourceConfig.BuildMachine.Default?

        public init(default: VercelContracts5.V2.Teams.Request.Update.ResourceConfig.BuildMachine.Default? = nil) {
            self.`default` = `default`
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool?
        public var roles: [String: Vercel.Roles]?

        public init(enforced: Bool? = nil, roles: [String: Vercel.Roles]? = nil) {
            self.enforced = enforced
            self.roles = roles
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    public enum DpAccessRequestsMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case emailDomain
        case other(String)
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultDeploymentProtection: Hashable, Sendable, JSON.Coded {
        @Named("passwordProtection")
        public var passwordProtection: Vercel.PasswordProtection2?
        @Named("ssoProtection")
        public var ssoProtection: Vercel.SsoProtection?

        public init(passwordProtection: Vercel.PasswordProtection2? = nil, ssoProtection: Vercel.SsoProtection? = nil) {
            self.passwordProtection = passwordProtection
            self.ssoProtection = ssoProtection
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultExpirationSettings: Hashable, Sendable, JSON.Coded {
        public var expiration: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.Expiration?
        @Named("expirationProduction")
        public var expirationProduction: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationProduction?
        @Named("expirationCanceled")
        public var expirationCanceled: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationCanceled?
        @Named("expirationErrored")
        public var expirationErrored: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationErrored?
        @Named("keepCurrentRetention")
        public var keepCurrentRetention: Bool?
        @Named("acknowledgeStorageBilling")
        public var acknowledgeStorageBilling: Bool?

        public init(
            expiration: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.Expiration? = nil,
            expirationProduction: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationProduction? = nil,
            expirationCanceled: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationCanceled? = nil,
            expirationErrored: VercelContracts5.V2.Teams.Request.Update.DefaultExpirationSettings.ExpirationErrored? = nil,
            keepCurrentRetention: Bool? = nil,
            acknowledgeStorageBilling: Bool? = nil
        ) {
            self.expiration = expiration
            self.expirationProduction = expirationProduction
            self.expirationCanceled = expirationCanceled
            self.expirationErrored = expirationErrored
            self.keepCurrentRetention = keepCurrentRetention
            self.acknowledgeStorageBilling = acknowledgeStorageBilling
        }
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    public enum NsnbConfig: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V2.Teams.Request.Update.NsnbConfig.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    public enum DefaultProjectJobs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V2.Teams.Request.Update.DefaultProjectJobs.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Teams.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachine")
        public var buildMachine: VercelContracts5.V2.Teams.Request.Update.ResourceConfig.BuildMachine?

        public init(buildMachine: VercelContracts5.V2.Teams.Request.Update.ResourceConfig.BuildMachine? = nil) {
            self.buildMachine = buildMachine
        }
    }
}

extension VercelContracts5.V2.Teams.Reply.List.Object2.Teams {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["limited"] == .bool(false) { return .team(try Vercel.Team.coder.parse(json: json)) }
                if json.isObject && json["limited"] == .bool(true) { return .teamLimited(try Vercel.TeamLimited.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try Vercel.Team.coder.json(value)
                case .teamLimited(let value): try Vercel.TeamLimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Teams.Reply.List.Object2 {
    public enum Teams: Hashable, Sendable, JSON.Coded {
        indirect case team(Vercel.Team)
        indirect case teamLimited(Vercel.TeamLimited)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Teams.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "teams"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts5.V2.Teams.Reply.List.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["pagination", "teams"]) { return .object2(try VercelContracts5.V2.Teams.Reply.List.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V2.Teams.Reply.List.Object.coder.json(value)
                case .object2(let value): try VercelContracts5.V2.Teams.Reply.List.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Teams.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        public var teams: [Vercel.Team]

        public init(pagination: Vercel.Pagination, teams: [Vercel.Team]) {
            self.pagination = pagination
            self.teams = teams
        }
    }
}

extension VercelContracts5.V2.Teams.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        public var teams: [VercelContracts5.V2.Teams.Reply.List.Object2.Teams]

        public init(pagination: Vercel.Pagination, teams: [VercelContracts5.V2.Teams.Reply.List.Object2.Teams]) {
            self.pagination = pagination
            self.teams = teams
        }
    }
}
