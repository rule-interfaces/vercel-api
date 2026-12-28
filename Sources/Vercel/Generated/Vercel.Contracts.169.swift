public import Vercel_Calls_1

extension Vercel.Path.V2.Project {
    public struct RollingReleaseStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let releaseId: String
    }
}

extension Vercel.Path.V2.Project {
    public func rollingRelease(_ releaseId: String) -> Vercel.Path.V2.Project.RollingReleaseStep { .init(contract: contract, idOrName: idOrName, releaseId: releaseId) }
}
