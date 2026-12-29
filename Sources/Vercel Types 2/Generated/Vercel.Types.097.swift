import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum OldPasswordProtection: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.OldPasswordProtection.Object)
        indirect case choice(Vercel.OldPasswordProtection.Choice)
        case other(JSON)
    }
}

extension Vercel.OldPasswordProtection.Object.DeploymentType {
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

extension Vercel.OldPasswordProtection.Object {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.OldPasswordProtection.Choice {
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

extension Vercel.OldPasswordProtection {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["deploymentType"]) { return .object(try Vercel.OldPasswordProtection.Object.coder.parse(json: json)) }
                if json.isString && [.string("all"), .string("all_except_custom_domains"), .string("preview"), .string("prod_deployment_urls_and_all_previews")].contains(json) {
                    return .choice(try Vercel.OldPasswordProtection.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.OldPasswordProtection.Object.coder.json(value)
                case .choice(let value): try Vercel.OldPasswordProtection.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.OldPasswordProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: Vercel.OldPasswordProtection.Object.DeploymentType

        public init(deploymentType: Vercel.OldPasswordProtection.Object.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension Vercel.OldPasswordProtection {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}
