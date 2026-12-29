public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct After: Hashable, Sendable, JSON.Coded {
        public var permissions: [Vercel.After.Permissions]?
        public var resources: Vercel.Resources?

        public init(permissions: [Vercel.After.Permissions]? = nil, resources: Vercel.Resources? = nil) {
            self.permissions = permissions
            self.resources = resources
        }
    }
}

extension Vercel.After.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manage:speed-insights": .manageSpeedInsights
            case "manage:web-analytics": .manageWebAnalytics
            case "read-write:access-group": .readWriteAccessGroup
            case "read-write:ai-gateway-api-key": .readWriteAiGatewayApiKey
            case "read-write:ai-gateway-budgets": .readWriteAiGatewayBudgets
            case "read-write:ai-gateway-byok-credentials": .readWriteAiGatewayByokCredentials
            case "read-write:ai-gateway-guardrails": .readWriteAiGatewayGuardrails
            case "read-write:ai-gateway-inference-hooks": .readWriteAiGatewayInferenceHooks
            case "read-write:ai-gateway-own-budget": .readWriteAiGatewayOwnBudget
            case "read-write:ai-gateway-private-models": .readWriteAiGatewayPrivateModels
            case "read-write:ai-gateway-rules": .readWriteAiGatewayRules
            case "read-write:ai-gateway-virtual-model-configs": .readWriteAiGatewayVirtualModelConfigs
            case "read-write:alerts": .readWriteAlerts
            case "read-write:automations": .readWriteAutomations
            case "read-write:billing": .readWriteBilling
            case "read-write:blob": .readWriteBlob
            case "read-write:connect": .readWriteConnect
            case "read-write:connect-any-user-token": .readWriteConnectAnyUserToken
            case "read-write:connect-app-token": .readWriteConnectAppToken
            case "read-write:deployment": .readWriteDeployment
            case "read-write:domain": .readWriteDomain
            case "read-write:domain-registrar": .readWriteDomainRegistrar
            case "read-write:drains": .readWriteDrains
            case "read-write:drive": .readWriteDrive
            case "read-write:edge-cache": .readWriteEdgeCache
            case "read-write:edge-config": .readWriteEdgeConfig
            case "read-write:firewall": .readWriteFirewall
            case "read-write:integration-configuration": .readWriteIntegrationConfiguration
            case "read-write:integration-resource": .readWriteIntegrationResource
            case "read-write:kms": .readWriteKms
            case "read-write:messageboard": .readWriteMessageboard
            case "read-write:page-integrity": .readWritePageIntegrity
            case "read-write:project": .readWriteProject
            case "read-write:project-env-vars": .readWriteProjectEnvVars
            case "read-write:project-env-vars-non-production": .readWriteProjectEnvVarsNonProduction
            case "read-write:project-env-vars-production": .readWriteProjectEnvVarsProduction
            case "read-write:project-flags-non-production": .readWriteProjectFlagsNonProduction
            case "read-write:project-flags-production": .readWriteProjectFlagsProduction
            case "read-write:project-members": .readWriteProjectMembers
            case "read-write:project-protection-bypass": .readWriteProjectProtectionBypass
            case "read-write:project-trusted-sources": .readWriteProjectTrustedSources
            case "read-write:remote-cache": .readWriteRemoteCache
            case "read-write:sandbox": .readWriteSandbox
            case "read-write:schedule": .readWriteSchedule
            case "read-write:team-firewall": .readWriteTeamFirewall
            case "read-write:team-members": .readWriteTeamMembers
            case "read-write:vcr": .readWriteVcr
            case "read-write:vercel-ci": .readWriteVercelCi
            case "read-write:webhooks": .readWriteWebhooks
            case "read:access-group": .readAccessGroup
            case "read:ai-gateway-budgets": .readAiGatewayBudgets
            case "read:ai-gateway-byok-credentials": .readAiGatewayByokCredentials
            case "read:ai-gateway-guardrails": .readAiGatewayGuardrails
            case "read:ai-gateway-inference-hooks": .readAiGatewayInferenceHooks
            case "read:ai-gateway-private-models": .readAiGatewayPrivateModels
            case "read:ai-gateway-rules": .readAiGatewayRules
            case "read:ai-gateway-virtual-model-configs": .readAiGatewayVirtualModelConfigs
            case "read:alerts": .readAlerts
            case "read:audit-log": .readAuditLog
            case "read:automations": .readAutomations
            case "read:billing": .readBilling
            case "read:connect": .readConnect
            case "read:deployment": .readDeployment
            case "read:deployment-check": .readDeploymentCheck
            case "read:domain": .readDomain
            case "read:drive": .readDrive
            case "read:event": .readEvent
            case "read:firewall": .readFirewall
            case "read:integration-configuration": .readIntegrationConfiguration
            case "read:integration-resource": .readIntegrationResource
            case "read:kms": .readKms
            case "read:messageboard": .readMessageboard
            case "read:monitoring": .readMonitoring
            case "read:own-ai-transcripts": .readOwnAiTranscripts
            case "read:page-integrity": .readPageIntegrity
            case "read:project": .readProject
            case "read:project-env-vars-non-production": .readProjectEnvVarsNonProduction
            case "read:project-env-vars-production": .readProjectEnvVarsProduction
            case "read:project-flags": .readProjectFlags
            case "read:project-members": .readProjectMembers
            case "read:project-trusted-sources": .readProjectTrustedSources
            case "read:remote-cache": .readRemoteCache
            case "read:sandbox": .readSandbox
            case "read:schedule": .readSchedule
            case "read:speed-insights": .readSpeedInsights
            case "read:team": .readTeam
            case "read:team-firewall": .readTeamFirewall
            case "read:vcr": .readVcr
            case "read:vercel-ci": .readVercelCi
            case "read:web-analytics": .readWebAnalytics
            case "read:webhooks": .readWebhooks
            case "use:ai-gateway": .useAiGateway
            case "use:kms": .useKms
            case "use:private-npm": .usePrivateNpm
            case "use:project-flags-overrides-non-production": .useProjectFlagsOverridesNonProduction
            case "use:project-flags-overrides-production": .useProjectFlagsOverridesProduction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manageSpeedInsights: "manage:speed-insights"
        case .manageWebAnalytics: "manage:web-analytics"
        case .readWriteAccessGroup: "read-write:access-group"
        case .readWriteAiGatewayApiKey: "read-write:ai-gateway-api-key"
        case .readWriteAiGatewayBudgets: "read-write:ai-gateway-budgets"
        case .readWriteAiGatewayByokCredentials: "read-write:ai-gateway-byok-credentials"
        case .readWriteAiGatewayGuardrails: "read-write:ai-gateway-guardrails"
        case .readWriteAiGatewayInferenceHooks: "read-write:ai-gateway-inference-hooks"
        case .readWriteAiGatewayOwnBudget: "read-write:ai-gateway-own-budget"
        case .readWriteAiGatewayPrivateModels: "read-write:ai-gateway-private-models"
        case .readWriteAiGatewayRules: "read-write:ai-gateway-rules"
        case .readWriteAiGatewayVirtualModelConfigs: "read-write:ai-gateway-virtual-model-configs"
        case .readWriteAlerts: "read-write:alerts"
        case .readWriteAutomations: "read-write:automations"
        case .readWriteBilling: "read-write:billing"
        case .readWriteBlob: "read-write:blob"
        case .readWriteConnect: "read-write:connect"
        case .readWriteConnectAnyUserToken: "read-write:connect-any-user-token"
        case .readWriteConnectAppToken: "read-write:connect-app-token"
        case .readWriteDeployment: "read-write:deployment"
        case .readWriteDomain: "read-write:domain"
        case .readWriteDomainRegistrar: "read-write:domain-registrar"
        case .readWriteDrains: "read-write:drains"
        case .readWriteDrive: "read-write:drive"
        case .readWriteEdgeCache: "read-write:edge-cache"
        case .readWriteEdgeConfig: "read-write:edge-config"
        case .readWriteFirewall: "read-write:firewall"
        case .readWriteIntegrationConfiguration: "read-write:integration-configuration"
        case .readWriteIntegrationResource: "read-write:integration-resource"
        case .readWriteKms: "read-write:kms"
        case .readWriteMessageboard: "read-write:messageboard"
        case .readWritePageIntegrity: "read-write:page-integrity"
        case .readWriteProject: "read-write:project"
        case .readWriteProjectEnvVars: "read-write:project-env-vars"
        case .readWriteProjectEnvVarsNonProduction: "read-write:project-env-vars-non-production"
        case .readWriteProjectEnvVarsProduction: "read-write:project-env-vars-production"
        case .readWriteProjectFlagsNonProduction: "read-write:project-flags-non-production"
        case .readWriteProjectFlagsProduction: "read-write:project-flags-production"
        case .readWriteProjectMembers: "read-write:project-members"
        case .readWriteProjectProtectionBypass: "read-write:project-protection-bypass"
        case .readWriteProjectTrustedSources: "read-write:project-trusted-sources"
        case .readWriteRemoteCache: "read-write:remote-cache"
        case .readWriteSandbox: "read-write:sandbox"
        case .readWriteSchedule: "read-write:schedule"
        case .readWriteTeamFirewall: "read-write:team-firewall"
        case .readWriteTeamMembers: "read-write:team-members"
        case .readWriteVcr: "read-write:vcr"
        case .readWriteVercelCi: "read-write:vercel-ci"
        case .readWriteWebhooks: "read-write:webhooks"
        case .readAccessGroup: "read:access-group"
        case .readAiGatewayBudgets: "read:ai-gateway-budgets"
        case .readAiGatewayByokCredentials: "read:ai-gateway-byok-credentials"
        case .readAiGatewayGuardrails: "read:ai-gateway-guardrails"
        case .readAiGatewayInferenceHooks: "read:ai-gateway-inference-hooks"
        case .readAiGatewayPrivateModels: "read:ai-gateway-private-models"
        case .readAiGatewayRules: "read:ai-gateway-rules"
        case .readAiGatewayVirtualModelConfigs: "read:ai-gateway-virtual-model-configs"
        case .readAlerts: "read:alerts"
        case .readAuditLog: "read:audit-log"
        case .readAutomations: "read:automations"
        case .readBilling: "read:billing"
        case .readConnect: "read:connect"
        case .readDeployment: "read:deployment"
        case .readDeploymentCheck: "read:deployment-check"
        case .readDomain: "read:domain"
        case .readDrive: "read:drive"
        case .readEvent: "read:event"
        case .readFirewall: "read:firewall"
        case .readIntegrationConfiguration: "read:integration-configuration"
        case .readIntegrationResource: "read:integration-resource"
        case .readKms: "read:kms"
        case .readMessageboard: "read:messageboard"
        case .readMonitoring: "read:monitoring"
        case .readOwnAiTranscripts: "read:own-ai-transcripts"
        case .readPageIntegrity: "read:page-integrity"
        case .readProject: "read:project"
        case .readProjectEnvVarsNonProduction: "read:project-env-vars-non-production"
        case .readProjectEnvVarsProduction: "read:project-env-vars-production"
        case .readProjectFlags: "read:project-flags"
        case .readProjectMembers: "read:project-members"
        case .readProjectTrustedSources: "read:project-trusted-sources"
        case .readRemoteCache: "read:remote-cache"
        case .readSandbox: "read:sandbox"
        case .readSchedule: "read:schedule"
        case .readSpeedInsights: "read:speed-insights"
        case .readTeam: "read:team"
        case .readTeamFirewall: "read:team-firewall"
        case .readVcr: "read:vcr"
        case .readVercelCi: "read:vercel-ci"
        case .readWebAnalytics: "read:web-analytics"
        case .readWebhooks: "read:webhooks"
        case .useAiGateway: "use:ai-gateway"
        case .useKms: "use:kms"
        case .usePrivateNpm: "use:private-npm"
        case .useProjectFlagsOverridesNonProduction: "use:project-flags-overrides-non-production"
        case .useProjectFlagsOverridesProduction: "use:project-flags-overrides-production"
        case .other(let value): value
        }
    }
}

