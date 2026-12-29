public import Vercel_Types

extension Vercel.Path.V1.Microfrontends {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let projectIdOrName: String
    }
}

extension Vercel.Path.V1.Microfrontends {
    public func project(_ projectIdOrName: String) -> Vercel.Path.V1.Microfrontends.Project { .init(contract: contract, projectIdOrName: projectIdOrName) }
}
