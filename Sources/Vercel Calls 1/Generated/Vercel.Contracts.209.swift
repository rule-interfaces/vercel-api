public import JSON
import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_3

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
    public func rollback(previousVersion: Int64, sourceVersion: Int64, teamId: String? = nil, slug: String? = nil, description: String? = nil) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.rollback(
            perimeterId: self.perimeterId,
            VercelContracts1.V1.Perimeters.Request.RollbackQuery(previousVersion: previousVersion, teamId: teamId, slug: slug),
            VercelContracts1.V1.Perimeters.Request.Rollback(sourceVersion: sourceVersion, description: description)
        )
    }

    public func rename(previousVersion: Int64, name: String, teamId: String? = nil, slug: String? = nil, description: String? = nil) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.rename(
            perimeterId: self.perimeterId,
            VercelContracts1.V1.Perimeters.Request.RenameQuery(previousVersion: previousVersion, teamId: teamId, slug: slug),
            VercelContracts1.V1.Perimeters.Request.Rename(name: name, description: description)
        )
    }

    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.get(perimeterId: self.perimeterId, VercelContracts1.V1.Perimeters.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func replace(
        previousVersion: Int64,
        authorizedWorkloads: [Vercel.AuthorizedWorkloads],
        defaultRoute: Vercel.DefaultRoute2,
        teamId: String? = nil,
        slug: String? = nil,
        policy: JSON? = nil,
        routes: [Vercel.Routes]? = nil,
        description: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.replace(
            perimeterId: self.perimeterId,
            VercelContracts1.V1.Perimeters.Request.ReplaceQuery(previousVersion: previousVersion, teamId: teamId, slug: slug),
            VercelContracts1.V1.Perimeters.Request.Replace(authorizedWorkloads: authorizedWorkloads, defaultRoute: defaultRoute, policy: policy, routes: routes, description: description)
        )
    }

    public func delete(previousVersion: Int64, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.perimeters.delete(perimeterId: self.perimeterId, VercelContracts1.V1.Perimeters.Request.DeleteQuery(previousVersion: previousVersion, teamId: teamId, slug: slug))
    }
}
