public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_10
public import Vercel_Contracts_17

extension VercelContracts19 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V10: V10.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts17.V10.Projects { get }
        }
    }
}

extension VercelContracts19.V10: HTTP.Interface {}

extension VercelContracts19.V10 {
    public typealias Projects = VercelContracts17.V10.Projects
}
