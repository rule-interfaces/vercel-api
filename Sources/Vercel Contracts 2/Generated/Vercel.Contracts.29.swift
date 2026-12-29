public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var overrides: VercelContracts2.V1.Projects.FeatureFlags.Overrides { get }
            var flags: VercelContracts2.V1.Projects.FeatureFlags.Flags { get }
            var settings: VercelContracts2.V1.Projects.FeatureFlags.Settings { get }
            var labels: VercelContracts2.V1.Projects.FeatureFlags.Labels { get }
            var segments: VercelContracts2.V1.Projects.FeatureFlags.Segments { get }
            var sdkKeys: VercelContracts2.V1.Projects.FeatureFlags.SdkKeys { get }
            var connections: VercelContracts2.V1.Projects.FeatureFlags.Connections { get }
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags: HTTP.Interface {}
