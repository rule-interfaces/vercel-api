public import Vercel_Types

extension Vercel.Path.V1.Kms.Issuer {
    public struct Sign: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer {
    public var sign: Vercel.Path.V1.Kms.Issuer.Sign { .init(contract: contract, issuerId: issuerId) }
}
