public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V1.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebAnalytics: WebAnalytics.Interface, Sendable {
        public protocol Interface {
            var visits: VercelContracts5.V1.Query.WebAnalytics.Visits { get }
            var events: VercelContracts5.V1.Query.WebAnalytics.Events { get }
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics: HTTP.Interface {}

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var webAnalytics: VercelContracts5.V1.Query.WebAnalytics { get }
        }
    }
}

extension VercelContracts5.V1.Query: HTTP.Interface {}
