public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var records: VercelContracts2.V1.Domains.Records { get }
            var projectDomains: VercelContracts2.V1.Domains.ProjectDomains { get }
        }
    }
}

extension VercelContracts2.V1.Domains: HTTP.Interface {}
