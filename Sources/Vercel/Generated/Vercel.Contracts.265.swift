public import Vercel_Calls_1

extension Vercel.Path.Repository {
    public struct Manifests: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
    }
}

extension Vercel.Path.Repository {
    public var manifests: Vercel.Path.Repository.Manifests { .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName) }
}
