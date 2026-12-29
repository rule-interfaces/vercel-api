public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var rollingRelease: VercelContracts5.V2.Projects.RollingRelease { get }
            var checks: VercelContracts5.V2.Projects.Checks { get }
            var featureFlags: VercelContracts5.V2.Projects.FeatureFlags { get }
        }
    }
}

extension VercelContracts5.V2.Projects: HTTP.Interface {}
