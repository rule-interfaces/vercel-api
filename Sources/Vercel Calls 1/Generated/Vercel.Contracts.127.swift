public import Vercel_Types

extension Vercel.Path.V1.Microfrontends {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Microfrontends {
    public var projects: Vercel.Path.V1.Microfrontends.Projects { .init(contract: contract) }
}
