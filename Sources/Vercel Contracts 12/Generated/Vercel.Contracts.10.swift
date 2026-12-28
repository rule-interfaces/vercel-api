public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpeedInsights: SpeedInsights.Interface, Sendable {
        public protocol Interface {
            var toggle: VercelContracts12.SpeedInsights.Toggle { get }
        }
    }
}

extension VercelContracts12.SpeedInsights: HTTP.Interface {}
