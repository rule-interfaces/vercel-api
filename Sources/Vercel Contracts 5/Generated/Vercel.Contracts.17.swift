public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VercelCi: VercelCi.Interface, Sendable {
        public protocol Interface {
            var repositorySettings: VercelContracts5.V1.VercelCi.RepositorySettings { get }
            var taskAnalyses: VercelContracts5.V1.VercelCi.TaskAnalyses { get }
            var invocations: VercelContracts5.V1.VercelCi.Invocations { get }
            var logSearch: VercelContracts5.V1.VercelCi.LogSearch { get }
        }
    }
}

extension VercelContracts5.V1.VercelCi: HTTP.Interface {}
