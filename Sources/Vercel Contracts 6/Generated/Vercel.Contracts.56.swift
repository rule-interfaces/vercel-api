public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Web: Web.Interface, Sendable {
        public protocol Interface {
            var insights: VercelContracts6.Web.Insights { get }
        }
    }
}

extension VercelContracts6.Web: HTTP.Interface {}
