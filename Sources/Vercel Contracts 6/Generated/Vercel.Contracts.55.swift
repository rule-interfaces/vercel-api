public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.Web {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var toggle: VercelContracts6.Web.Insights.Toggle { get }
        }
    }
}

extension VercelContracts6.Web.Insights: HTTP.Interface {}
