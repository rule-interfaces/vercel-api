public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_10
public import Vercel_Contracts_16

extension VercelContracts19 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V9: V9.Interface, Sendable {
        public protocol Interface {
            var domains: VercelContracts10.V9.Domains { get }
            var projects: VercelContracts16.V9.Projects { get }
        }
    }
}

extension VercelContracts19.V9: HTTP.Interface {}

extension VercelContracts19.V9 {
    public typealias Domains = VercelContracts10.V9.Domains
}

extension VercelContracts19.V9 {
    public typealias Projects = VercelContracts16.V9.Projects
}
