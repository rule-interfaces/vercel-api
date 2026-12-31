public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel.Path.V2.Connect {
    public struct Connector: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V2.Connect {
    public func connector(_ connector: String) -> Vercel.Path.V2.Connect.Connector { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V2.Connect.Connector {
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        triggers: Bool? = nil,
        triggerVerificationInput: JSON? = nil,
        triggerRegistrationInput: JSON? = nil,
        events: [String]? = nil,
        mcpEventsUiVisibility: VercelContracts5.V2.Connect.Connectors.Request.Update.McpEventsUiVisibility? = nil,
        data: Vercel.ConnectConnectorUpdateData? = nil,
        icon: String? = nil,
        backgroundColor: String? = nil,
        accentColor: String? = nil,
        uid: String? = nil,
        name: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorUpdateResult {
        try await self.contract.v2.connect.connectors.update(
            connector: self.connector,
            VercelContracts5.V2.Connect.Connectors.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Connect.Connectors.Request.Update(
                triggers: triggers,
                triggerVerificationInput: triggerVerificationInput,
                triggerRegistrationInput: triggerRegistrationInput,
                events: events,
                mcpEventsUiVisibility: mcpEventsUiVisibility,
                data: data,
                icon: icon,
                backgroundColor: backgroundColor,
                accentColor: accentColor,
                uid: uid,
                name: name
            )
        )
    }
}
