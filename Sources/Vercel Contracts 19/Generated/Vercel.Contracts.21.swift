public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_10
public import Vercel_Contracts_15

extension VercelContracts19 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V13: V13.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts15.V13.Deployments { get }
        }
    }
}

extension VercelContracts19.V13: HTTP.Interface {}

extension VercelContracts19.V13 {
    public typealias Deployments = VercelContracts15.V13.Deployments
}
