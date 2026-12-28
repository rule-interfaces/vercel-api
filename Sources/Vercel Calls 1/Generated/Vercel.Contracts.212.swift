import Vercel_Contracts_20
import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Perimeter {
    public struct Version: Sendable {
        package let contract: VercelContracts.API
        package let perimeterId: String
        package let number: Int64
    }
}

extension Vercel.Path.V1.Perimeter {
    public func version(_ number: Int64) -> Vercel.Path.V1.Perimeter.Version { .init(contract: contract, perimeterId: perimeterId, number: number) }
}

extension Vercel.Path.V1.Perimeter.Version {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.versions.get(perimeterId: self.perimeterId, number: self.number, VercelContracts4.V1.Perimeters.Versions.Request.GetQuery(teamId: teamId, slug: slug))
    }
}
