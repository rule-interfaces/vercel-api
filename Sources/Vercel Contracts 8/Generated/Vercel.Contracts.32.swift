public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VercelCi: VercelCi.Interface, Sendable {
        public protocol Interface {
            var repositorySettings: VercelContracts8.V1.VercelCi.RepositorySettings { get }
            var taskAnalyses: VercelContracts8.V1.VercelCi.TaskAnalyses { get }
            var invocations: VercelContracts8.V1.VercelCi.Invocations { get }
            var logSearch: VercelContracts8.V1.VercelCi.LogSearch { get }
        }
    }
}

extension VercelContracts8.V1.VercelCi: HTTP.Interface {}
