public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var charges: VercelContracts4.V1.Billing.Charges { get }
            var buy: VercelContracts4.V1.Billing.Buy { get }
        }
    }
}

extension VercelContracts4.V1.Billing: HTTP.Interface {}
