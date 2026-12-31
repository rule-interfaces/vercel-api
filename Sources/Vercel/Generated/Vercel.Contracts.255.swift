public import Vercel_Calls_1

extension Vercel.Path {
    public struct Repository: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
    }
}

extension Vercel.Path {
    public func repository(_ teamSlug: String, _ projectSlug: String, _ repositoryName: String) -> Vercel.Path.Repository {
        .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName)
    }
}
