public import Vercel_Calls_1

extension Vercel.Path.Domains {
    public struct Records: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Domains {
    public var records: Vercel.Path.Domains.Records { .init(contract: contract) }
}
