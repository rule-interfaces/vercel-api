import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.Integrations.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolve: Resolve.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: VercelContracts3.V1.Integrations.Configuration.Resolve.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Configuration.Resolve.Reply.Create
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Resolve: HTTP.Interface {}

extension VercelContracts3.V1.Integrations.Configuration.Resolve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/integrations/configuration/resolve"
        HTTP.Body.json(VercelContracts3.V1.Integrations.Configuration.Resolve.Request.Create.self)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Resolve {
    public enum Request {}
}

extension VercelContracts3.V1.Integrations.Configuration.Resolve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String

        public init(clientId: String, clientSecret: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Resolve {
    public enum Reply {}
}

extension VercelContracts3.V1.Integrations.Configuration.Resolve.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("installationId")
        public var installationId: String

        public init(installationId: String) {
            self.installationId = installationId
        }
    }
}
