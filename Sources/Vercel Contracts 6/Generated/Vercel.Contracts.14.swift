public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var settings: VercelContracts6.V1.Teams.FeatureFlags.Settings { get }
            var flags: VercelContracts6.V1.Teams.FeatureFlags.Flags { get }
        }
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags: HTTP.Interface {}
