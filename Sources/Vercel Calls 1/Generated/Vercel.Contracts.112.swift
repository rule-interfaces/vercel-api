public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Installations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var installations: Vercel.Path.V1.Installations { .init(contract: contract) }
}
