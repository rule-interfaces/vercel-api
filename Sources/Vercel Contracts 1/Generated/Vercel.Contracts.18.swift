public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var charges: VercelContracts1.V1.Billing.Charges { get }
            var buy: VercelContracts1.V1.Billing.Buy { get }
        }
    }
}

extension VercelContracts1.V1.Billing: HTTP.Interface {}
