import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar {
    public struct Tld: Sendable {
        package let contract: VercelContracts.API
        package let tld: String
    }
}

extension Vercel.Path.V1.Registrar {
    public func tld(_ tld: String) -> Vercel.Path.V1.Registrar.Tld { .init(contract: contract, tld: tld) }
}

extension Vercel.Path.V1.Registrar.Tld {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Tlds.Reply.Get {
        try await self.contract.v1.registrar.tlds.get(tld: self.tld, VercelContracts5.V1.Registrar.Tlds.Request.GetQuery(teamId: teamId))
    }
}
