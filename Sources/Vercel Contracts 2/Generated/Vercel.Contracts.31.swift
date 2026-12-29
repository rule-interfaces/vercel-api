public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var runtimeLogs: VercelContracts2.V1.Projects.Deployments.RuntimeLogs { get }
        }
    }
}

extension VercelContracts2.V1.Projects.Deployments: HTTP.Interface {}
