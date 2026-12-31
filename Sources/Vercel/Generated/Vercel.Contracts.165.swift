public import Vercel_Calls_1

extension Vercel.Path.V2.Project.RollingReleaseStep {
    public struct Stage: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let releaseId: String
        package let stageIndex: Int64
    }
}

extension Vercel.Path.V2.Project.RollingReleaseStep {
    public func stage(_ stageIndex: Int64) -> Vercel.Path.V2.Project.RollingReleaseStep.Stage { .init(contract: contract, idOrName: idOrName, releaseId: releaseId, stageIndex: stageIndex) }
}
