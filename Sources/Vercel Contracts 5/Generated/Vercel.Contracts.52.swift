public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var records: VercelContracts5.V2.Domains.Records { get }
        }
    }
}

extension VercelContracts5.V2.Domains: HTTP.Interface {}
