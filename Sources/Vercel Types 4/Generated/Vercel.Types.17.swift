import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded {
        indirect case addresses(Vercel.TrustedIps.Addresses)
        indirect case object(Vercel.TrustedIps.Object)
        case other(JSON)
    }
}

extension Vercel.TrustedIps.Addresses.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "production": .production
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
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.TrustedIps.Addresses.ProtectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "additional": .additional
            case "exclusive": .exclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .additional: "additional"
        case .exclusive: "exclusive"
        case .other(let value): value
        }
    }
}

extension Vercel.TrustedIps.Addresses {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension Vercel.TrustedIps.Addresses {
    public enum ProtectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case additional
        case exclusive
        case other(String)
    }
}

extension Vercel.TrustedIps.Object.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "production": .production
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
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.TrustedIps.Object {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension Vercel.TrustedIps {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["addresses", "deploymentType", "protectionMode"]) { return .addresses(try Vercel.TrustedIps.Addresses.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["deploymentType"]) { return .object(try Vercel.TrustedIps.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addresses(let value): try Vercel.TrustedIps.Addresses.coder.json(value)
                case .object(let value): try Vercel.TrustedIps.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var addresses: [Vercel.Targets]
        @Named("deploymentType")
        public var deploymentType: Vercel.TrustedIps.Addresses.DeploymentType
        @Named("protectionMode")
        public var protectionMode: Vercel.TrustedIps.Addresses.ProtectionMode

        public init(addresses: [Vercel.Targets], deploymentType: Vercel.TrustedIps.Addresses.DeploymentType, protectionMode: Vercel.TrustedIps.Addresses.ProtectionMode) {
            self.addresses = addresses
            self.deploymentType = deploymentType
            self.protectionMode = protectionMode
        }
    }
}

extension Vercel.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: Vercel.TrustedIps.Object.DeploymentType

        public init(deploymentType: Vercel.TrustedIps.Object.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}
