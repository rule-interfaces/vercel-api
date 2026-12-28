public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Web: Web.Interface, Sendable {
        public protocol Interface {
            var insights: VercelContracts12.Web.Insights { get }
        }
    }
}

extension VercelContracts12.Web: HTTP.Interface {}
