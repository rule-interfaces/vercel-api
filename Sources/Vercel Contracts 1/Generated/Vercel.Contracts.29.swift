public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var overrides: VercelContracts1.V1.Projects.FeatureFlags.Overrides { get }
            var flags: VercelContracts1.V1.Projects.FeatureFlags.Flags { get }
            var settings: VercelContracts1.V1.Projects.FeatureFlags.Settings { get }
            var labels: VercelContracts1.V1.Projects.FeatureFlags.Labels { get }
            var segments: VercelContracts1.V1.Projects.FeatureFlags.Segments { get }
            var sdkKeys: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys { get }
            var connections: VercelContracts1.V1.Projects.FeatureFlags.Connections { get }
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags: HTTP.Interface {}
