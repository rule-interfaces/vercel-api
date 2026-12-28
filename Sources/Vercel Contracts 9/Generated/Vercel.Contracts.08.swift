public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts9.V2.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var connectors: VercelContracts9.V2.Connect.Projects.Connectors { get }
        }
    }
}

extension VercelContracts9.V2.Connect.Projects: HTTP.Interface {}

extension VercelContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connect: Connect.Interface, Sendable {
        public protocol Interface {
            var connectors: VercelContracts9.V2.Connect.Connectors { get }
            var projects: VercelContracts9.V2.Connect.Projects { get }
        }
    }
}

extension VercelContracts9.V2.Connect: HTTP.Interface {}
