public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel.Path.V1.Connect {
    public struct AuthorizeStep: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect {
    public func authorize(_ connector: String) -> Vercel.Path.V1.Connect.AuthorizeStep { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.AuthorizeStep {
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        subject: Vercel.Subject? = nil,
        installationId: String? = nil,
        audience: [String]? = nil,
        scopes: [String]? = nil,
        resources: [String]? = nil,
        authorizationDetails: [Vercel.AuthorizationDetails]? = nil,
        validityBufferMs: Double? = nil,
        returnUrl: String? = nil,
        webhook: String? = nil,
        prompt: String? = nil,
        deviceCode: Bool? = nil,
        expiresInMs: Double? = nil,
        additionalParams: [String: String]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Connect.Authorize.Reply.Update {
        try await self.contract.v1.connect.authorize.update(
            connector: self.connector,
            VercelContracts1.V1.Connect.Authorize.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Connect.Authorize.Request.Update(
                subject: subject,
                installationId: installationId,
                audience: audience,
                scopes: scopes,
                resources: resources,
                authorizationDetails: authorizationDetails,
                validityBufferMs: validityBufferMs,
                returnUrl: returnUrl,
                webhook: webhook,
                prompt: prompt,
                deviceCode: deviceCode,
                expiresInMs: expiresInMs,
                additionalParams: additionalParams
            )
        )
    }
}
