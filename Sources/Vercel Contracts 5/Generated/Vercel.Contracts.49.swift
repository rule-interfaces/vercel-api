public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var connectors: VercelContracts5.V2.Connect.Projects.Connectors { get }
        }
    }
}

extension VercelContracts5.V2.Connect.Projects: HTTP.Interface {}
