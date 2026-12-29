public import Vercel_Contracts_4
import Vercel_Contracts_7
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

extension Vercel.Path.V1.Kms.Issuer.Sign {
    public struct Message: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer.Sign {
    public var message: Vercel.Path.V1.Kms.Issuer.Sign.Message { .init(contract: contract, issuerId: issuerId) }
}

extension Vercel.Path.V1.Kms.Issuer.Sign.Message {
    public func create(message: String) async throws(Vercel.Failure) -> VercelContracts4.V1.Kms.Issuers.Sign.Message.Reply.Create {
        try await self.contract.v1.kms.issuers.sign.message.create(issuerId: self.issuerId, VercelContracts4.V1.Kms.Issuers.Sign.Message.Request.Create(message: message))
    }
}
