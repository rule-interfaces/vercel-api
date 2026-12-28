public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vcr: Vcr.Interface, Sendable {
        public protocol Interface {
            var repository: VercelContracts8.V1.Vcr.Repository { get }
        }
    }
}

extension VercelContracts8.V1.Vcr: HTTP.Interface {}
