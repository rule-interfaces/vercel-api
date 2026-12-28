public import Vercel_Types

extension Vercel.Path.V1.Microfrontends {
    public struct GroupStep: Sendable {
        package let contract: VercelContracts.API
        package let groupId: String
    }
}

extension Vercel.Path.V1.Microfrontends {
    public func group(_ groupId: String) -> Vercel.Path.V1.Microfrontends.GroupStep { .init(contract: contract, groupId: groupId) }
}
