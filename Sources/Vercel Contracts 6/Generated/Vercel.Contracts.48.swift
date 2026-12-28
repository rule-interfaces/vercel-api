public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts6.V1.Installations.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finalize: Finalize.Interface, Sendable {
        public protocol Interface {
            func create(integrationConfigurationId: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Finalize: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Billing.Finalize.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "billing/finalize"
    }
}
