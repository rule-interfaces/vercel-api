public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dsync: Dsync.Interface, Sendable {
        public protocol Interface {
            var groups: VercelContracts4.V1.Organizations.Dsync.Groups { get }
        }
    }
}

extension VercelContracts4.V1.Organizations.Dsync: HTTP.Interface {}
