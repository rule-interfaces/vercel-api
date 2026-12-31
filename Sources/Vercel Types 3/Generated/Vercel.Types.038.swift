import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var items: [String: Vercel.GlobalConfigItemValue?]
        @Named("updatedAt")
        public var updatedAt: Double
        public var purpose: Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply.Purpose?

        public init(
            digest: String,
            items: [String: Vercel.GlobalConfigItemValue?],
            updatedAt: Double,
            purpose: Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply.Purpose? = nil
        ) {
            self.digest = digest
            self.items = items
            self.updatedAt = updatedAt
            self.purpose = purpose
        }
    }
}

extension Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "experimentation": .experimentation
            case "flags": .flags
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .experimentation: "experimentation"
        case .flags: "flags"
        case .other(let value): value
        }
    }
}

extension Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experimentation
        case flags
        case other(String)
    }
}
