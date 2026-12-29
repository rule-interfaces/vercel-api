public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var flags: VercelContracts5.V2.Projects.FeatureFlags.Flags { get }
        }
    }
}

extension VercelContracts5.V2.Projects.FeatureFlags: HTTP.Interface {}
