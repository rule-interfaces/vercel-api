public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts10.V2.Tags.List { get }
        }
    }
}

extension VercelContracts10.V2.Tags: HTTP.Interface {}
