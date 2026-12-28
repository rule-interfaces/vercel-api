public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dsync: Dsync.Interface, Sendable {
        public protocol Interface {
            var groups: VercelContracts8.V1.Organizations.Dsync.Groups { get }
        }
    }
}

extension VercelContracts8.V1.Organizations.Dsync: HTTP.Interface {}
