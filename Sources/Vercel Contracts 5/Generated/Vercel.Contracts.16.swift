public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrar: Registrar.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts5.V1.Registrar.Domains { get }
            var tlds: VercelContracts5.V1.Registrar.Tlds { get }
            var orders: VercelContracts5.V1.Registrar.Orders { get }
        }
    }
}

extension VercelContracts5.V1.Registrar: HTTP.Interface {}
