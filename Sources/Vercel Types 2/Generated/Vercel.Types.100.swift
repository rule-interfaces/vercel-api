import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum OldSsoProtection: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.OldSsoProtection.Object)
        indirect case choice(Vercel.OldSsoProtection.Choice)
        case other(JSON)
    }
}

extension Vercel.OldSsoProtection.Object.April2026SecurityIncidentMigrationAppliedFrom {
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

extension Vercel.OldSsoProtection.Object.Cve55182MigrationAppliedFrom {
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

extension Vercel.OldSsoProtection.Object.DeploymentType {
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

extension Vercel.OldSsoProtection.Object {
    public enum April2026SecurityIncidentMigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.OldSsoProtection.Object {
    public enum Cve55182MigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.OldSsoProtection.Object {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.OldSsoProtection.Choice {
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

extension Vercel.OldSsoProtection {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["deploymentType"]) { return .object(try Vercel.OldSsoProtection.Object.coder.parse(json: json)) }
                if json.isString && [.string("all"), .string("all_except_custom_domains"), .string("preview"), .string("prod_deployment_urls_and_all_previews")].contains(json) {
                    return .choice(try Vercel.OldSsoProtection.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.OldSsoProtection.Object.coder.json(value)
                case .choice(let value): try Vercel.OldSsoProtection.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.OldSsoProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: Vercel.OldSsoProtection.Object.DeploymentType
        @Named("april2026SecurityIncidentMigrationAppliedFrom")
        public var april2026SecurityIncidentMigrationAppliedFrom: Vercel.OldSsoProtection.Object.April2026SecurityIncidentMigrationAppliedFrom?
        @Named("cve55182MigrationAppliedFrom")
        public var cve55182MigrationAppliedFrom: Vercel.OldSsoProtection.Object.Cve55182MigrationAppliedFrom?

        public init(
            deploymentType: Vercel.OldSsoProtection.Object.DeploymentType,
            april2026SecurityIncidentMigrationAppliedFrom: Vercel.OldSsoProtection.Object.April2026SecurityIncidentMigrationAppliedFrom? = nil,
            cve55182MigrationAppliedFrom: Vercel.OldSsoProtection.Object.Cve55182MigrationAppliedFrom? = nil
        ) {
            self.deploymentType = deploymentType
            self.april2026SecurityIncidentMigrationAppliedFrom = april2026SecurityIncidentMigrationAppliedFrom
            self.cve55182MigrationAppliedFrom = cve55182MigrationAppliedFrom
        }
    }
}

extension Vercel.OldSsoProtection {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}
