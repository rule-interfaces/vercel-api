public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_2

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
        teamId: String? = nil,
        slug: String? = nil,
        revoke: Vercel.Revoke? = nil,
        generate: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.Generate? = nil,
        update: VercelContracts2.V1.Projects.ProtectionBypass.Request.Update.UpdateValue? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.ProtectionBypass.Reply.Update {
        try await self.contract.v1.projects.protectionBypass.update(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.ProtectionBypass.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.ProtectionBypass.Request.Update(revoke: revoke, generate: generate, update: update)
        )
    }
}
