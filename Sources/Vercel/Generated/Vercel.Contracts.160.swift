public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1

extension Vercel.Path.V2.Project {
    public struct Checks: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V2.Project {
    public var checks: Vercel.Path.V2.Project.Checks { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V2.Project.Checks {
    public func list(
        blocks: VercelContracts5.V2.Projects.Checks.Request.ListQuery.Blocks? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.Checks.Reply.List {
        try await self.contract.v2.projects.checks.list(idOrName: self.idOrName, VercelContracts5.V2.Projects.Checks.Request.ListQuery(blocks: blocks, teamId: teamId, slug: slug))
    }

    public func create(
        name: String,
        requires: VercelContracts5.V2.Projects.Checks.Request.Create.Requires,
        teamId: String? = nil,
        slug: String? = nil,
        isRerequestable: Bool? = nil,
        targets: [String]? = nil,
        blocks: VercelContracts5.V2.Projects.Checks.Request.Create.Blocks? = nil,
        source: VercelContracts5.V2.Projects.Checks.Request.Create.Source? = nil,
        timeout: Double? = nil
    ) async throws(Vercel.Failure) -> Vercel.Checks2 {
        try await self.contract.v2.projects.checks.create(
            idOrName: self.idOrName,
            VercelContracts5.V2.Projects.Checks.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Projects.Checks.Request.Create(name: name, requires: requires, isRerequestable: isRerequestable, targets: targets, blocks: blocks, source: source, timeout: timeout)
        )
    }
}
