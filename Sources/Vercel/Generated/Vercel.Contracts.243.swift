public import Vercel_Calls_1

extension Vercel.Path {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var projects: Vercel.Path.Projects { .init(contract: contract) }
}
