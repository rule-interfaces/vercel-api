import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationTeamListItem: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("dsyncMode")
        public var dsyncMode: Vercel.OrganizationTeamListItem.DsyncMode
        @Named("organizationId")
        public var organizationId: String
        public var slug: String
        @Named("ssoMode")
        public var ssoMode: Vercel.OrganizationTeamListItem.SsoMode
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        public var avatar: String?
        @Named("billingPlan")
        public var billingPlan: Vercel.OrganizationTeamListItem.BillingPlan?
        @Named("dsyncExitStartedAt")
        public var dsyncExitStartedAt: String?
        @Named("memberCount")
        public var memberCount: Double?
        public var name: String?
        @Named("requiresAuthentication")
        public var requiresAuthentication: Bool?
        public var saml: Vercel.OrganizationTeamListItem.Saml?

        public init(
            createdAt: String,
            dsyncMode: Vercel.OrganizationTeamListItem.DsyncMode,
            organizationId: String,
            slug: String,
            ssoMode: Vercel.OrganizationTeamListItem.SsoMode,
            teamId: String,
            updatedAt: String,
            avatar: String? = nil,
            billingPlan: Vercel.OrganizationTeamListItem.BillingPlan? = nil,
            dsyncExitStartedAt: String? = nil,
            memberCount: Double? = nil,
            name: String? = nil,
            requiresAuthentication: Bool? = nil,
            saml: Vercel.OrganizationTeamListItem.Saml? = nil
        ) {
            self.createdAt = createdAt
            self.dsyncMode = dsyncMode
            self.organizationId = organizationId
            self.slug = slug
            self.ssoMode = ssoMode
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.avatar = avatar
            self.billingPlan = billingPlan
            self.dsyncExitStartedAt = dsyncExitStartedAt
            self.memberCount = memberCount
            self.name = name
            self.requiresAuthentication = requiresAuthentication
            self.saml = saml
        }
    }
}

extension Vercel.OrganizationTeamListItem.BillingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "platform": .platform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .platform: "platform"
        case .other(let value): value
        }
    }
}

extension Vercel.OrganizationTeamListItem.DsyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.OrganizationTeamListItem.Saml.Directory.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SETUP": .setup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .setup: "SETUP"
        case .other(let value): value
        }
    }
}

extension Vercel.OrganizationTeamListItem.Saml.Directory {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case setup
        case other(String)
    }
}

extension Vercel.OrganizationTeamListItem.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var type: String

        public init(state: String, type: String) {
            self.state = state
            self.type = type
        }
    }
}

extension Vercel.OrganizationTeamListItem.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Directory: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var type: String
        @Named("syncState")
        public var syncState: Vercel.OrganizationTeamListItem.Saml.Directory.SyncState?

        public init(state: String, type: String, syncState: Vercel.OrganizationTeamListItem.Saml.Directory.SyncState? = nil) {
            self.state = state
            self.type = type
            self.syncState = syncState
        }
    }
}

extension Vercel.OrganizationTeamListItem.SsoMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.OrganizationTeamListItem {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case platform
        case other(String)
    }
}

extension Vercel.OrganizationTeamListItem {
    public enum DsyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}

extension Vercel.OrganizationTeamListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool
        public var connection: Vercel.OrganizationTeamListItem.Saml.Connection?
        public var directory: Vercel.OrganizationTeamListItem.Saml.Directory?

        public init(enforced: Bool, connection: Vercel.OrganizationTeamListItem.Saml.Connection? = nil, directory: Vercel.OrganizationTeamListItem.Saml.Directory? = nil) {
            self.enforced = enforced
            self.connection = connection
            self.directory = directory
        }
    }
}

extension Vercel.OrganizationTeamListItem {
    public enum SsoMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}
