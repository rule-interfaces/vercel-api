public import Vercel_Calls_1

extension Vercel.Path.Repository {
    public struct Blobs: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
    }
}

extension Vercel.Path.Repository {
    public var blobs: Vercel.Path.Repository.Blobs { .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName) }
}
