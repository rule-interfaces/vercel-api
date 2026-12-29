public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vcr: Vcr.Interface, Sendable {
        public protocol Interface {
            var repository: VercelContracts4.V1.Vcr.Repository { get }
        }
    }
}

extension VercelContracts4.V1.Vcr: HTTP.Interface {}
