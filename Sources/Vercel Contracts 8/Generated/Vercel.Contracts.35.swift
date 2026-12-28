public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1.Query.WebAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Visits: Visits.Interface, Sendable {
        public protocol Interface {
            var aggregate: VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate { get }
            var count: VercelContracts8.V1.Query.WebAnalytics.Visits.Count { get }
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Visits: HTTP.Interface {}
