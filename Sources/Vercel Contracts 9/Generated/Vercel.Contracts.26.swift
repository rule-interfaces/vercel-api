public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var rollingRelease: VercelContracts9.V2.Projects.RollingRelease { get }
            var checks: VercelContracts9.V2.Projects.Checks { get }
            var featureFlags: VercelContracts9.V2.Projects.FeatureFlags { get }
        }
    }
}

extension VercelContracts9.V2.Projects: HTTP.Interface {}
