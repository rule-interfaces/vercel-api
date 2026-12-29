public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V1.Query.WebAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var aggregate: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate { get }
            var count: VercelContracts5.V1.Query.WebAnalytics.Events.Count { get }
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events: HTTP.Interface {}
