import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations.Products.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func replace(
                integrationConfigurationId: String,
                integrationProductIdOrSlug: String,
                resourceId: String,
                _ request: VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Products.Resources.Secrets: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Products.Resources.Secrets.Replace: HTTP.Acknowledged {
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
        HTTP.Body.json(VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.self)
    }
}

extension VercelContracts6.V1.Installations.Products.Resources.Secrets {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Products.Resources.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var secrets: [VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.Secrets]
        public var partial: Bool?

        public init(secrets: [VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.Secrets], partial: Bool? = nil) {
            self.secrets = secrets
            self.partial = partial
        }
    }
}

extension VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentOverrides: Hashable, Sendable, JSON.Coded {
        public var development: String?
        public var preview: String?
        public var production: String?

        public init(development: String? = nil, preview: String? = nil, production: String? = nil) {
            self.development = development
            self.preview = preview
            self.production = production
        }
    }
}

extension VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var prefix: String?
        @Named("environmentOverrides")
        public var environmentOverrides: VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.Secrets.EnvironmentOverrides?

        public init(
            name: String,
            value: String,
            prefix: String? = nil,
            environmentOverrides: VercelContracts6.V1.Installations.Products.Resources.Secrets.Request.Replace.Secrets.EnvironmentOverrides? = nil
        ) {
            self.name = name
            self.value = value
            self.prefix = prefix
            self.environmentOverrides = environmentOverrides
        }
    }
}
