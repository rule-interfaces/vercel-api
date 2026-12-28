public import JSON
import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Kms.Issuer.Sign {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer.Sign {
    public var token: Vercel.Path.V1.Kms.Issuer.Sign.Token { .init(contract: contract, issuerId: issuerId) }
}

extension Vercel.Path.V1.Kms.Issuer.Sign.Token {
    public func create(claims: JSON? = nil, headers: JSON? = nil, ttl: Double? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Sign.Token.Reply.Create {
        try await self.contract.v1.kms.issuers.sign.token.create(issuerId: self.issuerId, VercelContracts7.V1.Kms.Issuers.Sign.Token.Request.Create(claims: claims, headers: headers, ttl: ttl))
    }
}
