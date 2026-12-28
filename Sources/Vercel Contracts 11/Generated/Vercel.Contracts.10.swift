public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts11.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var tokens: VercelContracts11.V3.User.Tokens { get }
        }
    }
}

extension VercelContracts11.V3.User: HTTP.Interface {}

extension VercelContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts11.V3.Deployments { get }
            var domains: VercelContracts11.V3.Domains { get }
            var events: VercelContracts11.V3.Events { get }
            var sandboxes: VercelContracts11.V3.Sandboxes { get }
            var teams: VercelContracts11.V3.Teams { get }
            var user: VercelContracts11.V3.User { get }
        }
    }
}

extension VercelContracts11.V3: HTTP.Interface {}
