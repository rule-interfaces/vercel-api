import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Microfrontends: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var microfrontends: Vercel.Path.V1.Project.Microfrontends { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Microfrontends {
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        microfrontendsGroupId: String? = nil,
        enabled: Bool? = nil,
        isDefaultApp: Bool? = nil,
        defaultRoute: String? = nil,
        routeObservabilityToThisProject: Bool? = nil,
        doNotRouteWithMicrofrontendsRouting: Bool? = nil,
        doNotInheritDefaultAppManagedRules: Bool? = nil,
        inheritStandardProtectionAsAll: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v1.projects.microfrontends.update(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Microfrontends.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Microfrontends.Request.Update(
                microfrontendsGroupId: microfrontendsGroupId,
                enabled: enabled,
                isDefaultApp: isDefaultApp,
                defaultRoute: defaultRoute,
                routeObservabilityToThisProject: routeObservabilityToThisProject,
                doNotRouteWithMicrofrontendsRouting: doNotRouteWithMicrofrontendsRouting,
                doNotInheritDefaultAppManagedRules: doNotInheritDefaultAppManagedRules,
                inheritStandardProtectionAsAll: inheritStandardProtectionAsAll
            )
        )
    }
}
