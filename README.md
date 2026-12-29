# vercel-api

An unofficial interface for the Vercel API. Not affiliated with or endorsed by Vercel.

The Vercel REST API in Swift, generated from Vercel's own OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/vercel-api", branch: "main")`
- `.product(name: "Vercel", package: "vercel-api")`
- `.product(name: "Vercel HTTP Client", package: "vercel-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Vercel Test Support", package: "vercel-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Vercel` (library)
- `Vercel HTTP Client` (library)
- `Vercel Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `VercelContracts1.V1.AccessGroups`

- `get(idOrName:_:)`: `GET /v1/access-groups/{idOrName}`
- `update(idOrName:_:_:)`: `POST /v1/access-groups/{idOrName}`
- `delete(idOrName:_:)`: `DELETE /v1/access-groups/{idOrName}`
- `list(_:)`: `GET /v1/access-groups`
- `create(_:_:)`: `POST /v1/access-groups`

### `VercelContracts1.V1.AccessGroups.Members`

- `list(idOrName:_:)`: `GET /v1/access-groups/{idOrName}/members`

### `VercelContracts1.V1.AccessGroups.Projects`

- `list(idOrName:_:)`: `GET /v1/access-groups/{idOrName}/projects`
- `create(idOrName:_:_:)`: `POST /v1/access-groups/{idOrName}/projects`
- `get(idOrName:projectId:_:)`: `GET /v1/access-groups/{idOrName}/projects/{projectId}`
- `update(idOrName:projectId:_:_:)`: `PATCH /v1/access-groups/{idOrName}/projects/{projectId}`
- `delete(idOrName:projectId:_:)`: `DELETE /v1/access-groups/{idOrName}/projects/{projectId}`

### `VercelContracts1.V1.AiGateway.Routers`

- `list(_:)`: `GET /v1/ai-gateway/routers`

### `VercelContracts1.V1.Billing.Buy`

- `create(_:_:)`: `POST /v1/billing/buy`

### `VercelContracts1.V1.Billing.Charges`

- `list(_:)`: `GET /v1/billing/charges`

### `VercelContracts1.V1.BulkRedirects`

- `list(_:)`: `GET /v1/bulk-redirects`
- `replace(_:_:)`: `PUT /v1/bulk-redirects`
- `update(_:_:)`: `PATCH /v1/bulk-redirects`
- `delete(_:_:)`: `DELETE /v1/bulk-redirects`

### `VercelContracts1.V1.BulkRedirects.Restore`

- `create(_:_:)`: `POST /v1/bulk-redirects/restore`

### `VercelContracts1.V1.BulkRedirects.Versions`

- `list(_:)`: `GET /v1/bulk-redirects/versions`
- `create(_:_:)`: `POST /v1/bulk-redirects/versions`

### `VercelContracts1.V1.Connect.Authorize`

- `update(connector:_:_:)`: `POST /v1/connect/authorize/{connector}`

### `VercelContracts1.V1.Connect.Connectors`

- `get(connector:_:)`: `GET /v1/connect/connectors/{connector}`
- `delete(connector:_:)`: `DELETE /v1/connect/connectors/{connector}`
- `create(_:_:)`: `POST /v1/connect/connectors`

### `VercelContracts1.V1.Connect.Connectors.Managed.Eject`

- `create(connector:_:)`: `POST /v1/connect/connectors/{connector}/managed/eject`

### `VercelContracts1.V1.Connect.Connectors.Projects`

- `get(connector:projectId:_:)`: `GET /v1/connect/connectors/{connector}/projects/{projectId}`
- `update(connector:projectId:_:_:)`: `POST /v1/connect/connectors/{connector}/projects/{projectId}`
- `delete(connector:projectId:_:)`: `DELETE /v1/connect/connectors/{connector}/projects/{projectId}`

### `VercelContracts1.V1.Connect.Connectors.Projects.Environments`

- `delete(connector:projectId:environment:_:)`: `DELETE /v1/connect/connectors/{connector}/projects/{projectId}/environments/{environment}`

### `VercelContracts1.V1.Connect.Connectors.TriggerDestinations`

- `update(connector:_:_:)`: `PATCH /v1/connect/connectors/{connector}/trigger-destinations`

### `VercelContracts1.V1.Connect.Networks`

- `list(_:)`: `GET /v1/connect/networks`
- `create(_:_:)`: `POST /v1/connect/networks`
- `get(networkId:_:)`: `GET /v1/connect/networks/{networkId}`
- `update(networkId:_:_:)`: `PATCH /v1/connect/networks/{networkId}`
- `delete(networkId:_:)`: `DELETE /v1/connect/networks/{networkId}`

### `VercelContracts1.V1.Connect.Token`

- `update(connector:_:_:)`: `POST /v1/connect/token/{connector}`

### `VercelContracts1.V1.Deployments.Checks`

- `list(deploymentId:_:)`: `GET /v1/deployments/{deploymentId}/checks`
- `create(deploymentId:_:_:)`: `POST /v1/deployments/{deploymentId}/checks`
- `get(deploymentId:checkId:_:)`: `GET /v1/deployments/{deploymentId}/checks/{checkId}`
- `update(deploymentId:checkId:_:_:)`: `PATCH /v1/deployments/{deploymentId}/checks/{checkId}`
- `rerequest(deploymentId:checkId:_:)`: `POST /v1/deployments/{deploymentId}/checks/{checkId}/rerequest`

### `VercelContracts1.V1.Deployments.FeatureFlags`

- `list(deploymentId:_:)`: `GET /v1/deployments/{deploymentId}/feature-flags`

### `VercelContracts1.V1.Deployments.Integrations.Resources.Actions`

- `update(deploymentId:integrationConfigurationId:resourceId:action:_:)`: `PATCH /v1/deployments/{deploymentId}/integrations/{integrationConfigurationId}/resources/{resourceId}/actions/{action}`

### `VercelContracts1.V1.Networking.Networks.Privatelink.Endpoints`

- `list(networkId:_:)`: `GET /v1/networking/networks/{networkId}/privatelink/endpoints`
- `create(networkId:_:_:)`: `POST /v1/networking/networks/{networkId}/privatelink/endpoints`
- `get(networkId:endpointId:_:)`: `GET /v1/networking/networks/{networkId}/privatelink/endpoints/{endpointId}`
- `update(networkId:endpointId:_:_:)`: `PATCH /v1/networking/networks/{networkId}/privatelink/endpoints/{endpointId}`
- `delete(networkId:endpointId:_:)`: `DELETE /v1/networking/networks/{networkId}/privatelink/endpoints/{endpointId}`

### `VercelContracts1.V1.Networking.Privatelink.Endpoints`

- `list(_:)`: `GET /v1/networking/privatelink/endpoints`
- `create(_:_:)`: `POST /v1/networking/privatelink/endpoints`
- `get(endpointId:_:)`: `GET /v1/networking/privatelink/endpoints/{endpointId}`
- `update(endpointId:_:_:)`: `PATCH /v1/networking/privatelink/endpoints/{endpointId}`
- `delete(endpointId:_:)`: `DELETE /v1/networking/privatelink/endpoints/{endpointId}`

### `VercelContracts1.V1.Observability.Manage.Configuration.Projects`

- `list(_:)`: `GET /v1/observability/manage/configuration/projects`
- `replace(projectIdOrName:_:_:)`: `PUT /v1/observability/manage/configuration/projects/{projectIdOrName}`

### `VercelContracts1.V1.Observability.Metrics`

- `create(_:_:)`: `POST /v1/observability/metrics`

### `VercelContracts1.V1.Observability.Metrics.Attributes`

- `list(_:)`: `GET /v1/observability/metrics/attributes`

### `VercelContracts1.V1.Observability.Metrics.Metadata`

- `get(_:)`: `GET /v1/observability/metrics/metadata`
- `replace(_:_:)`: `PUT /v1/observability/metrics/metadata`
- `delete(_:)`: `DELETE /v1/observability/metrics/metadata`

### `VercelContracts1.V1.Observability.Metrics.Schema`

- `get(_:)`: `GET /v1/observability/metrics/schema`

### `VercelContracts1.V1.Perimeters`

- `list(_:)`: `GET /v1/perimeters`
- `create(_:_:)`: `POST /v1/perimeters`
- `rollback(perimeterId:_:_:)`: `POST /v1/perimeters/{perimeterId}/rollback`
- `rename(perimeterId:_:_:)`: `POST /v1/perimeters/{perimeterId}/rename`
- `get(perimeterId:_:)`: `GET /v1/perimeters/{perimeterId}`
- `replace(perimeterId:_:_:)`: `PUT /v1/perimeters/{perimeterId}`
- `delete(perimeterId:_:)`: `DELETE /v1/perimeters/{perimeterId}`

### `VercelContracts1.V1.Perimeters.Versions`

- `list(perimeterId:_:)`: `GET /v1/perimeters/{perimeterId}/versions`
- `get(perimeterId:number:_:)`: `GET /v1/perimeters/{perimeterId}/versions/{number}`

### `VercelContracts2.V1.Domains.ProjectDomains`

- `list(domain:_:)`: `GET /v1/domains/{domain}/project-domains`

### `VercelContracts2.V1.Domains.Records`

- `update(recordId:_:_:)`: `PATCH /v1/domains/records/{recordId}`

### `VercelContracts2.V1.Drains`

- `list(_:)`: `GET /v1/drains`
- `create(_:_:)`: `POST /v1/drains`
- `get(id:_:)`: `GET /v1/drains/{id}`
- `update(id:_:_:)`: `PATCH /v1/drains/{id}`
- `delete(id:_:)`: `DELETE /v1/drains/{id}`

### `VercelContracts2.V1.Drains.Test`

- `create(_:_:)`: `POST /v1/drains/test`

### `VercelContracts2.V1.LogDrains`

- `get(id:_:)`: `GET /v1/log-drains/{id}`
- `delete(id:_:)`: `DELETE /v1/log-drains/{id}`
- `list(_:)`: `GET /v1/log-drains`
- `create(_:_:)`: `POST /v1/log-drains`

### `VercelContracts2.V1.Projects`

- `token(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/token`
- `pause(idOrName:_:)`: `POST /v1/projects/{idOrName}/pause`
- `unpause(idOrName:_:)`: `POST /v1/projects/{idOrName}/unpause`

### `VercelContracts2.V1.Projects.Avatar`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/avatar`
- `delete(idOrName:_:)`: `DELETE /v1/projects/{idOrName}/avatar`

### `VercelContracts2.V1.Projects.Daemons`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/daemons`

### `VercelContracts2.V1.Projects.Daemons.Instances`

- `replace(idOrName:daemonName:_:_:)`: `PUT /v1/projects/{idOrName}/daemons/{daemonName}/instances`
- `restart(idOrName:daemonName:instanceId:_:)`: `POST /v1/projects/{idOrName}/daemons/{daemonName}/instances/{instanceId}/restart`

### `VercelContracts2.V1.Projects.Deployments.RuntimeLogs`

- `get(idOrName:deploymentId:_:)`: `GET /v1/projects/{idOrName}/deployments/{deploymentId}/runtime-logs`

### `VercelContracts2.V1.Projects.Domains`

- `move(idOrName:domain:_:_:)`: `POST /v1/projects/{idOrName}/domains/{domain}/move`

### `VercelContracts2.V1.Projects.Env`

- `get(idOrName:id:_:)`: `GET /v1/projects/{idOrName}/env/{id}`
- `delete(idOrName:_:_:)`: `DELETE /v1/projects/{idOrName}/env`

### `VercelContracts2.V1.Projects.FeatureFlags.Connections`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/connections`
- `replace(idOrName:_:_:)`: `PUT /v1/projects/{idOrName}/feature-flags/connections`
- `delete(idOrName:consumerProjectId:_:)`: `DELETE /v1/projects/{idOrName}/feature-flags/connections/{consumerProjectId}`

### `VercelContracts2.V1.Projects.FeatureFlags.Flags`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/flags`
- `replace(idOrName:_:_:)`: `PUT /v1/projects/{idOrName}/feature-flags/flags`
- `get(idOrName:flagIdOrSlug:_:)`: `GET /v1/projects/{idOrName}/feature-flags/flags/{flagIdOrSlug}`
- `update(idOrName:flagIdOrSlug:_:_:)`: `PATCH /v1/projects/{idOrName}/feature-flags/flags/{flagIdOrSlug}`
- `delete(idOrName:flagIdOrSlug:_:)`: `DELETE /v1/projects/{idOrName}/feature-flags/flags/{flagIdOrSlug}`

### `VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions`

- `list(idOrName:flagIdOrSlug:_:)`: `GET /v1/projects/{idOrName}/feature-flags/flags/{flagIdOrSlug}/versions`

### `VercelContracts2.V1.Projects.FeatureFlags.Labels`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/labels`

### `VercelContracts2.V1.Projects.FeatureFlags.Labels.Counts`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/labels/counts`

### `VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/feature-flags/labels/lookup`

### `VercelContracts2.V1.Projects.FeatureFlags.Overrides.Sign`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/feature-flags/overrides/sign`

### `VercelContracts2.V1.Projects.FeatureFlags.SdkKeys`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/sdk-keys`
- `replace(idOrName:_:_:)`: `PUT /v1/projects/{idOrName}/feature-flags/sdk-keys`
- `delete(idOrName:hashKey:_:)`: `DELETE /v1/projects/{idOrName}/feature-flags/sdk-keys/{hashKey}`

### `VercelContracts2.V1.Projects.FeatureFlags.Segments`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/segments`
- `replace(idOrName:_:_:)`: `PUT /v1/projects/{idOrName}/feature-flags/segments`
- `get(idOrName:segmentIdOrSlug:_:)`: `GET /v1/projects/{idOrName}/feature-flags/segments/{segmentIdOrSlug}`
- `update(idOrName:segmentIdOrSlug:_:_:)`: `PATCH /v1/projects/{idOrName}/feature-flags/segments/{segmentIdOrSlug}`
- `delete(idOrName:segmentIdOrSlug:_:)`: `DELETE /v1/projects/{idOrName}/feature-flags/segments/{segmentIdOrSlug}`

### `VercelContracts2.V1.Projects.FeatureFlags.Settings`

- `get(idOrName:_:)`: `GET /v1/projects/{idOrName}/feature-flags/settings`
- `update(idOrName:_:_:)`: `PATCH /v1/projects/{idOrName}/feature-flags/settings`

### `VercelContracts2.V1.Projects.Members`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/members`
- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/members`
- `delete(idOrName:uid:_:)`: `DELETE /v1/projects/{idOrName}/members/{uid}`

### `VercelContracts2.V1.Projects.Microfrontends`

- `update(idOrName:_:_:)`: `PATCH /v1/projects/{idOrName}/microfrontends`

### `VercelContracts2.V1.Projects.Promote.Aliases`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/promote/aliases`

### `VercelContracts2.V1.Projects.ProtectionBypass`

- `update(idOrName:_:_:)`: `PATCH /v1/projects/{idOrName}/protection-bypass`

### `VercelContracts2.V1.Projects.Rollback`

- `update(idOrName:deploymentId:_:)`: `POST /v1/projects/{idOrName}/rollback/{deploymentId}`

### `VercelContracts2.V1.Projects.Rollback.UpdateDescription`

- `update(idOrName:deploymentId:_:)`: `PATCH /v1/projects/{idOrName}/rollback/{deploymentId}/update-description`

### `VercelContracts2.V1.Projects.RollingRelease`

- `get(idOrName:_:)`: `GET /v1/projects/{idOrName}/rolling-release`

### `VercelContracts2.V1.Projects.RollingRelease.ApproveStage`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/rolling-release/approve-stage`

### `VercelContracts2.V1.Projects.RollingRelease.Billing`

- `get(idOrName:_:)`: `GET /v1/projects/{idOrName}/rolling-release/billing`

### `VercelContracts2.V1.Projects.RollingRelease.Complete`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/rolling-release/complete`

### `VercelContracts2.V1.Projects.RollingRelease.Config`

- `get(idOrName:_:)`: `GET /v1/projects/{idOrName}/rolling-release/config`
- `update(idOrName:_:)`: `PATCH /v1/projects/{idOrName}/rolling-release/config`
- `delete(idOrName:_:)`: `DELETE /v1/projects/{idOrName}/rolling-release/config`

### `VercelContracts2.V1.Projects.RollingRelease.Start`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/rolling-release/start`

### `VercelContracts2.V1.Projects.Routes`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/routes`
- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/routes`
- `replace(idOrName:_:_:)`: `PUT /v1/projects/{idOrName}/routes`
- `delete(idOrName:_:_:)`: `DELETE /v1/projects/{idOrName}/routes`
- `update(idOrName:routeId:_:_:)`: `PATCH /v1/projects/{idOrName}/routes/{routeId}`

### `VercelContracts2.V1.Projects.Routes.Generate`

- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/routes/generate`

### `VercelContracts2.V1.Projects.Routes.Versions`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/routes/versions`
- `create(idOrName:_:_:)`: `POST /v1/projects/{idOrName}/routes/versions`

### `VercelContracts2.V1.Projects.SharedConnectLinks`

- `update(idOrName:_:_:)`: `PATCH /v1/projects/{idOrName}/shared-connect-links`

### `VercelContracts2.V1.Projects.Traces`

- `list(_:)`: `GET /v1/projects/traces`

### `VercelContracts2.V1.Projects.Traces.Session`

- `create(_:_:)`: `POST /v1/projects/traces/session`

### `VercelContracts2.V1.Projects.TrustedSources`

- `list(idOrName:_:)`: `GET /v1/projects/{idOrName}/trusted-sources`
- `update(idOrName:_:_:)`: `PATCH /v1/projects/{idOrName}/trusted-sources`

### `VercelContracts2.V1.Registrar.Domains`

- `buyDomain(domain:_:_:)`: `POST /v1/registrar/domains/{domain}/buy`
- `renew(domain:_:_:)`: `POST /v1/registrar/domains/{domain}/renew`

### `VercelContracts2.V1.Registrar.Domains.AuthCode`

- `get(domain:_:)`: `GET /v1/registrar/domains/{domain}/auth-code`

### `VercelContracts2.V1.Registrar.Domains.AutoRenew`

- `update(domain:_:_:)`: `PATCH /v1/registrar/domains/{domain}/auto-renew`

### `VercelContracts2.V1.Registrar.Domains.Availability`

- `get(domain:_:)`: `GET /v1/registrar/domains/{domain}/availability`
- `create(_:_:)`: `POST /v1/registrar/domains/availability`

### `VercelContracts2.V1.Registrar.Domains.Buy`

- `create(_:_:)`: `POST /v1/registrar/domains/buy`

### `VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema`

- `get(domain:_:)`: `GET /v1/registrar/domains/{domain}/contact-info/schema`

### `VercelContracts2.V1.Registrar.Domains.ContactVerification`

- `get(domain:_:)`: `GET /v1/registrar/domains/{domain}/contact-verification`

### `VercelContracts2.V1.Registrar.Domains.Nameservers`

- `update(domain:_:_:)`: `PATCH /v1/registrar/domains/{domain}/nameservers`

### `VercelContracts2.V1.Registrar.Domains.Price`

- `get(domain:_:)`: `GET /v1/registrar/domains/{domain}/price`
- `create(_:_:)`: `POST /v1/registrar/domains/price`

### `VercelContracts2.V1.Registrar.Domains.Search`

- `create(_:_:)`: `POST /v1/registrar/domains/search`

### `VercelContracts2.V1.Registrar.Domains.Transfer`

- `get(domain:_:)`: `GET /v1/registrar/domains/{domain}/transfer`
- `create(domain:_:_:)`: `POST /v1/registrar/domains/{domain}/transfer`

### `VercelContracts2.V1.Registrar.Orders`

- `get(orderId:_:)`: `GET /v1/registrar/orders/{orderId}`

### `VercelContracts2.V1.Registrar.Tlds`

- `get(tld:_:)`: `GET /v1/registrar/tlds/{tld}`

### `VercelContracts2.V1.Registrar.Tlds.Price`

- `get(tld:_:)`: `GET /v1/registrar/tlds/{tld}/price`

### `VercelContracts2.V1.Registrar.Tlds.Supported`

- `list(_:)`: `GET /v1/registrar/tlds/supported`

### `VercelContracts3.V1.ApiKeys`

- `create(_:)`: `POST /v1/api-keys`

### `VercelContracts3.V1.ApiKeys.Quota`

- `update(apiKeyId:_:)`: `PATCH /v1/api-keys/{apiKeyId}/quota`

### `VercelContracts3.V1.Drives`

- `list(_:)`: `GET /v1/drives`
- `get(name:_:)`: `GET /v1/drives/{name}`
- `update(name:_:_:)`: `POST /v1/drives/{name}`
- `delete(name:_:)`: `DELETE /v1/drives/{name}`
- `fork(name:_:_:)`: `POST /v1/drives/{name}/fork`

### `VercelContracts3.V1.Drives.Fs.Batch`

- `create(name:_:_:)`: `POST /v1/drives/{name}/fs/batch`

### `VercelContracts3.V1.Drives.Fs.Capabilities`

- `get(name:_:)`: `GET /v1/drives/{name}/fs/capabilities`

### `VercelContracts3.V1.Drives.Fs.Export`

- `get(name:_:)`: `GET /v1/drives/{name}/fs/export`

### `VercelContracts3.V1.Drives.Fs.Flush`

- `create(name:_:)`: `POST /v1/drives/{name}/fs/flush`

### `VercelContracts3.V1.Drives.Fs.Import`

- `create(name:_:_:)`: `POST /v1/drives/{name}/fs/import`

### `VercelContracts3.V1.Drives.Fs.List`

- `get(name:_:)`: `GET /v1/drives/{name}/fs/list`

### `VercelContracts3.V1.Drives.Fs.Read`

- `get(name:_:)`: `GET /v1/drives/{name}/fs/read`

### `VercelContracts3.V1.Drives.Fs.Rename`

- `create(name:_:_:)`: `POST /v1/drives/{name}/fs/rename`

### `VercelContracts3.V1.Drives.Fs.Rm`

- `create(name:_:_:)`: `POST /v1/drives/{name}/fs/rm`

### `VercelContracts3.V1.Drives.Fs.Stat`

- `get(name:_:)`: `GET /v1/drives/{name}/fs/stat`

### `VercelContracts3.V1.Drives.Fs.Write`

- `create(name:_:_:)`: `POST /v1/drives/{name}/fs/write`

### `VercelContracts3.V1.Drives.Snapshots`

- `fork(name:snapshotName:_:_:)`: `POST /v1/drives/{name}/snapshots/{snapshotName}/fork`
- `list(name:_:)`: `GET /v1/drives/{name}/snapshots`
- `create(name:_:_:)`: `POST /v1/drives/{name}/snapshots`
- `get(name:snapshotName:_:)`: `GET /v1/drives/{name}/snapshots/{snapshotName}`
- `delete(name:snapshotName:_:)`: `DELETE /v1/drives/{name}/snapshots/{snapshotName}`

### `VercelContracts3.V1.EdgeCache.DangerouslyDeleteBySrcImages`

- `create(_:_:)`: `POST /v1/edge-cache/dangerously-delete-by-src-images`

### `VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags`

- `create(_:_:)`: `POST /v1/edge-cache/dangerously-delete-by-tags`

### `VercelContracts3.V1.EdgeCache.InvalidateBySrcImages`

- `create(_:_:)`: `POST /v1/edge-cache/invalidate-by-src-images`

### `VercelContracts3.V1.EdgeCache.InvalidateByTags`

- `create(_:_:)`: `POST /v1/edge-cache/invalidate-by-tags`

### `VercelContracts3.V1.Env`

- `list(_:)`: `GET /v1/env`
- `create(_:_:)`: `POST /v1/env`
- `update(_:_:)`: `PATCH /v1/env`
- `delete(_:_:)`: `DELETE /v1/env`
- `get(id:_:)`: `GET /v1/env/{id}`

### `VercelContracts3.V1.Env.Unlink`

- `update(id:projectId:_:)`: `PATCH /v1/env/{id}/unlink/{projectId}`

### `VercelContracts3.V1.Events.Types`

- `list(_:)`: `GET /v1/events/types`

### `VercelContracts3.V1.GlobalConfig`

- `list(_:)`: `GET /v1/global-config`
- `create(_:_:)`: `POST /v1/global-config`
- `get(edgeConfigId:_:)`: `GET /v1/global-config/{edgeConfigId}`
- `replace(edgeConfigId:_:_:)`: `PUT /v1/global-config/{edgeConfigId}`
- `delete(edgeConfigId:_:)`: `DELETE /v1/global-config/{edgeConfigId}`

### `VercelContracts3.V1.GlobalConfig.Backups`

- `get(edgeConfigId:edgeConfigBackupVersionId:_:)`: `GET /v1/global-config/{edgeConfigId}/backups/{edgeConfigBackupVersionId}`
- `restore(edgeConfigId:edgeConfigBackupVersionId:_:)`: `POST /v1/global-config/{edgeConfigId}/backups/{edgeConfigBackupVersionId}/restore`
- `list(edgeConfigId:_:)`: `GET /v1/global-config/{edgeConfigId}/backups`

### `VercelContracts3.V1.GlobalConfig.Item`

- `get(edgeConfigId:edgeConfigItemKey:_:)`: `GET /v1/global-config/{edgeConfigId}/item/{edgeConfigItemKey}`

### `VercelContracts3.V1.GlobalConfig.Items`

- `list(edgeConfigId:_:)`: `GET /v1/global-config/{edgeConfigId}/items`
- `update(edgeConfigId:_:_:_:)`: `PATCH /v1/global-config/{edgeConfigId}/items`

### `VercelContracts3.V1.GlobalConfig.Schema`

- `get(edgeConfigId:_:)`: `GET /v1/global-config/{edgeConfigId}/schema`
- `create(edgeConfigId:_:_:)`: `POST /v1/global-config/{edgeConfigId}/schema`
- `delete(edgeConfigId:_:)`: `DELETE /v1/global-config/{edgeConfigId}/schema`

### `VercelContracts3.V1.GlobalConfig.Token`

- `get(edgeConfigId:token:_:)`: `GET /v1/global-config/{edgeConfigId}/token/{token}`
- `get(edgeConfigId:_:_:)`: `GET /v1/global-config/{edgeConfigId}/token`
- `create(edgeConfigId:_:_:)`: `POST /v1/global-config/{edgeConfigId}/token`

### `VercelContracts3.V1.GlobalConfig.Tokens`

- `list(edgeConfigId:_:)`: `GET /v1/global-config/{edgeConfigId}/tokens`
- `delete(edgeConfigId:_:_:)`: `DELETE /v1/global-config/{edgeConfigId}/tokens`

### `VercelContracts3.V1.Installations`

- `update(integrationConfigurationId:_:)`: `PATCH /v1/installations/{integrationConfigurationId}`
- `create(integrationConfigurationId:_:)`: `POST /v1/installations/{integrationConfigurationId}/events`

### `VercelContracts3.V1.Installations.Account`

- `get(integrationConfigurationId:)`: `GET /v1/installations/{integrationConfigurationId}/account`

### `VercelContracts3.V1.Installations.Billing`

- `submit(integrationConfigurationId:_:)`: `POST /v1/installations/{integrationConfigurationId}/billing`

### `VercelContracts3.V1.Installations.Billing.Balance`

- `create(integrationConfigurationId:_:)`: `POST /v1/installations/{integrationConfigurationId}/billing/balance`

### `VercelContracts3.V1.Installations.Billing.Finalize`

- `create(integrationConfigurationId:)`: `POST /v1/installations/{integrationConfigurationId}/billing/finalize`

### `VercelContracts3.V1.Installations.Billing.Invoices`

- `create(integrationConfigurationId:_:)`: `POST /v1/installations/{integrationConfigurationId}/billing/invoices`
- `get(integrationConfigurationId:invoiceId:)`: `GET /v1/installations/{integrationConfigurationId}/billing/invoices/{invoiceId}`
- `actions(integrationConfigurationId:invoiceId:_:)`: `POST /v1/installations/{integrationConfigurationId}/billing/invoices/{invoiceId}/actions`

### `VercelContracts3.V1.Installations.Credentials.Revoke`

- `create(integrationConfigurationId:_:)`: `POST /v1/installations/{integrationConfigurationId}/credentials/revoke`

### `VercelContracts3.V1.Installations.Credentials.Rotate`

- `create(integrationConfigurationId:_:)`: `POST /v1/installations/{integrationConfigurationId}/credentials/rotate`

### `VercelContracts3.V1.Installations.Member`

- `get(integrationConfigurationId:memberId:)`: `GET /v1/installations/{integrationConfigurationId}/member/{memberId}`

### `VercelContracts3.V1.Installations.Products.Resources.Secrets`

- `replace(integrationConfigurationId:integrationProductIdOrSlug:resourceId:_:)`: `PUT /v1/installations/{integrationConfigurationId}/products/{integrationProductIdOrSlug}/resources/{resourceId}/secrets`

### `VercelContracts3.V1.Installations.Resources`

- `list(integrationConfigurationId:)`: `GET /v1/installations/{integrationConfigurationId}/resources`
- `get(integrationConfigurationId:resourceId:)`: `GET /v1/installations/{integrationConfigurationId}/resources/{resourceId}`
- `replace(integrationConfigurationId:resourceId:_:)`: `PUT /v1/installations/{integrationConfigurationId}/resources/{resourceId}`
- `update(integrationConfigurationId:resourceId:_:)`: `PATCH /v1/installations/{integrationConfigurationId}/resources/{resourceId}`
- `delete(integrationConfigurationId:resourceId:)`: `DELETE /v1/installations/{integrationConfigurationId}/resources/{resourceId}`

### `VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig`

- `get(integrationConfigurationId:resourceId:)`: `GET /v1/installations/{integrationConfigurationId}/resources/{resourceId}/experimentation/global-config`
- `replace(integrationConfigurationId:resourceId:_:)`: `PUT /v1/installations/{integrationConfigurationId}/resources/{resourceId}/experimentation/global-config`
- `head(integrationConfigurationId:resourceId:)`: `HEAD /v1/installations/{integrationConfigurationId}/resources/{resourceId}/experimentation/global-config`

### `VercelContracts3.V1.Installations.Resources.Experimentation.Items`

- `create(integrationConfigurationId:resourceId:_:)`: `POST /v1/installations/{integrationConfigurationId}/resources/{resourceId}/experimentation/items`
- `update(integrationConfigurationId:resourceId:itemId:_:)`: `PATCH /v1/installations/{integrationConfigurationId}/resources/{resourceId}/experimentation/items/{itemId}`
- `delete(integrationConfigurationId:resourceId:itemId:)`: `DELETE /v1/installations/{integrationConfigurationId}/resources/{resourceId}/experimentation/items/{itemId}`

### `VercelContracts3.V1.Installations.Resources.Secrets`

- `replace(integrationConfigurationId:resourceId:_:)`: `PUT /v1/installations/{integrationConfigurationId}/resources/{resourceId}/secrets`

### `VercelContracts3.V1.Integrations.Configuration`

- `get(id:_:)`: `GET /v1/integrations/configuration/{id}`
- `delete(id:_:)`: `DELETE /v1/integrations/configuration/{id}`

### `VercelContracts3.V1.Integrations.Configuration.Products`

- `list(id:_:)`: `GET /v1/integrations/configuration/{id}/products`

### `VercelContracts3.V1.Integrations.Configuration.Resolve`

- `create(_:)`: `POST /v1/integrations/configuration/resolve`

### `VercelContracts3.V1.Integrations.Configurations`

- `list(_:)`: `GET /v1/integrations/configurations`

### `VercelContracts3.V1.Integrations.GitNamespaces`

- `list(_:)`: `GET /v1/integrations/git-namespaces`

### `VercelContracts3.V1.Integrations.Installations.Resources`

- `create(integrationConfigurationId:resourceId:_:_:)`: `POST /v1/integrations/installations/{integrationConfigurationId}/resources/{resourceId}/connections`

### `VercelContracts3.V1.Integrations.Integration.Products.Plans`

- `list(integrationIdOrSlug:productIdOrSlug:_:)`: `GET /v1/integrations/integration/{integrationIdOrSlug}/products/{productIdOrSlug}/plans`

### `VercelContracts3.V1.Integrations.LogDrains`

- `delete(id:_:)`: `DELETE /v1/integrations/log-drains/{id}`

### `VercelContracts3.V1.Integrations.Resources`

- `token(resource:_:_:)`: `POST /v1/integrations/resources/{resource}/token`

### `VercelContracts3.V1.Integrations.SearchRepo`

- `get(_:)`: `GET /v1/integrations/search-repo`

### `VercelContracts3.V1.Integrations.Sso.Token`

- `create(_:)`: `POST /v1/integrations/sso/token`

### `VercelContracts3.V1.Teams`

- `create(_:)`: `POST /v1/teams`
- `update(teamId:_:_:)`: `POST /v1/teams/{teamId}/dsync-roles`
- `delete(teamId:_:_:)`: `DELETE /v1/teams/{teamId}`

### `VercelContracts3.V1.Teams.FeatureFlags.Flags`

- `list(teamId:_:)`: `GET /v1/teams/{teamId}/feature-flags/flags`

### `VercelContracts3.V1.Teams.FeatureFlags.Settings`

- `get(teamId:_:)`: `GET /v1/teams/{teamId}/feature-flags/settings`

### `VercelContracts3.V1.Teams.Invites`

- `delete(teamId:inviteId:)`: `DELETE /v1/teams/{teamId}/invites/{inviteId}`

### `VercelContracts3.V1.Teams.Members`

- `update(teamId:uid:_:)`: `PATCH /v1/teams/{teamId}/members/{uid}`
- `delete(teamId:uid:_:)`: `DELETE /v1/teams/{teamId}/members/{uid}`

### `VercelContracts3.V1.Teams.Members.Teams.Join`

- `create(teamId:_:)`: `POST /v1/teams/{teamId}/members/teams/join`

### `VercelContracts3.V1.Teams.Microfrontends`

- `update(teamId:groupId:_:_:)`: `PATCH /v1/teams/{teamId}/microfrontends/{groupId}`
- `delete(teamId:groupId:_:)`: `DELETE /v1/teams/{teamId}/microfrontends/{groupId}`

### `VercelContracts3.V1.Teams.Request`

- `create(teamId:_:)`: `POST /v1/teams/{teamId}/request`
- `get(teamId:userId:)`: `GET /v1/teams/{teamId}/request/{userId}`

### `VercelContracts4.V1.Kms.Issuers`

- `list(_:)`: `GET /v1/kms/issuers`
- `create(_:_:)`: `POST /v1/kms/issuers`
- `get(issuerId:_:)`: `GET /v1/kms/issuers/{issuerId}`
- `update(issuerId:_:_:)`: `PATCH /v1/kms/issuers/{issuerId}`
- `delete(issuerId:_:)`: `DELETE /v1/kms/issuers/{issuerId}`

### `VercelContracts4.V1.Kms.Issuers.Keys`

- `create(issuerId:_:_:)`: `POST /v1/kms/issuers/{issuerId}/keys`
- `activate(issuerId:keyId:_:_:)`: `POST /v1/kms/issuers/{issuerId}/keys/{keyId}/activate`
- `revoke(issuerId:keyId:_:)`: `POST /v1/kms/issuers/{issuerId}/keys/{keyId}/revoke`

### `VercelContracts4.V1.Kms.Issuers.Policies`

- `create(issuerId:_:_:)`: `POST /v1/kms/issuers/{issuerId}/policies`
- `update(issuerId:kind:policyKey:_:_:)`: `PATCH /v1/kms/issuers/{issuerId}/policies/{kind}/{policyKey}`
- `delete(issuerId:kind:policyKey:_:)`: `DELETE /v1/kms/issuers/{issuerId}/policies/{kind}/{policyKey}`

### `VercelContracts4.V1.Kms.Issuers.Sign.Message`

- `create(issuerId:_:)`: `POST /v1/kms/issuers/{issuerId}/sign/message`

### `VercelContracts4.V1.Kms.Issuers.Sign.Token`

- `create(issuerId:_:)`: `POST /v1/kms/issuers/{issuerId}/sign/token`

### `VercelContracts4.V1.Microfrontends.Config`

- `get(deploymentId:_:)`: `GET /v1/microfrontends/{deploymentId}/config`

### `VercelContracts4.V1.Microfrontends.Group`

- `create(_:_:)`: `POST /v1/microfrontends/group`

### `VercelContracts4.V1.Microfrontends.Groups`

- `list(_:)`: `GET /v1/microfrontends/groups`

### `VercelContracts4.V1.Microfrontends.Groups.Projects`

- `list(groupId:_:)`: `GET /v1/microfrontends/groups/{groupId}/projects`

### `VercelContracts4.V1.Microfrontends.Projects.ProductionMfeConfig`

- `get(projectIdOrName:_:)`: `GET /v1/microfrontends/projects/{projectIdOrName}/production-mfe-config`

### `VercelContracts4.V1.Organizations`

- `list()`: `GET /v1/organizations`
- `create(_:_:)`: `POST /v1/organizations`
- `get(organizationId:_:)`: `GET /v1/organizations/{organizationId}`
- `update(organizationId:_:)`: `PATCH /v1/organizations/{organizationId}`

### `VercelContracts4.V1.Organizations.Dsync.Groups`

- `list(organizationId:_:)`: `GET /v1/organizations/{organizationId}/dsync/groups`
- `get(organizationId:groupId:_:)`: `GET /v1/organizations/{organizationId}/dsync/groups/{groupId}`
- `replace(organizationId:groupId:_:_:_:)`: `PUT /v1/organizations/{organizationId}/dsync/groups/{groupId}`
- `delete(organizationId:groupId:_:_:)`: `DELETE /v1/organizations/{organizationId}/dsync/groups/{groupId}`

### `VercelContracts4.V1.Organizations.Teams`

- `list(organizationId:_:)`: `GET /v1/organizations/{organizationId}/teams`
- `create(organizationId:_:)`: `POST /v1/organizations/{organizationId}/teams`
- `delete(organizationId:targetTeamId:)`: `DELETE /v1/organizations/{organizationId}/teams/{targetTeamId}`

### `VercelContracts4.V1.Organizations.Teams.Dsync`

- `replace(organizationId:targetTeamId:_:_:)`: `PUT /v1/organizations/{organizationId}/teams/{targetTeamId}/dsync`

### `VercelContracts4.V1.Security.AttackMode`

- `create(_:_:)`: `POST /v1/security/attack-mode`

### `VercelContracts4.V1.Security.Firewall.AttackStatus`

- `get(_:)`: `GET /v1/security/firewall/attack-status`

### `VercelContracts4.V1.Security.Firewall.Bypass`

- `list(_:)`: `GET /v1/security/firewall/bypass`
- `create(_:_:)`: `POST /v1/security/firewall/bypass`
- `delete(_:_:)`: `DELETE /v1/security/firewall/bypass`

### `VercelContracts4.V1.Security.Firewall.Config`

- `get()`: `GET /v1/security/firewall/config`
- `replace(_:_:)`: `PUT /v1/security/firewall/config`
- `update(_:_:)`: `PATCH /v1/security/firewall/config`
- `get(configVersion:_:)`: `GET /v1/security/firewall/config/{configVersion}`
- `delete(configVersion:_:)`: `DELETE /v1/security/firewall/config/{configVersion}`
- `activate(configVersion:_:)`: `POST /v1/security/firewall/config/{configVersion}/activate`

### `VercelContracts4.V1.Security.Firewall.Config.GenerateRule`

- `create(_:)`: `POST /v1/security/firewall/config/generate-rule`

### `VercelContracts4.V1.Security.Firewall.Events`

- `list(_:)`: `GET /v1/security/firewall/events`

### `VercelContracts4.V1.Security.Firewall.Events.Summary`

- `get(_:)`: `GET /v1/security/firewall/events/summary`

### `VercelContracts4.V1.Security.Firewall.TeamConfig`

- `get(_:)`: `GET /v1/security/firewall/team-config`
- `replace(_:_:)`: `PUT /v1/security/firewall/team-config`
- `update(_:_:)`: `PATCH /v1/security/firewall/team-config`
- `get(configVersion:_:)`: `GET /v1/security/firewall/team-config/{configVersion}`
- `update(configVersion:_:_:)`: `PATCH /v1/security/firewall/team-config/{configVersion}`
- `delete(configVersion:_:)`: `DELETE /v1/security/firewall/team-config/{configVersion}`
- `activate(configVersion:_:)`: `POST /v1/security/firewall/team-config/{configVersion}/activate`

### `VercelContracts4.V1.Security.Firewall.TeamConfig.Projects`

- `list(_:)`: `GET /v1/security/firewall/team-config/projects`

### `VercelContracts4.V1.Security.PageIntegrity.Config`

- `get(_:)`: `GET /v1/security/page-integrity/config`
- `replace(_:_:)`: `PUT /v1/security/page-integrity/config`

### `VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview`

- `get(_:)`: `GET /v1/security/page-integrity/config/script-src-preview`

### `VercelContracts4.V1.Security.PageIntegrity.Inventory`

- `delete(_:_:)`: `DELETE /v1/security/page-integrity/inventory`

### `VercelContracts4.V1.Security.PageIntegrity.Inventory.Clear`

- `create(_:)`: `POST /v1/security/page-integrity/inventory/clear`

### `VercelContracts4.V1.Security.PageIntegrity.Resources`

- `list(_:)`: `GET /v1/security/page-integrity/resources`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.Approve`

- `create(_:_:)`: `POST /v1/security/page-integrity/resources/approve`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch`

- `create(_:_:)`: `POST /v1/security/page-integrity/resources/approve/batch`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions`

- `list(_:)`: `GET /v1/security/page-integrity/resources/connect-src/pattern-suggestions`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch`

- `create(_:_:)`: `POST /v1/security/page-integrity/resources/delete/batch`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.Reject`

- `create(_:_:)`: `POST /v1/security/page-integrity/resources/reject`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Batch`

- `create(_:_:)`: `POST /v1/security/page-integrity/resources/reject/batch`

### `VercelContracts4.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions`

- `list(_:)`: `GET /v1/security/page-integrity/resources/script-src/pattern-suggestions`

### `VercelContracts4.V1.Storage.Stores.Integration.Direct`

- `create(_:_:)`: `POST /v1/storage/stores/integration/direct`

### `VercelContracts4.V1.User`

- `delete(_:)`: `DELETE /v1/user`

### `VercelContracts4.V1.Vcr.Repository`

- `list(_:)`: `GET /v1/vcr/repository`
- `create(_:_:)`: `POST /v1/vcr/repository`
- `get(idOrName:_:)`: `GET /v1/vcr/repository/{idOrName}`
- `delete(idOrName:_:)`: `DELETE /v1/vcr/repository/{idOrName}`

### `VercelContracts4.V1.Vcr.Repository.Images`

- `list(idOrName:_:)`: `GET /v1/vcr/repository/{idOrName}/images`
- `get(idOrName:imageIdOrDigest:_:)`: `GET /v1/vcr/repository/{idOrName}/images/{imageIdOrDigest}`
- `delete(idOrName:imageIdOrDigest:_:)`: `DELETE /v1/vcr/repository/{idOrName}/images/{imageIdOrDigest}`

### `VercelContracts4.V1.Vcr.Repository.Permissions`

- `list(idOrName:_:)`: `GET /v1/vcr/repository/{idOrName}/permissions`
- `create(idOrName:_:_:)`: `POST /v1/vcr/repository/{idOrName}/permissions`
- `delete(idOrName:_:_:)`: `DELETE /v1/vcr/repository/{idOrName}/permissions`

### `VercelContracts4.V1.Vcr.Repository.Permissions.All`

- `delete(idOrName:_:)`: `DELETE /v1/vcr/repository/{idOrName}/permissions/all`

### `VercelContracts4.V1.Vcr.Repository.Tags`

- `list(idOrName:_:)`: `GET /v1/vcr/repository/{idOrName}/tags`
- `get(idOrName:tag:_:)`: `GET /v1/vcr/repository/{idOrName}/tags/{tag}`

### `VercelContracts5.AiGateway.Budgets`

- `replace(_:_:)`: `PUT /ai-gateway/budgets`
- `delete(_:)`: `DELETE /ai-gateway/budgets`

### `VercelContracts5.AiGateway.Budgets.Defaults`

- `replace(_:_:)`: `PUT /ai-gateway/budgets/defaults`
- `delete(_:)`: `DELETE /ai-gateway/budgets/defaults`

### `VercelContracts5.AiGateway.Budgets.Defaults.List`

- `get(_:)`: `GET /ai-gateway/budgets/defaults/list`

### `VercelContracts5.AiGateway.Budgets.List`

- `get(_:)`: `GET /ai-gateway/budgets/list`

### `VercelContracts5.AiGateway.ByokCredentials`

- `create(_:_:)`: `POST /ai-gateway/byok-credentials`
- `get(credentialId:_:)`: `GET /ai-gateway/byok-credentials/{credentialId}`
- `update(credentialId:_:_:)`: `PATCH /ai-gateway/byok-credentials/{credentialId}`
- `delete(credentialId:_:)`: `DELETE /ai-gateway/byok-credentials/{credentialId}`

### `VercelContracts5.AiGateway.ByokCredentials.List`

- `get(_:)`: `GET /ai-gateway/byok-credentials/list`

### `VercelContracts5.AiGateway.Rules`

- `list(_:)`: `GET /ai-gateway/rules`
- `create(_:_:)`: `POST /ai-gateway/rules`
- `update(_:_:)`: `PATCH /ai-gateway/rules`
- `delete(_:)`: `DELETE /ai-gateway/rules`

### `VercelContracts5.AiGateway.VirtualModelConfigs`

- `get(_:)`: `GET /ai-gateway/virtual-model-configs`
- `create(_:_:)`: `POST /ai-gateway/virtual-model-configs`
- `update(_:_:)`: `PATCH /ai-gateway/virtual-model-configs`
- `delete(_:)`: `DELETE /ai-gateway/virtual-model-configs`
- `get(vmcSlug:_:)`: `GET /ai-gateway/virtual-model-configs/{vmcSlug}`
- `update(vmcSlug:_:_:)`: `PATCH /ai-gateway/virtual-model-configs/{vmcSlug}`
- `delete(vmcSlug:_:)`: `DELETE /ai-gateway/virtual-model-configs/{vmcSlug}`

### `VercelContracts5.AiGateway.VirtualModelConfigs.List`

- `get(_:)`: `GET /ai-gateway/virtual-model-configs/list`

### `VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate`

- `get(_:)`: `GET /v1/query/web-analytics/events/aggregate`

### `VercelContracts5.V1.Query.WebAnalytics.Events.Count`

- `get(_:)`: `GET /v1/query/web-analytics/events/count`

### `VercelContracts5.V1.Query.WebAnalytics.Visits.Aggregate`

- `get(_:)`: `GET /v1/query/web-analytics/visits/aggregate`

### `VercelContracts5.V1.Query.WebAnalytics.Visits.Count`

- `get(_:)`: `GET /v1/query/web-analytics/visits/count`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts`

- `list(invocationId:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts`
- `get(invocationId:attempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}`
- `retry(invocationId:attempt:_:)`: `POST /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/retry`
- `cancel(invocationId:attempt:_:)`: `POST /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/cancel`
- `stop(invocationId:attempt:_:)`: `POST /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/stop`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions`

- `list(invocationId:attempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/job-definitions`
- `get(invocationId:attempt:jobDefinitionId:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/job-definitions/{jobDefinitionId}`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs`

- `list(invocationId:attempt:jobDefinitionId:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/job-definitions/{jobDefinitionId}/runs`
- `get(invocationId:attempt:jobDefinitionId:runAttempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/job-definitions/{jobDefinitionId}/runs/{runAttempt}`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs`

- `get(invocationId:attempt:jobDefinitionId:runAttempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/{attempt}/{jobDefinitionId}/{runAttempt}/logs`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions`

- `list(invocationId:attempt:jobDefinitionId:runAttempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/{attempt}/{jobDefinitionId}/{runAttempt}/task-definitions`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs`

- `get(invocationId:attempt:jobDefinitionId:runAttempt:taskDefinitionId:taskRunAttempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/{attempt}/{jobDefinitionId}/{runAttempt}/{taskDefinitionId}/{taskRunAttempt}/logs`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns`

- `list(invocationId:attempt:jobDefinitionId:runAttempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/{attempt}/{jobDefinitionId}/{runAttempt}/task-runs`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.Logs`

- `get(invocationId:attempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/logs`

### `VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs`

- `list(invocationId:attempt:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/attempts/{attempt}/task-logs`

### `VercelContracts5.V1.VercelCi.Invocations.Tree`

- `get(invocationId:_:)`: `GET /v1/vercel-ci/invocations/{invocationId}/tree`

### `VercelContracts5.V1.VercelCi.LogSearch`

- `list(_:)`: `GET /v1/vercel-ci/log-search`

### `VercelContracts5.V1.VercelCi.RepositorySettings`

- `get(_:)`: `GET /v1/vercel-ci/repository-settings`
- `update(_:_:)`: `PATCH /v1/vercel-ci/repository-settings`

### `VercelContracts5.V1.VercelCi.TaskAnalyses`

- `create(_:_:)`: `POST /v1/vercel-ci/task-analyses`
- `get(analysisId:_:)`: `GET /v1/vercel-ci/task-analyses/{analysisId}`
- `pullRequest(analysisId:_:_:)`: `POST /v1/vercel-ci/task-analyses/{analysisId}/pull-request`

### `VercelContracts5.V1.VercelCi.TaskAnalyses.Tasks`

- `list(analysisId:_:)`: `GET /v1/vercel-ci/task-analyses/{analysisId}/tasks`

### `VercelContracts5.V1.Webhooks`

- `list(_:)`: `GET /v1/webhooks`
- `create(_:_:)`: `POST /v1/webhooks`
- `get(id:_:)`: `GET /v1/webhooks/{id}`
- `delete(id:_:)`: `DELETE /v1/webhooks/{id}`

### `VercelContracts5.V2`

- `get()`: `GET /v2/`

### `VercelContracts5.V2.Aliases`

- `delete(aliasId:_:)`: `DELETE /v2/aliases/{aliasId}`

### `VercelContracts5.V2.Blobs`

- `get(teamSlug:projectSlug:repositoryName:digest:)`: `GET /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/{digest}`
- `delete(teamSlug:projectSlug:repositoryName:digest:)`: `DELETE /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/{digest}`
- `head(teamSlug:projectSlug:repositoryName:digest:)`: `HEAD /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/{digest}`

### `VercelContracts5.V2.Blobs.Uploads`

- `get(teamSlug:projectSlug:repositoryName:uuid:)`: `GET /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/uploads/{uuid}`
- `replace(teamSlug:projectSlug:repositoryName:uuid:_:)`: `PUT /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/uploads/{uuid}`
- `update(teamSlug:projectSlug:repositoryName:uuid:)`: `PATCH /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/uploads/{uuid}`
- `delete(teamSlug:projectSlug:repositoryName:uuid:)`: `DELETE /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/uploads/{uuid}`
- `create(teamSlug:projectSlug:repositoryName:_:)`: `POST /v2/{teamSlug}/{projectSlug}/{repositoryName}/blobs/uploads/`

### `VercelContracts5.V2.Connect.Connectors`

- `list(_:)`: `GET /v2/connect/connectors`
- `update(connector:_:_:)`: `PATCH /v2/connect/connectors/{connector}`

### `VercelContracts5.V2.Connect.Connectors.Projects`

- `list(connector:_:)`: `GET /v2/connect/connectors/{connector}/projects`

### `VercelContracts5.V2.Connect.Projects.Connectors`

- `list(projectId:_:)`: `GET /v2/connect/projects/{projectId}/connectors`

### `VercelContracts5.V2.Deployments.Aliases`

- `list(deploymentId:_:)`: `GET /v2/deployments/{deploymentId}/aliases`
- `create(deploymentId:_:_:)`: `POST /v2/deployments/{deploymentId}/aliases`

### `VercelContracts5.V2.Deployments.CheckRuns`

- `list(deploymentId:_:)`: `GET /v2/deployments/{deploymentId}/check-runs`
- `create(deploymentId:_:_:)`: `POST /v2/deployments/{deploymentId}/check-runs`
- `get(deploymentId:checkRunId:_:)`: `GET /v2/deployments/{deploymentId}/check-runs/{checkRunId}`
- `update(deploymentId:checkRunId:_:_:)`: `PATCH /v2/deployments/{deploymentId}/check-runs/{checkRunId}`

### `VercelContracts5.V2.Domains.Records`

- `create(domain:_:_:)`: `POST /v2/domains/{domain}/records`
- `delete(domain:recordId:_:)`: `DELETE /v2/domains/{domain}/records/{recordId}`

### `VercelContracts5.V2.Files`

- `create(_:_:_:)`: `POST /v2/files`

### `VercelContracts5.V2.Integrations.LogDrains`

- `list(_:)`: `GET /v2/integrations/log-drains`
- `create(_:_:)`: `POST /v2/integrations/log-drains`

### `VercelContracts5.V2.Manifests`

- `get(teamSlug:projectSlug:repositoryName:reference:)`: `GET /v2/{teamSlug}/{projectSlug}/{repositoryName}/manifests/{reference}`
- `replace(teamSlug:projectSlug:repositoryName:reference:)`: `PUT /v2/{teamSlug}/{projectSlug}/{repositoryName}/manifests/{reference}`
- `delete(teamSlug:projectSlug:repositoryName:reference:)`: `DELETE /v2/{teamSlug}/{projectSlug}/{repositoryName}/manifests/{reference}`
- `head(teamSlug:projectSlug:repositoryName:reference:)`: `HEAD /v2/{teamSlug}/{projectSlug}/{repositoryName}/manifests/{reference}`

### `VercelContracts5.V2.Observability.Query`

- `create(_:_:)`: `POST /v2/observability/query`

### `VercelContracts5.V2.Observability.Schema`

- `get(_:)`: `GET /v2/observability/schema`
- `list(metricId:_:)`: `GET /v2/observability/schema/{metricId}`

### `VercelContracts5.V2.Projects.Checks`

- `list(idOrName:_:)`: `GET /v2/projects/{idOrName}/checks`
- `create(idOrName:_:_:)`: `POST /v2/projects/{idOrName}/checks`
- `get(idOrName:checkId:_:)`: `GET /v2/projects/{idOrName}/checks/{checkId}`
- `update(idOrName:checkId:_:_:)`: `PATCH /v2/projects/{idOrName}/checks/{checkId}`
- `delete(idOrName:checkId:_:)`: `DELETE /v2/projects/{idOrName}/checks/{checkId}`

### `VercelContracts5.V2.Projects.Checks.Runs`

- `list(idOrName:checkId:_:)`: `GET /v2/projects/{idOrName}/checks/{checkId}/runs`

### `VercelContracts5.V2.Projects.FeatureFlags.Flags`

- `list(idOrName:_:)`: `GET /v2/projects/{idOrName}/feature-flags/flags`

### `VercelContracts5.V2.Projects.RollingRelease`

- `get(idOrName:_:)`: `GET /v2/projects/{idOrName}/rolling-release`

### `VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks`

- `list(idOrName:releaseId:stageIndex:_:)`: `GET /v2/projects/{idOrName}/rolling-release/{releaseId}/stages/{stageIndex}/health-checks`

### `VercelContracts5.V2.Sandboxes`

- `list(_:)`: `GET /v2/sandboxes`
- `create(_:_:)`: `POST /v2/sandboxes`
- `get(name:_:)`: `GET /v2/sandboxes/{name}`
- `update(name:_:_:)`: `PATCH /v2/sandboxes/{name}`
- `delete(name:_:)`: `DELETE /v2/sandboxes/{name}`
- `fork(name:_:_:)`: `POST /v2/sandboxes/{name}/fork`

### `VercelContracts5.V2.Sandboxes.Drives`

- `list(_:)`: `GET /v2/sandboxes/drives`
- `get(name:_:)`: `GET /v2/sandboxes/drives/{name}`
- `update(name:_:_:)`: `POST /v2/sandboxes/drives/{name}`
- `delete(name:_:)`: `DELETE /v2/sandboxes/drives/{name}`
- `fork(name:_:_:)`: `POST /v2/sandboxes/drives/{name}/fork`

### `VercelContracts5.V2.Sandboxes.Sessions`

- `list(_:)`: `GET /v2/sandboxes/sessions`
- `get(sessionId:_:)`: `GET /v2/sandboxes/sessions/{sessionId}`
- `stop(sessionId:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/stop`
- `extendTimeout(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/extend-timeout`
- `networkPolicy(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/network-policy`
- `snapshot(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/snapshot`

### `VercelContracts5.V2.Sandboxes.Sessions.Cmd`

- `get(sessionId:_:)`: `GET /v2/sandboxes/sessions/{sessionId}/cmd`
- `createStream(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/cmd`
- `create(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/cmd`
- `get(sessionId:cmdId:_:)`: `GET /v2/sandboxes/sessions/{sessionId}/cmd/{cmdId}`
- `kill(sessionId:cmdId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/cmd/{cmdId}/kill`
- `stdin(sessionId:cmdId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/cmd/{cmdId}/stdin`

### `VercelContracts5.V2.Sandboxes.Sessions.Cmd.Logs`

- `getStream(sessionId:cmdId:_:)`: `GET /v2/sandboxes/sessions/{sessionId}/cmd/{cmdId}/logs`
- `get(sessionId:cmdId:_:)`: `GET /v2/sandboxes/sessions/{sessionId}/cmd/{cmdId}/logs`

### `VercelContracts5.V2.Sandboxes.Sessions.Fs.Mkdir`

- `create(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/fs/mkdir`

### `VercelContracts5.V2.Sandboxes.Sessions.Fs.Read`

- `create(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/fs/read`

### `VercelContracts5.V2.Sandboxes.Sessions.Fs.Write`

- `create(sessionId:_:_:)`: `POST /v2/sandboxes/sessions/{sessionId}/fs/write`

### `VercelContracts5.V2.Sandboxes.Snapshots`

- `list(_:)`: `GET /v2/sandboxes/snapshots`
- `get(snapshotId:_:)`: `GET /v2/sandboxes/snapshots/{snapshotId}`
- `delete(snapshotId:_:)`: `DELETE /v2/sandboxes/snapshots/{snapshotId}`

### `VercelContracts5.V2.Tags.List`

- `get(teamSlug:projectSlug:repositoryName:_:)`: `GET /v2/{teamSlug}/{projectSlug}/{repositoryName}/tags/list`

### `VercelContracts5.V2.Teams`

- `invite(teamId:_:_:)`: `POST /v2/teams/{teamId}/members`
- `get(teamId:_:)`: `GET /v2/teams/{teamId}`
- `update(teamId:_:_:)`: `PATCH /v2/teams/{teamId}`
- `list(_:)`: `GET /v2/teams`

### `VercelContracts5.V2.Teams.FeatureFlags.Flags`

- `list(teamId:_:)`: `GET /v2/teams/{teamId}/feature-flags/flags`

### `VercelContracts5.V2.User`

- `get()`: `GET /v2/user`

### `VercelContracts5.V2.VercelCi.Branches`

- `list(_:)`: `GET /v2/vercel-ci/branches`

### `VercelContracts5.V2.VercelCi.Invocations`

- `list(_:)`: `GET /v2/vercel-ci/invocations`

### `VercelContracts5.V8.Artifacts`

- `get(hash:_:_:)`: `GET /v8/artifacts/{hash}`
- `replace(hash:_:_:_:)`: `PUT /v8/artifacts/{hash}`
- `head(hash:_:)`: `HEAD /v8/artifacts/{hash}`
- `create(_:_:)`: `POST /v8/artifacts`
- `delete(_:)`: `DELETE /v8/artifacts`

### `VercelContracts5.V8.Artifacts.Events`

- `create(_:_:_:)`: `POST /v8/artifacts/events`

### `VercelContracts5.V8.Artifacts.Status`

- `get(_:)`: `GET /v8/artifacts/status`

### `VercelContracts5.V8.Certs`

- `get(id:_:)`: `GET /v8/certs/{id}`
- `delete(id:_:)`: `DELETE /v8/certs/{id}`
- `list(_:)`: `GET /v8/certs`
- `create(_:_:)`: `POST /v8/certs`
- `replace(_:_:)`: `PUT /v8/certs`

### `VercelContracts5.V8.Deployments.Files`

- `get(id:fileId:_:)`: `GET /v8/deployments/{id}/files/{fileId}`

### `VercelContracts6.Aliases.ProtectionBypass`

- `update(id:_:_:)`: `PATCH /aliases/{id}/protection-bypass`

### `VercelContracts6.Domains.Records`

- `replace(domain:_:)`: `PUT /domains/{domain}/records`
- `get(recordId:_:)`: `GET /domains/records/{recordId}`

### `VercelContracts6.Projects`

- `transferRequestIdOrName(idOrName:_:_:)`: `POST /projects/{idOrName}/transfer-request`

### `VercelContracts6.Projects.TransferRequest`

- `replace(code:_:_:)`: `PUT /projects/transfer-request/{code}`

### `VercelContracts6.SpeedInsights.Toggle`

- `create(_:_:)`: `POST /speed-insights/toggle`

### `VercelContracts6.Storage.Stores`

- `get(id:_:)`: `GET /storage/stores/{id}`

### `VercelContracts6.Storage.Stores.Blob`

- `create(_:_:)`: `POST /storage/stores/blob`
- `delete(id:_:)`: `DELETE /storage/stores/blob/{id}`

### `VercelContracts6.V10.Projects`

- `list(_:)`: `GET /v10/projects`
- `add(idOrName:_:_:)`: `POST /v10/projects/{idOrName}/domains`

### `VercelContracts6.V10.Projects.Env`

- `get(idOrName:_:)`: `GET /v10/projects/{idOrName}/env`
- `create(idOrName:_:_:)`: `POST /v10/projects/{idOrName}/env`

### `VercelContracts6.V10.Projects.Promote`

- `update(idOrName:deploymentId:_:)`: `POST /v10/projects/{idOrName}/promote/{deploymentId}`

### `VercelContracts6.V11.Projects`

- `create(_:_:)`: `POST /v11/projects`

### `VercelContracts6.V12.Deployments.Cancel`

- `update(id:_:)`: `PATCH /v12/deployments/{id}/cancel`

### `VercelContracts6.V13.Deployments`

- `get(idOrUrl:_:)`: `GET /v13/deployments/{idOrUrl}`
- `delete(idOrUrl:_:)`: `DELETE /v13/deployments/{idOrUrl}`
- `create(_:_:)`: `POST /v13/deployments`

### `VercelContracts6.V3.Deployments.Events`

- `listStream(idOrUrl:_:)`: `GET /v3/deployments/{idOrUrl}/events?follow=1`
- `list(idOrUrl:_:)`: `GET /v3/deployments/{idOrUrl}/events`

### `VercelContracts6.V3.Domains`

- `update(domain:_:_:)`: `PATCH /v3/domains/{domain}`

### `VercelContracts6.V3.Events`

- `list(_:)`: `GET /v3/events`

### `VercelContracts6.V3.Sandboxes`

- `create(_:_:)`: `POST /v3/sandboxes`
- `fork(name:_:_:)`: `POST /v3/sandboxes/{name}/fork`

### `VercelContracts6.V3.Sandboxes.Sessions`

- `snapshot(sessionId:_:_:)`: `POST /v3/sandboxes/sessions/{sessionId}/snapshot`

### `VercelContracts6.V3.Teams.Members`

- `list(teamId:_:)`: `GET /v3/teams/{teamId}/members`

### `VercelContracts6.V3.User.Tokens`

- `create(_:_:)`: `POST /v3/user/tokens`
- `delete(tokenId:_:)`: `DELETE /v3/user/tokens/{tokenId}`

### `VercelContracts6.V4.Aliases`

- `list(_:)`: `GET /v4/aliases`
- `get(idOrAlias:_:)`: `GET /v4/aliases/{idOrAlias}`

### `VercelContracts6.V4.Sandboxes`

- `create(_:_:)`: `POST /v4/sandboxes`

### `VercelContracts6.V5.Domains`

- `get(domain:_:)`: `GET /v5/domains/{domain}`
- `list(_:)`: `GET /v5/domains`

### `VercelContracts6.V5.Domains.Records`

- `list(domain:_:)`: `GET /v5/domains/{domain}/records`

### `VercelContracts6.V5.User.Tokens`

- `get(tokenId:)`: `GET /v5/user/tokens/{tokenId}`

### `VercelContracts6.V6.Deployments.Files`

- `list(id:_:)`: `GET /v6/deployments/{id}/files`

### `VercelContracts6.V6.Domains`

- `delete(domain:_:)`: `DELETE /v6/domains/{domain}`

### `VercelContracts6.V6.Domains.Config`

- `get(domain:_:)`: `GET /v6/domains/{domain}/config`

### `VercelContracts6.V6.User.Tokens`

- `list(_:)`: `GET /v6/user/tokens`

### `VercelContracts6.V7.Deployments`

- `list(_:)`: `GET /v7/deployments`

### `VercelContracts6.V7.Domains`

- `create(_:_:)`: `POST /v7/domains`

### `VercelContracts6.V9.Domains`

- `claim(domain:_:)`: `POST /v9/domains/{domain}/claim`

### `VercelContracts6.V9.Domains.Verification`

- `get(domain:_:)`: `GET /v9/domains/{domain}/verification`

### `VercelContracts6.V9.Projects`

- `get(idOrName:_:)`: `GET /v9/projects/{idOrName}`
- `update(idOrName:_:_:)`: `PATCH /v9/projects/{idOrName}`
- `delete(idOrName:_:)`: `DELETE /v9/projects/{idOrName}`

### `VercelContracts6.V9.Projects.CustomEnvironments`

- `list(idOrName:_:)`: `GET /v9/projects/{idOrName}/custom-environments`
- `create(idOrName:_:_:)`: `POST /v9/projects/{idOrName}/custom-environments`
- `get(idOrName:environmentSlugOrId:_:)`: `GET /v9/projects/{idOrName}/custom-environments/{environmentSlugOrId}`
- `update(idOrName:environmentSlugOrId:_:_:)`: `PATCH /v9/projects/{idOrName}/custom-environments/{environmentSlugOrId}`
- `delete(idOrName:environmentSlugOrId:_:_:)`: `DELETE /v9/projects/{idOrName}/custom-environments/{environmentSlugOrId}`

### `VercelContracts6.V9.Projects.Domains`

- `list(idOrName:_:)`: `GET /v9/projects/{idOrName}/domains`
- `get(idOrName:domain:_:)`: `GET /v9/projects/{idOrName}/domains/{domain}`
- `update(idOrName:domain:_:_:)`: `PATCH /v9/projects/{idOrName}/domains/{domain}`
- `delete(idOrName:domain:_:_:)`: `DELETE /v9/projects/{idOrName}/domains/{domain}`
- `verify(idOrName:domain:_:)`: `POST /v9/projects/{idOrName}/domains/{domain}/verify`

### `VercelContracts6.V9.Projects.Env`

- `update(idOrName:id:_:_:)`: `PATCH /v9/projects/{idOrName}/env/{id}`
- `delete(idOrName:id:_:)`: `DELETE /v9/projects/{idOrName}/env/{id}`

### `VercelContracts6.Web.Insights.Toggle`

- `create(_:_:)`: `POST /web/insights/toggle`

## Laws

- `Vercel.API.Laws.reads(_:)`

## Left out

- Signing in with OAuth: the description states no operation that gives a token. The package takes a token you already have.
- The raw bytes of a command's output (`application/vnd.vercel.sandbox.command-stream+cbor-seq`): the streamed calls read the newline-delimited JSON the vendor offers for the same output.
- The end of a stream: the description states no last part for the output and logs of a command, the events and runtime logs of a deployment, or the billing charges, so such a stream ends where the vendor closes it, and one that is cut off is not noticed.

## Notice

`Tests/Fixtures/openapi.json` is `vercel-spec.json` of Vercel's own SDK, under the Apache License 2.0. It keeps that licence, and its `LICENSE` stands beside it. Our AGPL and commercial licence cover only what we add. This package is independent of Vercel.
