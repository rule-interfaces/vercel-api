public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(
                integrationConfigurationId: String,
                _ request: VercelContracts6.V1.Installations.Credentials.Revoke.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Credentials.Revoke.Reply.Create
        }
    }
}

extension VercelContracts6.V1.Installations.Credentials.Revoke: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Credentials.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "credentials/revoke"
        HTTP.Body.json(VercelContracts6.V1.Installations.Credentials.Revoke.Request.Create.self)
    }
}

extension VercelContracts6.V1.Installations.Credentials.Revoke {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Credentials.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var clientSecret: String
        public var clientId: String?

        public init(token: String, clientSecret: String, clientId: String? = nil) {
            self.token = token
            self.clientSecret = clientSecret
            self.clientId = clientId
        }
    }
}

extension VercelContracts6.V1.Installations.Credentials.Revoke {
    public enum Reply {}
}

extension VercelContracts6.V1.Installations.Credentials.Revoke.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alreadyRevoked: Bool
        public var revoked: Bool

        public init(alreadyRevoked: Bool, revoked: Bool) {
            self.alreadyRevoked = alreadyRevoked
            self.revoked = revoked
        }
    }
}
