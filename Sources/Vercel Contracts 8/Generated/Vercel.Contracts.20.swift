public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var logs: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs { get }
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs: HTTP.Interface {}
