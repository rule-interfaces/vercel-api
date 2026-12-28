public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V5: V5.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts11.V5.Domains { get }
            var user: VercelContracts11.V5.User { get }
        }
    }
}

extension VercelContracts11.V5: HTTP.Interface {}
