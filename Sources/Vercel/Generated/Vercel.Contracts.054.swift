public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct ContactInfo: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var contactInfo: Vercel.Path.V1.Registrar.Domain.ContactInfo { .init(contract: contract, domain: domain) }
}
