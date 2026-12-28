public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.Alias {
    public struct ProtectionBypass: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.Alias {
    public var protectionBypass: Vercel.Path.Alias.ProtectionBypass { .init(contract: contract, id: id) }
}

extension Vercel.Path.Alias.ProtectionBypass {
    public func update(
        _ query: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateQuery,
        _ request: VercelContracts12.Aliases.ProtectionBypass.Request.UpdateBody
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aliases.protectionBypass.update(id: self.id, query, request)
    }
}
