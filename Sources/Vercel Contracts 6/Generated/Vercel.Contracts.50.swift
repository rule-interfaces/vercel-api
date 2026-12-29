public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpeedInsights: SpeedInsights.Interface, Sendable {
        public protocol Interface {
            var toggle: VercelContracts6.SpeedInsights.Toggle { get }
        }
    }
}

extension VercelContracts6.SpeedInsights: HTTP.Interface {}
