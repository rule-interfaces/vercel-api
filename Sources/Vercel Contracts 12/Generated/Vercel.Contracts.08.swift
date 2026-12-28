public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V4: V4.Interface, Sendable {
        public protocol Interface {
            var sandboxes: VercelContracts12.V4.Sandboxes { get }
            var aliases: VercelContracts12.V4.Aliases { get }
        }
    }
}

extension VercelContracts12.V4: HTTP.Interface {}
