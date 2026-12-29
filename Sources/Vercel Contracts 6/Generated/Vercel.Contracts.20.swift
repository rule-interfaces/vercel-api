public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var records: VercelContracts6.Domains.Records { get }
        }
    }
}

extension VercelContracts6.Domains: HTTP.Interface {}
