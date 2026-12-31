public import JSON
public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_3

extension Vercel.Path.V1.Connect {
    public struct Connectors: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Connect {
    public var connectors: Vercel.Path.V1.Connect.Connectors { .init(contract: contract) }
}

extension Vercel.Path.V1.Connect.Connectors {
    public func create(
        data: Vercel.ConnectConnectorCreateData,
        teamId: String? = nil,
        slug: String? = nil,
        icon: String? = nil,
        backgroundColor: String? = nil,
        accentColor: String? = nil,
        type: String? = nil,
        service: String? = nil,
        connectionMethod: String? = nil,
        params: [String: String]? = nil,
        target: String? = nil,
        uid: String? = nil,
        name: String? = nil,
        projectId: String? = nil,
        environments: [VercelContracts1.V1.Connect.Connectors.Request.Create.Environments]? = nil,
        triggers: Bool? = nil,
        triggerType: String? = nil,
        triggerVerificationInput: JSON? = nil,
        triggerRegistrationInput: JSON? = nil,
        triggerDestination: VercelContracts1.V1.Connect.Connectors.Request.Create.TriggerDestination? = nil,
        events: [String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorCreateResult {
        try await self.contract.v1.connect.connectors.create(
            VercelContracts1.V1.Connect.Connectors.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Connect.Connectors.Request.Create(
                data: data,
                icon: icon,
                backgroundColor: backgroundColor,
                accentColor: accentColor,
                type: type,
                service: service,
                connectionMethod: connectionMethod,
                params: params,
                target: target,
                uid: uid,
                name: name,
                projectId: projectId,
                environments: environments,
                triggers: triggers,
                triggerType: triggerType,
                triggerVerificationInput: triggerVerificationInput,
                triggerRegistrationInput: triggerRegistrationInput,
                triggerDestination: triggerDestination,
                events: events
            )
        )
    }
}
