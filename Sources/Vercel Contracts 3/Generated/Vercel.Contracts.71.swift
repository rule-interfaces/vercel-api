public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts3.V1.Installations.Products.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func replace(
                integrationConfigurationId: String,
                integrationProductIdOrSlug: String,
                resourceId: String,
                _ request: VercelContracts3.V1.Installations.Products.Resources.Secrets.Request.Replace
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Installations.Products.Resources.Secrets: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Products.Resources.Secrets.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/installations"
        \.integrationConfigurationId
        "products"
        \.integrationProductIdOrSlug
        "resources"
        \.resourceId
        "secrets"
        HTTP.Body.json(VercelContracts3.V1.Installations.Products.Resources.Secrets.Request.Replace.self)
    }
}

extension VercelContracts3.V1.Installations.Products.Resources.Secrets {
    public enum Request {}
}

extension VercelContracts3.V1.Installations.Products.Resources.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var secrets: [Vercel.Secrets]
        public var partial: Bool?

        public init(secrets: [Vercel.Secrets], partial: Bool? = nil) {
            self.secrets = secrets
            self.partial = partial
        }
    }
}
