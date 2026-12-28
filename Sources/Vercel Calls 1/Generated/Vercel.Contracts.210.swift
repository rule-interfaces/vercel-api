import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1 {
    public struct Perimeter: Sendable {
        package let contract: VercelContracts.API
        package let perimeterId: String
    }
}

extension Vercel.Path.V1 {
    public func perimeter(_ perimeterId: String) -> Vercel.Path.V1.Perimeter { .init(contract: contract, perimeterId: perimeterId) }
}

extension Vercel.Path.V1.Perimeter {
    public func rollback(_ query: VercelContracts4.V1.Perimeters.Request.RollbackQuery, _ request: VercelContracts4.V1.Perimeters.Request.Rollback) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.rollback(perimeterId: self.perimeterId, query, request)
    }

    public func rename(_ query: VercelContracts4.V1.Perimeters.Request.RenameQuery, _ request: VercelContracts4.V1.Perimeters.Request.Rename) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.rename(perimeterId: self.perimeterId, query, request)
    }

    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.get(perimeterId: self.perimeterId, VercelContracts4.V1.Perimeters.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func replace(_ query: VercelContracts4.V1.Perimeters.Request.ReplaceQuery, _ request: VercelContracts4.V1.Perimeters.Request.Replace) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.replace(perimeterId: self.perimeterId, query, request)
    }

    public func delete(previousVersion: Int64, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.perimeters.delete(perimeterId: self.perimeterId, VercelContracts4.V1.Perimeters.Request.DeleteQuery(previousVersion: previousVersion, teamId: teamId, slug: slug))
    }
}
