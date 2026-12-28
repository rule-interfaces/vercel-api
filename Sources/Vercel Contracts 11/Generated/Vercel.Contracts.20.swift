public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var records: VercelContracts11.Domains.Records { get }
        }
    }
}

extension VercelContracts11.Domains: HTTP.Interface {}
