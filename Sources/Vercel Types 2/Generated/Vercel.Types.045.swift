import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationTeam: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("dsyncMode")
        public var dsyncMode: Vercel.OrganizationTeam.DsyncMode
        @Named("organizationId")
        public var organizationId: String
        @Named("ssoMode")
        public var ssoMode: Vercel.OrganizationTeam.SsoMode
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("billingPlan")
        public var billingPlan: Vercel.OrganizationTeam.BillingPlan?
        @Named("dsyncExitStartedAt")
        public var dsyncExitStartedAt: String?

        public init(
            createdAt: String,
            dsyncMode: Vercel.OrganizationTeam.DsyncMode,
            organizationId: String,
            ssoMode: Vercel.OrganizationTeam.SsoMode,
            teamId: String,
            updatedAt: String,
            billingPlan: Vercel.OrganizationTeam.BillingPlan? = nil,
            dsyncExitStartedAt: String? = nil
        ) {
            self.createdAt = createdAt
            self.dsyncMode = dsyncMode
            self.organizationId = organizationId
            self.ssoMode = ssoMode
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.billingPlan = billingPlan
            self.dsyncExitStartedAt = dsyncExitStartedAt
        }
    }
}

extension Vercel.OrganizationTeam.BillingPlan {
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

extension Vercel.OrganizationTeam.DsyncMode {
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

extension Vercel.OrganizationTeam.SsoMode {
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

extension Vercel.OrganizationTeam {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case platform
        case other(String)
    }
}

extension Vercel.OrganizationTeam {
    public enum DsyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}

extension Vercel.OrganizationTeam {
    public enum SsoMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}
