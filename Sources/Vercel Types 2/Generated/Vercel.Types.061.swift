import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport2: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("deploymentType")
        public var deploymentType: Vercel.Passport2.DeploymentType?

        public init(connectorId: String, deploymentType: Vercel.Passport2.DeploymentType? = nil) {
            self.connectorId = connectorId
            self.deploymentType = deploymentType
        }
    }
}

extension Vercel.Passport2.DeploymentType {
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

extension Vercel.Passport2 {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}
