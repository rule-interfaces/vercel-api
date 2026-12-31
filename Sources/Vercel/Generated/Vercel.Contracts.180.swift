public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V3.User {
    public struct Tokens: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3.User {
    public var tokens: Vercel.Path.V3.User.Tokens { .init(contract: contract) }
}

extension Vercel.Path.V3.User.Tokens {
    public func create(
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        expiresAt: Double? = nil,
        projectId: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V3.User.Tokens.Reply.Create {
        try await self.contract.v3.user.tokens.create(
            VercelContracts6.V3.User.Tokens.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V3.User.Tokens.Request.Create(name: name, expiresAt: expiresAt, projectId: projectId)
        )
    }
}
