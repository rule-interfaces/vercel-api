public import JSON
import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Kms.Issuer {
    public struct Policies: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer {
    public var policies: Vercel.Path.V1.Kms.Issuer.Policies { .init(contract: contract, issuerId: issuerId) }
}

extension Vercel.Path.V1.Kms.Issuer.Policies {
    public func create(projectId: String, environments: [String], teamId: String? = nil, slug: String? = nil, tokenClaims: JSON? = nil) async throws(Vercel.Failure) -> Vercel.Policies {
        try await self.contract.v1.kms.issuers.policies.create(
            issuerId: self.issuerId,
            VercelContracts4.V1.Kms.Issuers.Policies.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Kms.Issuers.Policies.Request.Create(projectId: projectId, environments: environments, tokenClaims: tokenClaims)
        )
    }
}
