public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Microfrontends: Microfrontends.Interface, Sendable {
        public protocol Interface {
            var groups: VercelContracts4.V1.Microfrontends.Groups { get }
            var config: VercelContracts4.V1.Microfrontends.Config { get }
            var projects: VercelContracts4.V1.Microfrontends.Projects { get }
            var group: VercelContracts4.V1.Microfrontends.Group { get }
        }
    }
}

extension VercelContracts4.V1.Microfrontends: HTTP.Interface {}