extension Vercel.After {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manageSpeedInsights
        case manageWebAnalytics
        case readWriteAccessGroup
        case readWriteAiGatewayApiKey
        case readWriteAiGatewayBudgets
        case readWriteAiGatewayByokCredentials
        case readWriteAiGatewayGuardrails
        case readWriteAiGatewayInferenceHooks
        case readWriteAiGatewayOwnBudget
        case readWriteAiGatewayPrivateModels
        case readWriteAiGatewayRules
        case readWriteAiGatewayVirtualModelConfigs
        case readWriteAlerts
        case readWriteAutomations
        case readWriteBilling
        case readWriteBlob
        case readWriteConnect
        case readWriteConnectAnyUserToken
        case readWriteConnectAppToken
        case readWriteDeployment
        case readWriteDomain
        case readWriteDomainRegistrar
        case readWriteDrains
        case readWriteDrive
        case readWriteEdgeCache
        case readWriteEdgeConfig
        case readWriteFirewall
        case readWriteIntegrationConfiguration
        case readWriteIntegrationResource
        case readWriteKms
        case readWriteMessageboard
        case readWritePageIntegrity
        case readWriteProject
        case readWriteProjectEnvVars
        case readWriteProjectEnvVarsNonProduction
        case readWriteProjectEnvVarsProduction
        case readWriteProjectFlagsNonProduction
        case readWriteProjectFlagsProduction
        case readWriteProjectMembers
        case readWriteProjectProtectionBypass
        case readWriteProjectTrustedSources
        case readWriteRemoteCache
        case readWriteSandbox
        case readWriteSchedule
        case readWriteTeamFirewall
        case readWriteTeamMembers
        case readWriteVcr
        case readWriteVercelCi
        case readWriteWebhooks
        case readAccessGroup
        case readAiGatewayBudgets
        case readAiGatewayByokCredentials
        case readAiGatewayGuardrails
        case readAiGatewayInferenceHooks
        case readAiGatewayPrivateModels
        case readAiGatewayRules
        case readAiGatewayVirtualModelConfigs
        case readAlerts
        case readAuditLog
        case readAutomations
        case readBilling
        case readConnect
        case readDeployment
        case readDeploymentCheck
        case readDomain
        case readDrive
        case readEvent
        case readFirewall
        case readIntegrationConfiguration
        case readIntegrationResource
        case readKms
        case readMessageboard
        case readMonitoring
        case readOwnAiTranscripts
        case readPageIntegrity
        case readProject
        case readProjectEnvVarsNonProduction
        case readProjectEnvVarsProduction
        case readProjectFlags
        case readProjectMembers
        case readProjectTrustedSources
        case readRemoteCache
        case readSandbox
        case readSchedule
        case readSpeedInsights
        case readTeam
        case readTeamFirewall
        case readVcr
        case readVercelCi
        case readWebAnalytics
        case readWebhooks
        case useAiGateway
        case useKms
        case usePrivateNpm
        case useProjectFlagsOverridesNonProduction
        case useProjectFlagsOverridesProduction
        case other(String)
    }
}
