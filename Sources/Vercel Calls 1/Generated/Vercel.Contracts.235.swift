public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.RollingRelease {
    public struct Billing: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.RollingRelease {
    public var billing: Vercel.Path.V1.Project.RollingRelease.Billing { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.RollingRelease.Billing {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Billing.Reply.Get {
        try await self.contract.v1.projects.rollingRelease.billing.get(idOrName: self.idOrName, VercelContracts1.V1.Projects.RollingRelease.Billing.Request.GetQuery(teamId: teamId, slug: slug))
    }
}
