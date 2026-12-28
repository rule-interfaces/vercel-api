public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func create(integrationConfigurationId: String, _ request: VercelContracts6.V1.Installations.Billing.Balance.Request.Create) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Balance: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Billing.Balance.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "billing/balance"
        HTTP.Body.json(VercelContracts6.V1.Installations.Billing.Balance.Request.Create.self)
    }
}

extension VercelContracts6.V1.Installations.Billing.Balance {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Billing.Balance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var balances: [VercelContracts6.V1.Installations.Billing.Balance.Request.Create.Balances]

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, balances: [VercelContracts6.V1.Installations.Billing.Balance.Request.Create.Balances]) {
            self.timestamp = timestamp
            self.balances = balances
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Balance.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balances: Hashable, Sendable, JSON.Coded {
        @Named("currencyValueInCents")
        public var currencyValueInCents: Double
        @Named("resourceId")
        public var resourceId: String?
        public var credit: String?
        @Named("nameLabel")
        public var nameLabel: String?

        public init(currencyValueInCents: Double, resourceId: String? = nil, credit: String? = nil, nameLabel: String? = nil) {
            self.currencyValueInCents = currencyValueInCents
            self.resourceId = resourceId
            self.credit = credit
            self.nameLabel = nameLabel
        }
    }
}
