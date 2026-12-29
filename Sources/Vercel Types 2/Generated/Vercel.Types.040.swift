import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OldSsoProtection2: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: Vercel.OldSsoProtection2.DeploymentType
        @Named("april2026SecurityIncidentMigrationAppliedFrom")
        public var april2026SecurityIncidentMigrationAppliedFrom: Vercel.OldSsoProtection2.April2026SecurityIncidentMigrationAppliedFrom?
        @Named("cve55182MigrationAppliedFrom")
        public var cve55182MigrationAppliedFrom: Vercel.OldSsoProtection2.Cve55182MigrationAppliedFrom?

        public init(
            deploymentType: Vercel.OldSsoProtection2.DeploymentType,
            april2026SecurityIncidentMigrationAppliedFrom: Vercel.OldSsoProtection2.April2026SecurityIncidentMigrationAppliedFrom? = nil,
            cve55182MigrationAppliedFrom: Vercel.OldSsoProtection2.Cve55182MigrationAppliedFrom? = nil
        ) {
            self.deploymentType = deploymentType
            self.april2026SecurityIncidentMigrationAppliedFrom = april2026SecurityIncidentMigrationAppliedFrom
            self.cve55182MigrationAppliedFrom = cve55182MigrationAppliedFrom
        }
    }
}

extension Vercel.OldSsoProtection2.April2026SecurityIncidentMigrationAppliedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension Vercel.OldSsoProtection2.Cve55182MigrationAppliedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension Vercel.OldSsoProtection2.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension Vercel.OldSsoProtection2 {
    public enum April2026SecurityIncidentMigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.OldSsoProtection2 {
    public enum Cve55182MigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.OldSsoProtection2 {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}
