public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel.Path.V1.Connect {
    public struct TokenStep: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect {
    public func token(_ connector: String) -> Vercel.Path.V1.Connect.TokenStep { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.TokenStep {
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        subject: Vercel.Subject? = nil,
        installationId: String? = nil,
        audience: [String]? = nil,
        scopes: [String]? = nil,
        resources: [String]? = nil,
        authorizationDetails: [Vercel.AuthorizationDetails]? = nil,
        validityBufferMs: Double? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Connect.Token.Reply.Update {
        try await self.contract.v1.connect.token.update(
            connector: self.connector,
            VercelContracts1.V1.Connect.Token.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Connect.Token.Request.Update(
                subject: subject,
                installationId: installationId,
                audience: audience,
                scopes: scopes,
                resources: resources,
                authorizationDetails: authorizationDetails,
                validityBufferMs: validityBufferMs
            )
        )
    }
}
