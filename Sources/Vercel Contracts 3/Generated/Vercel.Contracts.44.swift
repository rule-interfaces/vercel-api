import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts3.V1.Integrations.Integration.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            func list(
                integrationIdOrSlug: String,
                productIdOrSlug: String,
                _ query: VercelContracts3.V1.Integrations.Integration.Products.Plans.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Integration.Products.Plans.Reply.List
        }
    }
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans: HTTP.Interface {}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/integration"
        \.integrationIdOrSlug
        "products"
        \.productIdOrSlug
        "plans"
        HTTP.Query.form(VercelContracts3.V1.Integrations.Integration.Products.Plans.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans {
    public enum Request {}
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String?
        public var metadata: String?
        public var source: VercelContracts3.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            integrationConfigurationId: String? = nil,
            metadata: String? = nil,
            source: VercelContracts3.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.metadata = metadata
            self.source = source
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans {
    public enum Reply {}
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var plans: [Vercel.Plans]

        public init(plans: [Vercel.Plans]) {
            self.plans = plans
        }
    }
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Integrations.Integration.Products.Plans.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case marketplace
        case deployButton = "deploy-button"
        case external
        case v0
        case resourceClaims = "resource-claims"
        case cli
        case oauth
        case backoffice
        case importRecommendedIntegrations = "import-recommended-integrations"
        case projectOverviewRecommendedIntegrations = "project-overview-recommended-integrations"
        case organization
    }
}
