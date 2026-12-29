public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeploymentCheckRunsReply: Hashable, Sendable, JSON.Coded {
        public var runs: [Vercel.Runs]

        public init(runs: [Vercel.Runs]) {
            self.runs = runs
        }
    }
}
