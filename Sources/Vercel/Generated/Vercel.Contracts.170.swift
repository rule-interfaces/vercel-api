public import Vercel_Calls_1

extension Vercel.Path.V2.Project.RollingReleaseStep {
    public struct Stages: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let releaseId: String
    }
}

extension Vercel.Path.V2.Project.RollingReleaseStep {
    public var stages: Vercel.Path.V2.Project.RollingReleaseStep.Stages { .init(contract: contract, idOrName: idOrName, releaseId: releaseId) }
}
