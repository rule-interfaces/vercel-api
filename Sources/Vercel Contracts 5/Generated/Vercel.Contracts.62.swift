public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2.Projects.RollingRelease {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stages: Stages.Interface, Sendable {
        public protocol Interface {
            var healthChecks: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks { get }
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages: HTTP.Interface {}
