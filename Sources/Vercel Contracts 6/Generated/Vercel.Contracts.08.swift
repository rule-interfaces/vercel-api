public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var members: VercelContracts6.V3.Teams.Members { get }
        }
    }
}

extension VercelContracts6.V3.Teams: HTTP.Interface {}
