public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Teams.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var join: VercelContracts3.V1.Teams.Members.Teams.Join { get }
        }
    }
}

extension VercelContracts3.V1.Teams.Members.Teams: HTTP.Interface {}
