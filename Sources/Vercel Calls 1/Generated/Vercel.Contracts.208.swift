public import Coder
public import IETF_RFC_3986
public import Vercel_Contracts_5
import Vercel_Contracts_7

extension Vercel.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var webhooks: Vercel.Path.V1.Webhooks { .init(contract: contract) }
}

extension Vercel.Path.V1.Webhooks {
    public func list(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Webhooks.Reply.List {
        try await self.contract.v1.webhooks.list(VercelContracts5.V1.Webhooks.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        events: [String],
        teamId: String? = nil,
        slug: String? = nil,
        projectIds: [String]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Webhooks.Reply.Create {
        try await self.contract.v1.webhooks.create(
            VercelContracts5.V1.Webhooks.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V1.Webhooks.Request.Create(url: url, events: events, projectIds: projectIds)
        )
    }
}
