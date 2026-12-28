public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct ProtectionBypass: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var protectionBypass: Vercel.Path.V1.Project.ProtectionBypass { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.ProtectionBypass {
    public func update(
        _ query: VercelContracts1.V1.Projects.ProtectionBypass.Request.UpdateQuery,
        _ request: VercelContracts1.V1.Projects.ProtectionBypass.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.ProtectionBypass.Reply.Update {
        try await self.contract.v1.projects.protectionBypass.update(idOrName: self.idOrName, query, request)
    }
}
