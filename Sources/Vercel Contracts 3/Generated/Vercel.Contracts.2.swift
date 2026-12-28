public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promote: Promote.Interface, Sendable {
        public protocol Interface {
            var aliases: VercelContracts3.V1.Projects.Promote.Aliases { get }
        }
    }
}

extension VercelContracts3.V1.Projects.Promote: HTTP.Interface {}
