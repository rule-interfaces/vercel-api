public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebAnalytics: WebAnalytics.Interface, Sendable {
        public protocol Interface {
            var visits: VercelContracts8.V1.Query.WebAnalytics.Visits { get }
            var events: VercelContracts8.V1.Query.WebAnalytics.Events { get }
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics: HTTP.Interface {}
