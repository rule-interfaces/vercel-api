public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Microfrontends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var productionMfeConfig: VercelContracts4.V1.Microfrontends.Projects.ProductionMfeConfig { get }
        }
    }
}

extension VercelContracts4.V1.Microfrontends.Projects: HTTP.Interface {}
