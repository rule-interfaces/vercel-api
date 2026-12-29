public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promote: Promote.Interface, Sendable {
        public protocol Interface {
            var aliases: VercelContracts2.V1.Projects.Promote.Aliases { get }
        }
    }
}

extension VercelContracts2.V1.Projects.Promote: HTTP.Interface {}
