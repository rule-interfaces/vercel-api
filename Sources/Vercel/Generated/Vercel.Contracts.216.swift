public import Vercel_Calls_1

extension Vercel.Path.V9 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V9 {
    public var projects: Vercel.Path.V9.Projects { .init(contract: contract) }
}
