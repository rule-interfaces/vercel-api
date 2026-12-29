import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: Vercel.SsoProtection.DeploymentType

        public init(deploymentType: Vercel.SsoProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension Vercel.SsoProtection.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "all_except_custom_domains": .allExceptCustomDomains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .other(let value): value
        }
    }
}

extension Vercel.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}
