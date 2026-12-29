public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var domains: Vercel.Path.V1.Domains { .init(contract: contract) }
}

extension Vercel.Path.V1.Domains {
    public struct Records: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Domains {
    public var records: Vercel.Path.V1.Domains.Records { .init(contract: contract) }
}
