public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var checkRuns: VercelContracts5.V2.Deployments.CheckRuns { get }
            var aliases: VercelContracts5.V2.Deployments.Aliases { get }
        }
    }
}

extension VercelContracts5.V2.Deployments: HTTP.Interface {}
