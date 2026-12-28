public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overrides: Overrides.Interface, Sendable {
        public protocol Interface {
            var sign: VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign { get }
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides: HTTP.Interface {}
