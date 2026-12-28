public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var webAnalytics: VercelContracts8.V1.Query.WebAnalytics { get }
        }
    }
}

extension VercelContracts8.V1.Query: HTTP.Interface {}
