import Vercel_Contracts_20
import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Tlds {
    public struct Supported: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Tlds {
    public var supported: Vercel.Path.V1.Registrar.Tlds.Supported { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Tlds.Supported {
    public func list(teamId: String? = nil) async throws(Vercel.Failure) -> [String] {
        try await self.contract.v1.registrar.tlds.supported.list(VercelContracts5.V1.Registrar.Tlds.Supported.Request.ListQuery(teamId: teamId))
    }
}
