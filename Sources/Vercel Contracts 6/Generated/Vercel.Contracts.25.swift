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

extension VercelContracts6.V1.Integrations.Integration.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            func list(
                integrationIdOrSlug: String,
                productIdOrSlug: String,
                _ query: VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/integration"
        \.integrationIdOrSlug
        "products"
        \.productIdOrSlug
        "plans"
        HTTP.Query.form(VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String?
        public var metadata: String?
        public var source: VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            integrationConfigurationId: String? = nil,
            metadata: String? = nil,
            source: VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source? = nil,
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

extension VercelContracts6.V1.Integrations.Integration.Products.Plans {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var plans: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans]

        public init(plans: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans]) {
            self.plans = plans
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Request.ListQuery {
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

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installation": .installation
            case "resource": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installation: "installation"
        case .resource: "resource"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prepayment": .prepayment
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prepayment: "prepayment"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedDetails: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quote: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var line: String

        public init(amount: String, line: String) {
            self.amount = amount
            self.line = line
        }
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installation
        case resource
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plans: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool
        public var scope: VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Scope
        public var type: VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.TypeValue
        public var cost: String?
        public var details: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Details]?
        public var disabled: Bool?
        @Named("disabledReason")
        public var disabledReason: String?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Named("highlightedDetails")
        public var highlightedDetails: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.HighlightedDetails]?
        @Named("initialCharge")
        public var initialCharge: String?
        @Named("maximumAmount")
        public var maximumAmount: String?
        @Named("maximumAmountAutoPurchasePerPeriod")
        public var maximumAmountAutoPurchasePerPeriod: String?
        @Named("minimumAmount")
        public var minimumAmount: String?
        @Named("preauthorizationAmount")
        public var preauthorizationAmount: Double?
        public var quote: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Quote]?

        public init(
            description: String,
            id: String,
            name: String,
            paymentMethodRequired: Bool,
            scope: VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Scope,
            type: VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.TypeValue,
            cost: String? = nil,
            details: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Details]? = nil,
            disabled: Bool? = nil,
            disabledReason: String? = nil,
            effectiveDate: String? = nil,
            highlightedDetails: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.HighlightedDetails]? = nil,
            initialCharge: String? = nil,
            maximumAmount: String? = nil,
            maximumAmountAutoPurchasePerPeriod: String? = nil,
            minimumAmount: String? = nil,
            preauthorizationAmount: Double? = nil,
            quote: [VercelContracts6.V1.Integrations.Integration.Products.Plans.Reply.List.Plans.Quote]? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.paymentMethodRequired = paymentMethodRequired
            self.scope = scope
            self.type = type
            self.cost = cost
            self.details = details
            self.disabled = disabled
            self.disabledReason = disabledReason
            self.effectiveDate = effectiveDate
            self.highlightedDetails = highlightedDetails
            self.initialCharge = initialCharge
            self.maximumAmount = maximumAmount
            self.maximumAmountAutoPurchasePerPeriod = maximumAmountAutoPurchasePerPeriod
            self.minimumAmount = minimumAmount
            self.preauthorizationAmount = preauthorizationAmount
            self.quote = quote
        }
    }
}
