public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts3.V1.Installations.Resources.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalConfig: GlobalConfig.Interface, Sendable {
        public protocol Interface {
            func get(
                integrationConfigurationId: String,
                resourceId: String
            ) async throws(Vercel.Failure) -> Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply
            func replace(
                integrationConfigurationId: String,
                resourceId: String,
                _ request: VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.GetInstallationsByIntegrationConfigurationIdResourcesByResourceIdExperimentationGlobalConfigReply
            func head(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/global-config"
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/global-config"
        HTTP.Body.json(VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Request.Replace.self)
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/global-config"
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig {
    public enum Request {}
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: JSON

        public init(data: JSON) {
            self.data = data
        }
    }
}
