public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12.Web {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var toggle: VercelContracts12.Web.Insights.Toggle { get }
        }
    }
}

extension VercelContracts12.Web.Insights: HTTP.Interface {}
