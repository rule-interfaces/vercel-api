public import Vercel_Calls_1

extension Vercel.Path.V1.Organization {
    public struct Dsync: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
    }
}

extension Vercel.Path.V1.Organization {
    public var dsync: Vercel.Path.V1.Organization.Dsync { .init(contract: contract, organizationId: organizationId) }
}
