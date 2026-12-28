import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEventType: Hashable, Sendable, JSON.Coded {
        public var categories: [Vercel.ListEventType.Categories]
        public var description: String
        public var name: Vercel.ListEventType.Name
        public var deprecated: Bool?
        @Named("replacedBy")
        public var replacedBy: [Vercel.ListEventType.ReplacedBy]?

        public init(
            categories: [Vercel.ListEventType.Categories],
            description: String,
            name: Vercel.ListEventType.Name,
            deprecated: Bool? = nil,
            replacedBy: [Vercel.ListEventType.ReplacedBy]? = nil
        ) {
            self.categories = categories
            self.description = description
            self.name = name
            self.deprecated = deprecated
            self.replacedBy = replacedBy
        }
    }
}

extension Vercel.ListEventType.Categories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "ai": .ai
            case "ai-gateway": .aiGateway
            case "billing": .billing
            case "connect": .connect
            case "deployment": .deployment
            case "domain": .domain
            case "edge": .edge
            case "env-variable": .envVariable
            case "feature-flags": .featureFlags
            case "firewall": .firewall
            case "integration": .integration
            case "microfrontends": .microfrontends
            case "network": .network
            case "observability": .observability
            case "other": .other
            case "project": .project
            case "security": .security
            case "storage": .storage
            case "team": .team
            case "v0": .v0
            case "vercel-app": .vercelApp
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .ai: "ai"
        case .aiGateway: "ai-gateway"
        case .billing: "billing"
        case .connect: "connect"
        case .deployment: "deployment"
        case .domain: "domain"
        case .edge: "edge"
        case .envVariable: "env-variable"
        case .featureFlags: "feature-flags"
        case .firewall: "firewall"
        case .integration: "integration"
        case .microfrontends: "microfrontends"
        case .network: "network"
        case .observability: "observability"
        case .other: "other"
        case .project: "project"
        case .security: "security"
        case .storage: "storage"
        case .team: "team"
        case .v0: "v0"
        case .vercelApp: "vercel-app"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension Vercel.ListEventType.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access-group-created": .accessGroupCreated
            case "access-group-deleted": .accessGroupDeleted
            case "access-group-project-updated": .accessGroupProjectUpdated
            case "access-group-updated": .accessGroupUpdated
            case "access-group-user-added": .accessGroupUserAdded
            case "access-group-user-removed": .accessGroupUserRemoved
            case "admin-agentic-provisioning-account-unlinked": .adminAgenticProvisioningAccountUnlinked
            case "admin-observability-disabled": .adminObservabilityDisabled
            case "admin-plan-updated": .adminPlanUpdated
            case "admin-preview-deployment-suffix-clear": .adminPreviewDeploymentSuffixClear
            case "admin-project-transfer-request-canceled": .adminProjectTransferRequestCanceled
            case "admin-saml-idp-material-deleted": .adminSamlIdpMaterialDeleted
            case "admin-saml-idp-material-set": .adminSamlIdpMaterialSet
            case "admin-saml-login-provider-changed": .adminSamlLoginProviderChanged
            case "admin-saml-sp-signing-key-created": .adminSamlSpSigningKeyCreated
            case "admin-saml-sp-signing-key-updated": .adminSamlSpSigningKeyUpdated
            case "admin-secondary-email-added": .adminSecondaryEmailAdded
            case "admin-secondary-email-removed": .adminSecondaryEmailRemoved
            case "admin-team-name-update": .adminTeamNameUpdate
            case "admin-team-slug-update": .adminTeamSlugUpdate
            case "admin-user-delete": .adminUserDelete
            case "admin-user-primary-email-updated": .adminUserPrimaryEmailUpdated
            case "admin-username-updated": .adminUsernameUpdated
            case "agentic-provisioning-account-blocked": .agenticProvisioningAccountBlocked
            case "agentic-provisioning-account-linked": .agenticProvisioningAccountLinked
            case "agentic-provisioning-account-relinked": .agenticProvisioningAccountRelinked
            case "agentic-provisioning-account-unlinked": .agenticProvisioningAccountUnlinked
            case "agentic-provisioning-credentials-rotated": .agenticProvisioningCredentialsRotated
            case "agentic-provisioning-plan-changed": .agenticProvisioningPlanChanged
            case "agentic-provisioning-team-created": .agenticProvisioningTeamCreated
            case "ai-agent-usage-billing": .aiAgentUsageBilling
            case "ai-agent-usage-billing-consent": .aiAgentUsageBillingConsent
            case "ai-alert-investigation": .aiAlertInvestigation
            case "ai-code-review": .aiCodeReview
            case "ai-code-review-scope": .aiCodeReviewScope
            case "ai-gateway-access-policy-created": .aiGatewayAccessPolicyCreated
            case "ai-gateway-access-policy-deleted": .aiGatewayAccessPolicyDeleted
            case "ai-gateway-access-policy-member-added": .aiGatewayAccessPolicyMemberAdded
            case "ai-gateway-access-policy-member-removed": .aiGatewayAccessPolicyMemberRemoved
            case "ai-gateway-access-policy-updated": .aiGatewayAccessPolicyUpdated
            case "ai-gateway-ai-tracing-retention-updated": .aiGatewayAiTracingRetentionUpdated
            case "ai-gateway-api-key-created": .aiGatewayApiKeyCreated
            case "ai-gateway-api-key-deleted": .aiGatewayApiKeyDeleted
            case "ai-gateway-api-key-quota-updated": .aiGatewayApiKeyQuotaUpdated
            case "ai-gateway-auto-reload-updated": .aiGatewayAutoReloadUpdated
            case "ai-gateway-auto-router-created": .aiGatewayAutoRouterCreated
            case "ai-gateway-auto-router-deleted": .aiGatewayAutoRouterDeleted
            case "ai-gateway-auto-router-updated": .aiGatewayAutoRouterUpdated
            case "ai-gateway-budget-default-updated": .aiGatewayBudgetDefaultUpdated
            case "ai-gateway-byok-credential-created": .aiGatewayByokCredentialCreated
            case "ai-gateway-byok-credential-deleted": .aiGatewayByokCredentialDeleted
            case "ai-gateway-byok-credential-updated": .aiGatewayByokCredentialUpdated
            case "ai-gateway-byok-model-mappings-updated": .aiGatewayByokModelMappingsUpdated
            case "ai-gateway-credits-purchased": .aiGatewayCreditsPurchased
            case "ai-gateway-guardrails-updated": .aiGatewayGuardrailsUpdated
            case "ai-gateway-headquarters-updated": .aiGatewayHeadquartersUpdated
            case "ai-gateway-hipaa-compliance-toggled": .aiGatewayHipaaComplianceToggled
            case "ai-gateway-inference-hooks-consent-given": .aiGatewayInferenceHooksConsentGiven
            case "ai-gateway-inference-hooks-endpoint-updated": .aiGatewayInferenceHooksEndpointUpdated
            case "ai-gateway-inference-hooks-headers-cleared": .aiGatewayInferenceHooksHeadersCleared
            case "ai-gateway-inference-hooks-headers-updated": .aiGatewayInferenceHooksHeadersUpdated
            case "ai-gateway-inference-hooks-option-changed": .aiGatewayInferenceHooksOptionChanged
            case "ai-gateway-inference-hooks-previous-signing-secret-retired": .aiGatewayInferenceHooksPreviousSigningSecretRetired
            case "ai-gateway-inference-hooks-removed": .aiGatewayInferenceHooksRemoved
            case "ai-gateway-inference-hooks-settings-updated": .aiGatewayInferenceHooksSettingsUpdated
            case "ai-gateway-inference-hooks-signing-secret-created": .aiGatewayInferenceHooksSigningSecretCreated
            case "ai-gateway-inference-hooks-signing-secret-rotated": .aiGatewayInferenceHooksSigningSecretRotated
            case "ai-gateway-inference-hooks-toggled": .aiGatewayInferenceHooksToggled
            case "ai-gateway-inference-regions-updated": .aiGatewayInferenceRegionsUpdated
            case "ai-gateway-member-budget-changes": .aiGatewayMemberBudgetChanges
            case "ai-gateway-model-allowlist-models-updated": .aiGatewayModelAllowlistModelsUpdated
            case "ai-gateway-model-allowlist-toggled": .aiGatewayModelAllowlistToggled
            case "ai-gateway-model-catalog-alert-settings-updated": .aiGatewayModelCatalogAlertSettingsUpdated
            case "ai-gateway-policy-override-updated": .aiGatewayPolicyOverrideUpdated
            case "ai-gateway-private-model-created": .aiGatewayPrivateModelCreated
            case "ai-gateway-private-model-deleted": .aiGatewayPrivateModelDeleted
            case "ai-gateway-private-model-updated": .aiGatewayPrivateModelUpdated
            case "ai-gateway-private-provider-created": .aiGatewayPrivateProviderCreated
            case "ai-gateway-private-provider-deleted": .aiGatewayPrivateProviderDeleted
            case "ai-gateway-private-provider-updated": .aiGatewayPrivateProviderUpdated
            case "ai-gateway-prompt-training-opt-out-toggled": .aiGatewayPromptTrainingOptOutToggled
            case "ai-gateway-provider-allowlist-providers-updated": .aiGatewayProviderAllowlistProvidersUpdated
            case "ai-gateway-provider-allowlist-toggled": .aiGatewayProviderAllowlistToggled
            case "ai-gateway-router-archived": .aiGatewayRouterArchived
            case "ai-gateway-router-created": .aiGatewayRouterCreated
            case "ai-gateway-router-deleted": .aiGatewayRouterDeleted
            case "ai-gateway-router-restored": .aiGatewayRouterRestored
            case "ai-gateway-router-updated": .aiGatewayRouterUpdated
            case "ai-gateway-rule-created": .aiGatewayRuleCreated
            case "ai-gateway-rule-deleted": .aiGatewayRuleDeleted
            case "ai-gateway-rule-updated": .aiGatewayRuleUpdated
            case "ai-gateway-scope-budget-updated": .aiGatewayScopeBudgetUpdated
            case "ai-gateway-system-credential-fallback-opt-out-toggled": .aiGatewaySystemCredentialFallbackOptOutToggled
            case "ai-gateway-transcripts-default-disabled": .aiGatewayTranscriptsDefaultDisabled
            case "ai-gateway-transcripts-default-enabled": .aiGatewayTranscriptsDefaultEnabled
            case "ai-gateway-transcripts-disabled": .aiGatewayTranscriptsDisabled
            case "ai-gateway-transcripts-enabled": .aiGatewayTranscriptsEnabled
            case "ai-gateway-transcripts-retention-updated": .aiGatewayTranscriptsRetentionUpdated
            case "ai-gateway-virtual-model-config-archived": .aiGatewayVirtualModelConfigArchived
            case "ai-gateway-virtual-model-config-created": .aiGatewayVirtualModelConfigCreated
            case "ai-gateway-virtual-model-config-deleted": .aiGatewayVirtualModelConfigDeleted
            case "ai-gateway-virtual-model-config-restored": .aiGatewayVirtualModelConfigRestored
            case "ai-gateway-virtual-model-config-updated": .aiGatewayVirtualModelConfigUpdated
            case "ai-gateway-zero-data-retention-toggled": .aiGatewayZeroDataRetentionToggled
            case "ai-omniagent": .aiOmniagent
            case "ai-security-review": .aiSecurityReview
            case "ai-verification": .aiVerification
            case "alert-group-acknowledged": .alertGroupAcknowledged
            case "alert-group-detected": .alertGroupDetected
            case "alert-group-investigation-completed": .alertGroupInvestigationCompleted
            case "alert-group-investigation-requested": .alertGroupInvestigationRequested
            case "alert-group-mute-updated": .alertGroupMuteUpdated
            case "alert-group-muted": .alertGroupMuted
            case "alert-group-published": .alertGroupPublished
            case "alert-group-unacknowledged": .alertGroupUnacknowledged
            case "alert-group-unmuted": .alertGroupUnmuted
            case "alert-investigation-project-allowlist-updated": .alertInvestigationProjectAllowlistUpdated
            case "alert-investigation-severity-scope-updated": .alertInvestigationSeverityScopeUpdated
            case "alert-resolved": .alertResolved
            case "alert-rule-created": .alertRuleCreated
            case "alert-rule-deleted": .alertRuleDeleted
            case "alert-rule-updated": .alertRuleUpdated
            case "alias": .alias
            case "alias-chown": .aliasChown
            case "alias-delete": .aliasDelete
            case "alias-invite-created": .aliasInviteCreated
            case "alias-invite-joined": .aliasInviteJoined
            case "alias-invite-revoked": .aliasInviteRevoked
            case "alias-protection-bypass-created": .aliasProtectionBypassCreated
            case "alias-protection-bypass-exception": .aliasProtectionBypassException
            case "alias-protection-bypass-regenerated": .aliasProtectionBypassRegenerated
            case "alias-protection-bypass-revoked": .aliasProtectionBypassRevoked
            case "alias-system": .aliasSystem
            case "alias-user-scoped-access-denied": .aliasUserScopedAccessDenied
            case "alias-user-scoped-access-granted": .aliasUserScopedAccessGranted
            case "alias-user-scoped-access-requested": .aliasUserScopedAccessRequested
            case "alias-user-scoped-access-revoked": .aliasUserScopedAccessRevoked
            case "aliases-assigned": .aliasesAssigned
            case "api-key-updated": .apiKeyUpdated
            case "attack-mode-disabled": .attackModeDisabled
            case "attack-mode-enabled": .attackModeEnabled
            case "audit-log-export-downloaded": .auditLogExportDownloaded
            case "audit-log-export-requested": .auditLogExportRequested
            case "authorization-session-created": .authorizationSessionCreated
            case "authorization-session-revoked": .authorizationSessionRevoked
            case "authorize-git-deployment": .authorizeGitDeployment
            case "auto-expose-system-envs": .autoExposeSystemEnvs
            case "automation-approval-changed": .automationApprovalChanged
            case "avatar": .avatar
            case "billing-settings-updated": .billingSettingsUpdated
            case "bulk-redirects-settings-updated": .bulkRedirectsSettingsUpdated
            case "bulk-redirects-version-promoted": .bulkRedirectsVersionPromoted
            case "bulk-redirects-version-restored": .bulkRedirectsVersionRestored
            case "cert": .cert
            case "cert-autorenew": .certAutorenew
            case "cert-chown": .certChown
            case "cert-clone": .certClone
            case "cert-delete": .certDelete
            case "cert-renew": .certRenew
            case "cert-replace": .certReplace
            case "cert-system-create": .certSystemCreate
            case "code-owners-assume-owners": .codeOwnersAssumeOwners
            case "code-owners-config-updated": .codeOwnersConfigUpdated
            case "compliance-document-downloaded": .complianceDocumentDownloaded
            case "compliance-document-previewed": .complianceDocumentPreviewed
            case "compliance-documents-bulk-downloaded": .complianceDocumentsBulkDownloaded
            case "concurrent-builds-update": .concurrentBuildsUpdate
            case "connect-approve-connector-request": .connectApproveConnectorRequest
            case "connect-attach-project": .connectAttachProject
            case "connect-bitbucket": .connectBitbucket
            case "connect-bitbucket-app": .connectBitbucketApp
            case "connect-branding-updated": .connectBrandingUpdated
            case "connect-cancel-mcp-event-subscription": .connectCancelMcpEventSubscription
            case "connect-configuration-created": .connectConfigurationCreated
            case "connect-configuration-deleted": .connectConfigurationDeleted
            case "connect-configuration-link-updated": .connectConfigurationLinkUpdated
            case "connect-configuration-linked": .connectConfigurationLinked
            case "connect-configuration-unlinked": .connectConfigurationUnlinked
            case "connect-configuration-updated": .connectConfigurationUpdated
            case "connect-create-connector": .connectCreateConnector
            case "connect-create-mcp-event-subscription": .connectCreateMcpEventSubscription
            case "connect-delete-connector": .connectDeleteConnector
            case "connect-delete-connector-request": .connectDeleteConnectorRequest
            case "connect-delete-installation": .connectDeleteInstallation
            case "connect-detach-project": .connectDetachProject
            case "connect-github": .connectGithub
            case "connect-github-custom-host": .connectGithubCustomHost
            case "connect-github-limited": .connectGithubLimited
            case "connect-gitlab": .connectGitlab
            case "connect-gitlab-app": .connectGitlabApp
            case "connect-import-tokens": .connectImportTokens
            case "connect-provision-connector-request": .connectProvisionConnectorRequest
            case "connect-reject-connector-request": .connectRejectConnectorRequest
            case "connect-revoke-all-tokens": .connectRevokeAllTokens
            case "connect-submit-connector-request": .connectSubmitConnectorRequest
            case "connect-update-connector": .connectUpdateConnector
            case "connect-update-connector-request": .connectUpdateConnectorRequest
            case "connect-update-trigger-destinations": .connectUpdateTriggerDestinations
            case "connect-upsert-installation": .connectUpsertInstallation
            case "connect-withdraw-connector-request": .connectWithdrawConnectorRequest
            case "custom-alert-created": .customAlertCreated
            case "custom-alert-deleted": .customAlertDeleted
            case "custom-alert-updated": .customAlertUpdated
            case "custom-environments-settings-updated": .customEnvironmentsSettingsUpdated
            case "custom-metric-metadata-deleted": .customMetricMetadataDeleted
            case "custom-metric-metadata-updated": .customMetricMetadataUpdated
            case "custom-suffix-clear": .customSuffixClear
            case "custom-suffix-disable": .customSuffixDisable
            case "custom-suffix-enable": .customSuffixEnable
            case "custom-suffix-pending": .customSuffixPending
            case "custom-suffix-ready": .customSuffixReady
            case "default-password-protection": .defaultPasswordProtection
            case "default-sso-protection": .defaultSsoProtection
            case "deploy-hook-created": .deployHookCreated
            case "deploy-hook-deduped": .deployHookDeduped
            case "deploy-hook-deleted": .deployHookDeleted
            case "deploy-hook-processed": .deployHookProcessed
            case "deployment": .deployment
            case "deployment-check-created": .deploymentCheckCreated
            case "deployment-check-deleted": .deploymentCheckDeleted
            case "deployment-check-updated": .deploymentCheckUpdated
            case "deployment-chown": .deploymentChown
            case "deployment-creation-blocked": .deploymentCreationBlocked
            case "deployment-delete": .deploymentDelete
            case "deployment-policy-blocked": .deploymentPolicyBlocked
            case "deployment-protection-access-requests": .deploymentProtectionAccessRequests
            case "deployment-undeleted": .deploymentUndeleted
            case "disabled-integration-installation-removed": .disabledIntegrationInstallationRemoved
            case "disconnect-bitbucket-app": .disconnectBitbucketApp
            case "disconnect-entire": .disconnectEntire
            case "disconnect-entire-installation": .disconnectEntireInstallation
            case "disconnect-github": .disconnectGithub
            case "disconnect-github-custom-host": .disconnectGithubCustomHost
            case "disconnect-github-limited": .disconnectGithubLimited
            case "disconnect-gitlab-app": .disconnectGitlabApp
            case "dns-add": .dnsAdd
            case "dns-delete": .dnsDelete
            case "dns-record-internal": .dnsRecordInternal
            case "dns-update": .dnsUpdate
            case "dns-zonefile-import": .dnsZonefileImport
            case "domain": .domain
            case "domain-buy": .domainBuy
            case "domain-cdn": .domainCdn
            case "domain-chown": .domainChown
            case "domain-custom-ns-change": .domainCustomNsChange
            case "domain-delegated": .domainDelegated
            case "domain-delete": .domainDelete
            case "domain-ech-change": .domainEchChange
            case "domain-move-in": .domainMoveIn
            case "domain-move-out": .domainMoveOut
            case "domain-move-out-request-sent": .domainMoveOutRequestSent
            case "domain-renew-change": .domainRenewChange
            case "domain-service-type-updated": .domainServiceTypeUpdated
            case "domain-transfer-in": .domainTransferIn
            case "domain-transfer-in-canceled": .domainTransferInCanceled
            case "domain-transfer-in-completed": .domainTransferInCompleted
            case "domain-zone-change": .domainZoneChange
            case "domain-zone-change-internal": .domainZoneChangeInternal
            case "drain-created": .drainCreated
            case "drain-deleted": .drainDeleted
            case "drain-disabled": .drainDisabled
            case "drain-enabled": .drainEnabled
            case "drain-updated": .drainUpdated
            case "drive-created": .driveCreated
            case "drive-deleted": .driveDeleted
            case "drive-snapshot-created": .driveSnapshotCreated
            case "drive-snapshot-deleted": .driveSnapshotDeleted
            case "edge-cache-dangerously-delete-by-src-images": .edgeCacheDangerouslyDeleteBySrcImages
            case "edge-cache-dangerously-delete-by-tags": .edgeCacheDangerouslyDeleteByTags
            case "edge-cache-dangerously-delete-immutable-static": .edgeCacheDangerouslyDeleteImmutableStatic
            case "edge-cache-invalidate-by-src-images": .edgeCacheInvalidateBySrcImages
            case "edge-cache-invalidate-by-tags": .edgeCacheInvalidateByTags
            case "edge-cache-purge-all": .edgeCachePurgeAll
            case "edge-cache-rollback-purge": .edgeCacheRollbackPurge
            case "edge-config-backup-restored": .edgeConfigBackupRestored
            case "edge-config-created": .edgeConfigCreated
            case "edge-config-deleted": .edgeConfigDeleted
            case "edge-config-items-updated": .edgeConfigItemsUpdated
            case "edge-config-schema-deleted": .edgeConfigSchemaDeleted
            case "edge-config-schema-updated": .edgeConfigSchemaUpdated
            case "edge-config-token-created": .edgeConfigTokenCreated
            case "edge-config-token-deleted": .edgeConfigTokenDeleted
            case "edge-config-transfer-in": .edgeConfigTransferIn
            case "edge-config-transfer-out": .edgeConfigTransferOut
            case "edge-config-updated": .edgeConfigUpdated
            case "email": .email
            case "email-notification-rule-removed": .emailNotificationRuleRemoved
            case "email-notification-rule-updated": .emailNotificationRuleUpdated
            case "emu-member-removed-unverified-domain": .emuMemberRemovedUnverifiedDomain
            case "enforce-disjunctive-production-secrets": .enforceDisjunctiveProductionSecrets
            case "enforce-sensitive-environment-variables": .enforceSensitiveEnvironmentVariables
            case "env-variable-add": .envVariableAdd
            case "env-variable-delete": .envVariableDelete
            case "env-variable-edit": .envVariableEdit
            case "env-variable-masked": .envVariableMasked
            case "env-variable-read": .envVariableRead
            case "env-variable-read:cli:dev": .envVariableReadCliDev
            case "env-variable-read:cli:env:add": .envVariableReadCliEnvAdd
            case "env-variable-read:cli:env:ls": .envVariableReadCliEnvLs
            case "env-variable-read:cli:env:pull": .envVariableReadCliEnvPull
            case "env-variable-read:cli:env:rm": .envVariableReadCliEnvRm
            case "env-variable-read:cli:pull": .envVariableReadCliPull
            case "env-variable-read:unknown-source": .envVariableReadUnknownSource
            case "env-variable-read:v0:env:pull": .envVariableReadV0EnvPull
            case "env-variable-rotated": .envVariableRotated
            case "experiment-created": .experimentCreated
            case "experiment-deleted": .experimentDeleted
            case "experiment-transitioned": .experimentTransitioned
            case "experiment-updated": .experimentUpdated
            case "firewall-bypass-created": .firewallBypassCreated
            case "firewall-bypass-deleted": .firewallBypassDeleted
            case "firewall-conditional-bypass-created": .firewallConditionalBypassCreated
            case "firewall-conditional-bypass-deleted": .firewallConditionalBypassDeleted
            case "firewall-conditional-bypass-updated": .firewallConditionalBypassUpdated
            case "firewall-config-modified": .firewallConfigModified
            case "firewall-config-promoted": .firewallConfigPromoted
            case "firewall-config-removed": .firewallConfigRemoved
            case "firewall-managed-rulegroup-updated": .firewallManagedRulegroupUpdated
            case "firewall-managed-ruleset-updated": .firewallManagedRulesetUpdated
            case "flag": .flag
            case "flag-archived": .flagArchived
            case "flag-created": .flagCreated
            case "flag-deleted": .flagDeleted
            case "flag-unarchived": .flagUnarchived
            case "flag-updated": .flagUpdated
            case "flags-connection-created": .flagsConnectionCreated
            case "flags-connection-deleted": .flagsConnectionDeleted
            case "flags-explorer-subscription": .flagsExplorerSubscription
            case "flags-layer-created": .flagsLayerCreated
            case "flags-layer-deleted": .flagsLayerDeleted
            case "flags-layer-updated": .flagsLayerUpdated
            case "flags-overrides-signed": .flagsOverridesSigned
            case "flags-sdk-key": .flagsSdkKey
            case "flags-sdk-key-added": .flagsSdkKeyAdded
            case "flags-sdk-key-deleted": .flagsSdkKeyDeleted
            case "flags-sdk-key-read": .flagsSdkKeyRead
            case "flags-segment": .flagsSegment
            case "flags-settings": .flagsSettings
            case "flags-transferred": .flagsTransferred
            case "flat-rate-cdn-auto-upgrade-consent": .flatRateCdnAutoUpgradeConsent
            case "flat-rate-cdn-migration-opt-out": .flatRateCdnMigrationOptOut
            case "git-integration-repo-push": .gitIntegrationRepoPush
            case "git-repository-claim-updated": .gitRepositoryClaimUpdated
            case "git_account_integration_link_added": .gitAccountIntegrationLinkAdded
            case "global-config-backup-restored": .globalConfigBackupRestored
            case "global-config-created": .globalConfigCreated
            case "global-config-deleted": .globalConfigDeleted
            case "global-config-items-updated": .globalConfigItemsUpdated
            case "global-config-schema-deleted": .globalConfigSchemaDeleted
            case "global-config-schema-updated": .globalConfigSchemaUpdated
            case "global-config-token-created": .globalConfigTokenCreated
            case "global-config-token-deleted": .globalConfigTokenDeleted
            case "global-config-transfer-in": .globalConfigTransferIn
            case "global-config-transfer-out": .globalConfigTransferOut
            case "global-config-updated": .globalConfigUpdated
            case "instant-rollback-created": .instantRollbackCreated
            case "integration-access-token-settings-updated": .integrationAccessTokenSettingsUpdated
            case "integration-configuration-credential-revoked": .integrationConfigurationCredentialRevoked
            case "integration-configuration-credential-rotated": .integrationConfigurationCredentialRotated
            case "integration-configuration-owner-changed": .integrationConfigurationOwnerChanged
            case "integration-configuration-scope-change-confirmed": .integrationConfigurationScopeChangeConfirmed
            case "integration-configuration-transfer-in-success": .integrationConfigurationTransferInSuccess
            case "integration-configuration-transfer-out-success": .integrationConfigurationTransferOutSuccess
            case "integration-configurations-disabled": .integrationConfigurationsDisabled
            case "integration-installation-billing-plan-updated": .integrationInstallationBillingPlanUpdated
            case "integration-installation-completed": .integrationInstallationCompleted
            case "integration-installation-permission-updated": .integrationInstallationPermissionUpdated
            case "integration-installation-removed": .integrationInstallationRemoved
            case "integration-previous-secret-revoked": .integrationPreviousSecretRevoked
            case "integration-resource-redis-command-executed": .integrationResourceRedisCommandExecuted
            case "integration-resource-sql-query-executed": .integrationResourceSqlQueryExecuted
            case "integration-resource-token-minted": .integrationResourceTokenMinted
            case "integration-resource-token-rotation-policy-updated": .integrationResourceTokenRotationPolicyUpdated
            case "integration-resource-token-signing-key-activated": .integrationResourceTokenSigningKeyActivated
            case "integration-resource-token-signing-key-rotated": .integrationResourceTokenSigningKeyRotated
            case "integration-scope-changed": .integrationScopeChanged
            case "integration-secret-rotated": .integrationSecretRotated
            case "invoice-modified": .invoiceModified
            case "invoice-refunded": .invoiceRefunded
            case "invoice-reissued": .invoiceReissued
            case "kms-issuer-created": .kmsIssuerCreated
            case "kms-issuer-deleted": .kmsIssuerDeleted
            case "kms-issuer-key-activated": .kmsIssuerKeyActivated
            case "kms-issuer-key-created": .kmsIssuerKeyCreated
            case "kms-issuer-key-revoked": .kmsIssuerKeyRevoked
            case "kms-issuer-key-rotated": .kmsIssuerKeyRotated
            case "kms-issuer-policy-created": .kmsIssuerPolicyCreated
            case "kms-issuer-policy-deleted": .kmsIssuerPolicyDeleted
            case "kms-issuer-policy-updated": .kmsIssuerPolicyUpdated
            case "kms-issuer-updated": .kmsIssuerUpdated
            case "log-drain-created": .logDrainCreated
            case "log-drain-deleted": .logDrainDeleted
            case "log-drain-disabled": .logDrainDisabled
            case "log-drain-enabled": .logDrainEnabled
            case "login": .login
            case "login-connection-linked": .loginConnectionLinked
            case "login-connection-unlinked": .loginConnectionUnlinked
            case "managed-project-config-updated": .managedProjectConfigUpdated
            case "managed-project-request-token-created": .managedProjectRequestTokenCreated
            case "manual-deployment-promotion-created": .manualDeploymentPromotionCreated
            case "marketplace-auto-card-collection-updated": .marketplaceAutoCardCollectionUpdated
            case "marketplace-billing-collection-updated": .marketplaceBillingCollectionUpdated
            case "marketplace-flex-commit-opt-in": .marketplaceFlexCommitOptIn
            case "marketplace-integration-allowlist-updated": .marketplaceIntegrationAllowlistUpdated
            case "messageboard-channel-created": .messageboardChannelCreated
            case "messageboard-channel-updated": .messageboardChannelUpdated
            case "messageboard-created": .messageboardCreated
            case "messageboard-deleted": .messageboardDeleted
            case "messageboard-grant-created": .messageboardGrantCreated
            case "messageboard-grant-revoked": .messageboardGrantRevoked
            case "messageboard-grant-updated": .messageboardGrantUpdated
            case "messageboard-private-channel-created": .messageboardPrivateChannelCreated
            case "messageboard-private-channel-updated": .messageboardPrivateChannelUpdated
            case "messageboard-private-created": .messageboardPrivateCreated
            case "messageboard-private-deleted": .messageboardPrivateDeleted
            case "messageboard-private-grant-created": .messageboardPrivateGrantCreated
            case "messageboard-private-grant-revoked": .messageboardPrivateGrantRevoked
            case "messageboard-private-grant-updated": .messageboardPrivateGrantUpdated
            case "messageboard-private-project-granted": .messageboardPrivateProjectGranted
            case "messageboard-private-project-revoked": .messageboardPrivateProjectRevoked
            case "messageboard-private-restored": .messageboardPrivateRestored
            case "messageboard-private-sync-created": .messageboardPrivateSyncCreated
            case "messageboard-private-sync-removed": .messageboardPrivateSyncRemoved
            case "messageboard-private-updated": .messageboardPrivateUpdated
            case "messageboard-project-channel-created": .messageboardProjectChannelCreated
            case "messageboard-project-created": .messageboardProjectCreated
            case "messageboard-project-granted": .messageboardProjectGranted
            case "messageboard-project-private-channel-created": .messageboardProjectPrivateChannelCreated
            case "messageboard-project-revoked": .messageboardProjectRevoked
            case "messageboard-restored": .messageboardRestored
            case "messageboard-schema-registered": .messageboardSchemaRegistered
            case "messageboard-sync-created": .messageboardSyncCreated
            case "messageboard-sync-removed": .messageboardSyncRemoved
            case "messageboard-updated": .messageboardUpdated
            case "messageboard-visibility-updated": .messageboardVisibilityUpdated
            case "microfrontend-group-added": .microfrontendGroupAdded
            case "microfrontend-group-deleted": .microfrontendGroupDeleted
            case "microfrontend-group-updated": .microfrontendGroupUpdated
            case "microfrontend-project-added-to-group": .microfrontendProjectAddedToGroup
            case "microfrontend-project-removed-from-group": .microfrontendProjectRemovedFromGroup
            case "microfrontend-project-updated": .microfrontendProjectUpdated
            case "monitoring-alert-updated": .monitoringAlertUpdated
            case "monitoring-disabled": .monitoringDisabled
            case "monitoring-enabled": .monitoringEnabled
            case "oauth-app-connection-created": .oauthAppConnectionCreated
            case "oauth-app-connection-removed": .oauthAppConnectionRemoved
            case "oauth-app-connection-updated": .oauthAppConnectionUpdated
            case "oauth-app-created": .oauthAppCreated
            case "oauth-app-deleted": .oauthAppDeleted
            case "oauth-app-secret-deleted": .oauthAppSecretDeleted
            case "oauth-app-secret-generated": .oauthAppSecretGenerated
            case "oauth-app-token-created": .oauthAppTokenCreated
            case "oauth-app-updated": .oauthAppUpdated
            case "observability-disabled": .observabilityDisabled
            case "observability-enabled": .observabilityEnabled
            case "observability-plus-project-disabled": .observabilityPlusProjectDisabled
            case "observability-plus-project-enabled": .observabilityPlusProjectEnabled
            case "oidc-policy-created": .oidcPolicyCreated
            case "oidc-policy-deleted": .oidcPolicyDeleted
            case "oidc-policy-updated": .oidcPolicyUpdated
            case "oidc-policy-used-to-obtain-app-token": .oidcPolicyUsedToObtainAppToken
            case "org-firewall-config-modified": .orgFirewallConfigModified
            case "org-firewall-config-promoted": .orgFirewallConfigPromoted
            case "organization-admin-grant": .organizationAdminGrant
            case "organization-admin-invite-revoked": .organizationAdminInviteRevoked
            case "organization-admin-removed": .organizationAdminRemoved
            case "organization-avatar-update": .organizationAvatarUpdate
            case "organization-create": .organizationCreate
            case "organization-delete": .organizationDelete
            case "organization-domain-verification-created": .organizationDomainVerificationCreated
            case "organization-domain-verification-deleted": .organizationDomainVerificationDeleted
            case "organization-domain-verification-verified": .organizationDomainVerificationVerified
            case "organization-dsync-activate": .organizationDsyncActivate
            case "organization-dsync-delete": .organizationDsyncDelete
            case "organization-dsync-group-delete": .organizationDsyncGroupDelete
            case "organization-dsync-group-upsert": .organizationDsyncGroupUpsert
            case "organization-dsync-sync-start": .organizationDsyncSyncStart
            case "organization-emu-domains-merged": .organizationEmuDomainsMerged
            case "organization-emu-team-updated": .organizationEmuTeamUpdated
            case "organization-emu-updated": .organizationEmuUpdated
            case "organization-mfa-updated": .organizationMfaUpdated
            case "organization-name-update": .organizationNameUpdate
            case "organization-slug-update": .organizationSlugUpdate
            case "organization-sso-adopted": .organizationSsoAdopted
            case "organization-sso-deleted": .organizationSsoDeleted
            case "organization-sso-enforced": .organizationSsoEnforced
            case "organization-sso-new-teams-update": .organizationSsoNewTeamsUpdate
            case "organization-team-add": .organizationTeamAdd
            case "organization-team-create": .organizationTeamCreate
            case "organization-team-delete": .organizationTeamDelete
            case "organization-team-dsync-update": .organizationTeamDsyncUpdate
            case "organization-team-sso-update": .organizationTeamSsoUpdate
            case "organization-update-account-flow-dismissed": .organizationUpdateAccountFlowDismissed
            case "organization-update-account-flow-triggered": .organizationUpdateAccountFlowTriggered
            case "owner-blocked": .ownerBlocked
            case "owner-soft-blocked": .ownerSoftBlocked
            case "owner-soft-unblocked": .ownerSoftUnblocked
            case "owner-unblocked": .ownerUnblocked
            case "page-integrity-config-updated": .pageIntegrityConfigUpdated
            case "page-integrity-header-approved": .pageIntegrityHeaderApproved
            case "page-integrity-header-rejected": .pageIntegrityHeaderRejected
            case "page-integrity-inventory-cleared": .pageIntegrityInventoryCleared
            case "page-integrity-resource-approved": .pageIntegrityResourceApproved
            case "page-integrity-resource-deleted": .pageIntegrityResourceDeleted
            case "page-integrity-resource-rejected": .pageIntegrityResourceRejected
            case "page-integrity-script-approval-rule-created": .pageIntegrityScriptApprovalRuleCreated
            case "page-integrity-script-approval-rule-deleted": .pageIntegrityScriptApprovalRuleDeleted
            case "passkey-created": .passkeyCreated
            case "passkey-deleted": .passkeyDeleted
            case "passkey-updated": .passkeyUpdated
            case "passport-access-granted": .passportAccessGranted
            case "password-protection-disabled": .passwordProtectionDisabled
            case "password-protection-enabled": .passwordProtectionEnabled
            case "payment-method-added": .paymentMethodAdded
            case "payment-method-default-updated": .paymentMethodDefaultUpdated
            case "payment-method-removed": .paymentMethodRemoved
            case "perimeter-created": .perimeterCreated
            case "perimeter-deleted": .perimeterDeleted
            case "perimeter-renamed": .perimeterRenamed
            case "perimeter-rolled-back": .perimeterRolledBack
            case "perimeter-updated": .perimeterUpdated
            case "plan": .plan
            case "plan-cancelation-scheduled": .planCancelationScheduled
            case "plan-cancelation-unscheduled": .planCancelationUnscheduled
            case "preview-deployment-suffix-disabled": .previewDeploymentSuffixDisabled
            case "preview-deployment-suffix-enabled": .previewDeploymentSuffixEnabled
            case "preview-deployment-suffix-update": .previewDeploymentSuffixUpdate
            case "privatelink-endpoint-created": .privatelinkEndpointCreated
            case "privatelink-endpoint-deleted": .privatelinkEndpointDeleted
            case "privatelink-endpoint-reconciled": .privatelinkEndpointReconciled
            case "privatelink-endpoint-updated": .privatelinkEndpointUpdated
            case "product-paused": .productPaused
            case "product-resumed": .productResumed
            case "production-branch-updated": .productionBranchUpdated
            case "project-add-alias": .projectAddAlias
            case "project-add-redirect": .projectAddRedirect
            case "project-affected-projects-deployments-updated": .projectAffectedProjectsDeploymentsUpdated
            case "project-alias-configured-change": .projectAliasConfiguredChange
            case "project-analytics-disabled": .projectAnalyticsDisabled
            case "project-analytics-enabled": .projectAnalyticsEnabled
            case "project-auto-assign-custom-production-domains-updated": .projectAutoAssignCustomProductionDomainsUpdated
            case "project-automation-bypass": .projectAutomationBypass
            case "project-avatar-dark-mode-update": .projectAvatarDarkModeUpdate
            case "project-avatar-update": .projectAvatarUpdate
            case "project-build-command-updated": .projectBuildCommandUpdated
            case "project-build-logs-and-source-protection-updated": .projectBuildLogsAndSourceProtectionUpdated
            case "project-build-machine-architecture-updated": .projectBuildMachineArchitectureUpdated
            case "project-build-machine-updated": .projectBuildMachineUpdated
            case "project-card-widget-preference-updated": .projectCardWidgetPreferenceUpdated
            case "project-client-cert-delete": .projectClientCertDelete
            case "project-client-cert-upload": .projectClientCertUpload
            case "project-connect-configurations": .projectConnectConfigurations
            case "project-consolidated-git-commit-status-updated": .projectConsolidatedGitCommitStatusUpdated
            case "project-created": .projectCreated
            case "project-cron-jobs-toggled": .projectCronJobsToggled
            case "project-custom-environment-created": .projectCustomEnvironmentCreated
            case "project-custom-environment-deleted": .projectCustomEnvironmentDeleted
            case "project-custom-environment-schedules-default-updated": .projectCustomEnvironmentSchedulesDefaultUpdated
            case "project-custom-environment-updated": .projectCustomEnvironmentUpdated
            case "project-customer-success-code-visibility-updated": .projectCustomerSuccessCodeVisibilityUpdated
            case "project-delete": .projectDelete
            case "project-deployment-policy-updated": .projectDeploymentPolicyUpdated
            case "project-deployment-retention-updated": .projectDeploymentRetentionUpdated
            case "project-directory-listing": .projectDirectoryListing
            case "project-domain-deleted": .projectDomainDeleted
            case "project-domain-moved": .projectDomainMoved
            case "project-domain-unverified": .projectDomainUnverified
            case "project-domain-updated": .projectDomainUpdated
            case "project-domain-verified": .projectDomainVerified
            case "project-elastic-concurrency-updated": .projectElasticConcurrencyUpdated
            case "project-expiration-locked": .projectExpirationLocked
            case "project-expiration-reached": .projectExpirationReached
            case "project-expiration-removed": .projectExpirationRemoved
            case "project-expiration-scheduled": .projectExpirationScheduled
            case "project-expiration-unlocked": .projectExpirationUnlocked
            case "project-external-rewrite-caching-updated": .projectExternalRewriteCachingUpdated
            case "project-framework-updated": .projectFrameworkUpdated
            case "project-function-cpu-memory": .projectFunctionCpuMemory
            case "project-function-failover": .projectFunctionFailover
            case "project-function-max-duration": .projectFunctionMaxDuration
            case "project-function-regions": .projectFunctionRegions
            case "project-functions-beta-updated": .projectFunctionsBetaUpdated
            case "project-functions-fluid-disabled": .projectFunctionsFluidDisabled
            case "project-functions-fluid-enabled": .projectFunctionsFluidEnabled
            case "project-git-commit-comments-toggled": .projectGitCommitCommentsToggled
            case "project-git-commit-status-toggled": .projectGitCommitStatusToggled
            case "project-git-create-deployments-toggled": .projectGitCreateDeploymentsToggled
            case "project-git-credential-attestation-created": .projectGitCredentialAttestationCreated
            case "project-git-credential-attestation-deleted": .projectGitCredentialAttestationDeleted
            case "project-git-credential-bound-created": .projectGitCredentialBoundCreated
            case "project-git-credential-bound-deleted": .projectGitCredentialBoundDeleted
            case "project-git-credential-bound-updated": .projectGitCredentialBoundUpdated
            case "project-git-credential-grant-attestation-revoked": .projectGitCredentialGrantAttestationRevoked
            case "project-git-credential-grant-attested": .projectGitCredentialGrantAttested
            case "project-git-credential-grant-created": .projectGitCredentialGrantCreated
            case "project-git-credential-grant-deleted": .projectGitCredentialGrantDeleted
            case "project-git-credential-grant-updated": .projectGitCredentialGrantUpdated
            case "project-git-credential-token-minted": .projectGitCredentialTokenMinted
            case "project-git-fork-protection-updated": .projectGitForkProtectionUpdated
            case "project-git-lfs-toggled": .projectGitLfsToggled
            case "project-git-pr-comments-toggled": .projectGitPrCommentsToggled
            case "project-git-repository-connected": .projectGitRepositoryConnected
            case "project-git-repository-disconnected": .projectGitRepositoryDisconnected
            case "project-git-repository-dispatch-events-toggled": .projectGitRepositoryDispatchEventsToggled
            case "project-git-require-verified-commits-toggled": .projectGitRequireVerifiedCommitsToggled
            case "project-ignored-build-step-updated": .projectIgnoredBuildStepUpdated
            case "project-install-command-updated": .projectInstallCommandUpdated
            case "project-member-added": .projectMemberAdded
            case "project-member-invited": .projectMemberInvited
            case "project-member-removed": .projectMemberRemoved
            case "project-member-removed-batch": .projectMemberRemovedBatch
            case "project-member-updated": .projectMemberUpdated
            case "project-move-in-success": .projectMoveInSuccess
            case "project-move-out-failed": .projectMoveOutFailed
            case "project-move-out-started": .projectMoveOutStarted
            case "project-move-out-success": .projectMoveOutSuccess
            case "project-name": .projectName
            case "project-node-version-updated": .projectNodeVersionUpdated
            case "project-oidc-issuer-mode-updated": .projectOidcIssuerModeUpdated
            case "project-oidc-token-created": .projectOidcTokenCreated
            case "project-options-allowlist": .projectOptionsAllowlist
            case "project-output-directory-updated": .projectOutputDirectoryUpdated
            case "project-passport-updated": .projectPassportUpdated
            case "project-password-protection": .projectPasswordProtection
            case "project-paused": .projectPaused
            case "project-perimeters-updated": .projectPerimetersUpdated
            case "project-preview-deployment-suffix": .projectPreviewDeploymentSuffix
            case "project-preview-environment-branch-tracking-updated": .projectPreviewEnvironmentBranchTrackingUpdated
            case "project-prioritize-production-builds-updated": .projectPrioritizeProductionBuildsUpdated
            case "project-program-enrollment-changed": .projectProgramEnrollmentChanged
            case "project-protected-sourcemaps-updated": .projectProtectedSourcemapsUpdated
            case "project-remove-vercel-request-headers-updated": .projectRemoveVercelRequestHeadersUpdated
            case "project-rollback-description-updated": .projectRollbackDescriptionUpdated
            case "project-rolling-release-aborted": .projectRollingReleaseAborted
            case "project-rolling-release-approved": .projectRollingReleaseApproved
            case "project-rolling-release-completed": .projectRollingReleaseCompleted
            case "project-rolling-release-configured": .projectRollingReleaseConfigured
            case "project-rolling-release-continued": .projectRollingReleaseContinued
            case "project-rolling-release-disabled": .projectRollingReleaseDisabled
            case "project-rolling-release-enabled": .projectRollingReleaseEnabled
            case "project-rolling-release-paused": .projectRollingReleasePaused
            case "project-rolling-release-started": .projectRollingReleaseStarted
            case "project-rolling-release-timer": .projectRollingReleaseTimer
            case "project-root-directory-updated": .projectRootDirectoryUpdated
            case "project-routes-version-promoted": .projectRoutesVersionPromoted
            case "project-routes-version-restored": .projectRoutesVersionRestored
            case "project-sandbox-config-updated": .projectSandboxConfigUpdated
            case "project-sandbox-url-protection-updated": .projectSandboxUrlProtectionUpdated
            case "project-skew-protection-allowed-domains-updated": .projectSkewProtectionAllowedDomainsUpdated
            case "project-skew-protection-max-age-updated": .projectSkewProtectionMaxAgeUpdated
            case "project-skew-protection-threshold-updated": .projectSkewProtectionThresholdUpdated
            case "project-source-files-outside-root-directory-updated": .projectSourceFilesOutsideRootDirectoryUpdated
            case "project-speed-insights-disabled": .projectSpeedInsightsDisabled
            case "project-speed-insights-enabled": .projectSpeedInsightsEnabled
            case "project-speed-insights-free-data-started": .projectSpeedInsightsFreeDataStarted
            case "project-sso-protection": .projectSsoProtection
            case "project-static-ips-updated": .projectStaticIpsUpdated
            case "project-transfer-request-accepted": .projectTransferRequestAccepted
            case "project-transfer-request-canceled": .projectTransferRequestCanceled
            case "project-transfer-request-created": .projectTransferRequestCreated
            case "project-transfer-request-rejected": .projectTransferRequestRejected
            case "project-transfer-request-rejected-by-destination": .projectTransferRequestRejectedByDestination
            case "project-trusted-ips": .projectTrustedIps
            case "project-trusted-sources": .projectTrustedSources
            case "project-unpaused": .projectUnpaused
            case "project-web-analytics-disabled": .projectWebAnalyticsDisabled
            case "project-web-analytics-enabled": .projectWebAnalyticsEnabled
            case "protected-git-scope-added": .protectedGitScopeAdded
            case "protected-git-scope-removed": .protectedGitScopeRemoved
            case "repository-ci-env-variable-create": .repositoryCiEnvVariableCreate
            case "repository-ci-env-variable-delete": .repositoryCiEnvVariableDelete
            case "repository-ci-env-variable-update": .repositoryCiEnvVariableUpdate
            case "runtime-cache-purge-all": .runtimeCachePurgeAll
            case "saml-connection-created": .samlConnectionCreated
            case "saml-connection-deleted": .samlConnectionDeleted
            case "saml-idp-material-deleted": .samlIdpMaterialDeleted
            case "saml-idp-material-pending-set": .samlIdpMaterialPendingSet
            case "saml-idp-material-set": .samlIdpMaterialSet
            case "saml-idp-material-system-deleted": .samlIdpMaterialSystemDeleted
            case "saml-idp-material-system-set": .samlIdpMaterialSystemSet
            case "saml-login-provider-changed": .samlLoginProviderChanged
            case "sandbox-ai-gateway-credentials-configured": .sandboxAiGatewayCredentialsConfigured
            case "sandbox-alias-assigned": .sandboxAliasAssigned
            case "sandbox-alias-delete": .sandboxAliasDelete
            case "sandbox-drive-created": .sandboxDriveCreated
            case "sandbox-drive-deleted": .sandboxDriveDeleted
            case "sandbox-drive-snapshot-created": .sandboxDriveSnapshotCreated
            case "sandbox-drive-snapshot-deleted": .sandboxDriveSnapshotDeleted
            case "sandbox-expiry-notification-lead-time-updated": .sandboxExpiryNotificationLeadTimeUpdated
            case "sandbox-npm-credentials-configured": .sandboxNpmCredentialsConfigured
            case "sandbox-processes-updated": .sandboxProcessesUpdated
            case "sandbox-signed-commit-identity-configured": .sandboxSignedCommitIdentityConfigured
            case "sandbox-snapshot-regions-updated": .sandboxSnapshotRegionsUpdated
            case "scale": .scale
            case "scale-auto": .scaleAuto
            case "schedule-created": .scheduleCreated
            case "schedule-deleted": .scheduleDeleted
            case "schedule-disabled": .scheduleDisabled
            case "schedule-enabled": .scheduleEnabled
            case "schedule-invoked": .scheduleInvoked
            case "schedule-payload-read": .schedulePayloadRead
            case "schedule-updated": .scheduleUpdated
            case "secondary-email-added": .secondaryEmailAdded
            case "secondary-email-removed": .secondaryEmailRemoved
            case "secondary-email-verified": .secondaryEmailVerified
            case "secret-add": .secretAdd
            case "secret-delete": .secretDelete
            case "secret-rename": .secretRename
            case "security-list-created": .securityListCreated
            case "security-list-deleted": .securityListDeleted
            case "security-list-updated": .securityListUpdated
            case "security-plus-updated": .securityPlusUpdated
            case "set-bio": .setBio
            case "set-name": .setName
            case "set-profiles": .setProfiles
            case "set-scale": .setScale
            case "shared-env-variable-create": .sharedEnvVariableCreate
            case "shared-env-variable-delete": .sharedEnvVariableDelete
            case "shared-env-variable-read": .sharedEnvVariableRead
            case "shared-env-variable-repo-link": .sharedEnvVariableRepoLink
            case "shared-env-variable-repo-unlink": .sharedEnvVariableRepoUnlink
            case "shared-env-variable-update": .sharedEnvVariableUpdate
            case "show-ip-addresses": .showIpAddresses
            case "signup": .signup
            case "signup-via-bitbucket": .signupViaBitbucket
            case "signup-via-github": .signupViaGithub
            case "signup-via-gitlab": .signupViaGitlab
            case "speed-insights-settings-updated": .speedInsightsSettingsUpdated
            case "spend-created": .spendCreated
            case "spend-deleted": .spendDeleted
            case "spend-updated": .spendUpdated
            case "sso-login": .ssoLogin
            case "startup-terms-accepted": .startupTermsAccepted
            case "storage-accept-tos": .storageAcceptTos
            case "storage-access-token-set": .storageAccessTokenSet
            case "storage-accessed-data-browser": .storageAccessedDataBrowser
            case "storage-connect-project": .storageConnectProject
            case "storage-create": .storageCreate
            case "storage-delete": .storageDelete
            case "storage-disconnect-project": .storageDisconnectProject
            case "storage-disconnect-projects": .storageDisconnectProjects
            case "storage-inactive-store-deleted": .storageInactiveStoreDeleted
            case "storage-reset-credentials": .storageResetCredentials
            case "storage-resource-repl-command": .storageResourceReplCommand
            case "storage-set-locked": .storageSetLocked
            case "storage-transfer-in-success": .storageTransferInSuccess
            case "storage-transfer-out-success": .storageTransferOutSuccess
            case "storage-transfer-request-created": .storageTransferRequestCreated
            case "storage-update": .storageUpdate
            case "storage-update-project-connection": .storageUpdateProjectConnection
            case "storage-upgrade-project-connection-to-oidc": .storageUpgradeProjectConnectionToOidc
            case "storage-view-secret": .storageViewSecret
            case "strict-connectors": .strictConnectors
            case "strict-deployment-protection-settings": .strictDeploymentProtectionSettings
            case "strict-password-protection-settings": .strictPasswordProtectionSettings
            case "strict-shareable-links": .strictShareableLinks
            case "subscription-created": .subscriptionCreated
            case "subscription-product-added": .subscriptionProductAdded
            case "subscription-product-removed": .subscriptionProductRemoved
            case "subscription-updated": .subscriptionUpdated
            case "support-session-created": .supportSessionCreated
            case "team": .team
            case "team-agent-billing-migration-decision-changed": .teamAgentBillingMigrationDecisionChanged
            case "team-avatar-update": .teamAvatarUpdate
            case "team-collaboration-settings-updated": .teamCollaborationSettingsUpdated
            case "team-data-cache-user-disabled-updated": .teamDataCacheUserDisabledUpdated
            case "team-default-build-machine-updated": .teamDefaultBuildMachineUpdated
            case "team-default-passport-updated": .teamDefaultPassportUpdated
            case "team-delete": .teamDelete
            case "team-deployment-policy-updated": .teamDeploymentPolicyUpdated
            case "team-deployment-storage-high-retention-opt-in": .teamDeploymentStorageHighRetentionOptIn
            case "team-deployment-storage-retention-opt-out": .teamDeploymentStorageRetentionOptOut
            case "team-domain-verification-created": .teamDomainVerificationCreated
            case "team-domain-verification-deleted": .teamDomainVerificationDeleted
            case "team-domain-verification-verified": .teamDomainVerificationVerified
            case "team-email-domain-update": .teamEmailDomainUpdate
            case "team-emu-updated": .teamEmuUpdated
            case "team-ended-trial": .teamEndedTrial
            case "team-firewall-config-modified": .teamFirewallConfigModified
            case "team-firewall-config-promoted": .teamFirewallConfigPromoted
            case "team-git-repository-dispatch-events-toggled": .teamGitRepositoryDispatchEventsToggled
            case "team-git-require-verified-commits-toggled": .teamGitRequireVerifiedCommitsToggled
            case "team-invite-bulk-delete": .teamInviteBulkDelete
            case "team-invite-code-reset": .teamInviteCodeReset
            case "team-invite-link-created": .teamInviteLinkCreated
            case "team-invite-link-deleted": .teamInviteLinkDeleted
            case "team-ip-blocking-rules-created": .teamIpBlockingRulesCreated
            case "team-ip-blocking-rules-removed": .teamIpBlockingRulesRemoved
            case "team-member-add": .teamMemberAdd
            case "team-member-confirm-request": .teamMemberConfirmRequest
            case "team-member-decline-request": .teamMemberDeclineRequest
            case "team-member-delete": .teamMemberDelete
            case "team-member-entitlement-added": .teamMemberEntitlementAdded
            case "team-member-entitlement-canceled": .teamMemberEntitlementCanceled
            case "team-member-entitlement-reactivated": .teamMemberEntitlementReactivated
            case "team-member-entitlement-removed": .teamMemberEntitlementRemoved
            case "team-member-join": .teamMemberJoin
            case "team-member-leave": .teamMemberLeave
            case "team-member-request-access": .teamMemberRequestAccess
            case "team-member-role-update": .teamMemberRoleUpdate
            case "team-member-sso-authorization-attempt": .teamMemberSsoAuthorizationAttempt
            case "team-mfa-enforcement-updated": .teamMfaEnforcementUpdated
            case "team-name-update": .teamNameUpdate
            case "team-paid-invoice": .teamPaidInvoice
            case "team-program-enrollment-changed": .teamProgramEnrollmentChanged
            case "team-remote-caching-purge": .teamRemoteCachingPurge
            case "team-remote-caching-update": .teamRemoteCachingUpdate
            case "team-runtime-cache-updated": .teamRuntimeCacheUpdated
            case "team-saml-enforced": .teamSamlEnforced
            case "team-saml-roles": .teamSamlRoles
            case "team-slug-update": .teamSlugUpdate
            case "team-tokens-invalidated": .teamTokensInvalidated
            case "tracing-configured": .tracingConfigured
            case "tracing-disabled": .tracingDisabled
            case "tracing-paused": .tracingPaused
            case "tracing-resumed": .tracingResumed
            case "unlink-login-connection": .unlinkLoginConnection
            case "update-account-flow-dismissed": .updateAccountFlowDismissed
            case "update-account-flow-triggered": .updateAccountFlowTriggered
            case "user-auto-block-configured": .userAutoBlockConfigured
            case "user-blocked": .userBlocked
            case "user-delete": .userDelete
            case "user-delete-requested": .userDeleteRequested
            case "user-emu-account-archived": .userEmuAccountArchived
            case "user-emu-account-deleted": .userEmuAccountDeleted
            case "user-emu-account-recovered": .userEmuAccountRecovered
            case "user-emu-account-update-opted-in": .userEmuAccountUpdateOptedIn
            case "user-emu-account-update-opted-out": .userEmuAccountUpdateOptedOut
            case "user-emu-recovery-email-sent": .userEmuRecoveryEmailSent
            case "user-emu-recovery-initiated": .userEmuRecoveryInitiated
            case "user-emu-toggled": .userEmuToggled
            case "user-landing-page-updated": .userLandingPageUpdated
            case "user-mfa-challenge-failed": .userMfaChallengeFailed
            case "user-mfa-challenge-initiated": .userMfaChallengeInitiated
            case "user-mfa-challenge-verified": .userMfaChallengeVerified
            case "user-mfa-change-failed": .userMfaChangeFailed
            case "user-mfa-configuration-updated": .userMfaConfigurationUpdated
            case "user-mfa-recovery-code-used": .userMfaRecoveryCodeUsed
            case "user-mfa-recovery-codes-regenerated": .userMfaRecoveryCodesRegenerated
            case "user-mfa-removed": .userMfaRemoved
            case "user-mfa-setup-skipped": .userMfaSetupSkipped
            case "user-mfa-totp-verification-started": .userMfaTotpVerificationStarted
            case "user-mfa-totp-verified": .userMfaTotpVerified
            case "user-phone-removed": .userPhoneRemoved
            case "user-phone-updated": .userPhoneUpdated
            case "user-primary-email-updated": .userPrimaryEmailUpdated
            case "user-provider-email-claim-evaluated": .userProviderEmailClaimEvaluated
            case "user-sudo-mode-removed": .userSudoModeRemoved
            case "user-token-created": .userTokenCreated
            case "user-token-deleted": .userTokenDeleted
            case "user-tokens-deleted": .userTokensDeleted
            case "user-unblocked": .userUnblocked
            case "username": .username
            case "v0-chat-ai-usage": .v0ChatAiUsage
            case "v0-chat-created": .v0ChatCreated
            case "v0-chat-message-sent": .v0ChatMessageSent
            case "v0-migration-payment-confirmed": .v0MigrationPaymentConfirmed
            case "v0-migration-subscription-completed": .v0MigrationSubscriptionCompleted
            case "v0-shared-pool-credit-limit-default-updated": .v0SharedPoolCreditLimitDefaultUpdated
            case "v0-shared-pool-credit-limit-updated": .v0SharedPoolCreditLimitUpdated
            case "vcr-image-deleted": .vcrImageDeleted
            case "vcr-image-pulled": .vcrImagePulled
            case "vcr-image-pushed": .vcrImagePushed
            case "vcr-repository-created": .vcrRepositoryCreated
            case "vcr-repository-deleted": .vcrRepositoryDeleted
            case "vcr-repository-permission-added": .vcrRepositoryPermissionAdded
            case "vcr-repository-permission-removed": .vcrRepositoryPermissionRemoved
            case "vcr-repository-permissions-cleared": .vcrRepositoryPermissionsCleared
            case "vcr-repository-visibility-changed": .vcrRepositoryVisibilityChanged
            case "vercel-agent-elevated-permissions-approved": .vercelAgentElevatedPermissionsApproved
            case "vercel-agent-elevated-permissions-closed": .vercelAgentElevatedPermissionsClosed
            case "vercel-agent-elevated-permissions-denied": .vercelAgentElevatedPermissionsDenied
            case "vercel-agent-elevated-permissions-requested": .vercelAgentElevatedPermissionsRequested
            case "vercel-agent-security-finding-closed": .vercelAgentSecurityFindingClosed
            case "vercel-agent-security-finding-created": .vercelAgentSecurityFindingCreated
            case "vercel-agent-security-finding-dismissed": .vercelAgentSecurityFindingDismissed
            case "vercel-agent-security-finding-fix-applied": .vercelAgentSecurityFindingFixApplied
            case "vercel-agent-security-finding-reopened": .vercelAgentSecurityFindingReopened
            case "vercel-agent-security-finding-resolved": .vercelAgentSecurityFindingResolved
            case "vercel-agent-security-review-policy-deleted": .vercelAgentSecurityReviewPolicyDeleted
            case "vercel-agent-security-review-policy-updated": .vercelAgentSecurityReviewPolicyUpdated
            case "vercel-agent-session-created": .vercelAgentSessionCreated
            case "vercel-agent-team-trial-credits-applied": .vercelAgentTeamTrialCreditsApplied
            case "vercel-app-installation-request-dismissed": .vercelAppInstallationRequestDismissed
            case "vercel-app-installation-requested": .vercelAppInstallationRequested
            case "vercel-app-installation-updated": .vercelAppInstallationUpdated
            case "vercel-app-installed": .vercelAppInstalled
            case "vercel-app-tokens-revoked": .vercelAppTokensRevoked
            case "vercel-app-uninstalled": .vercelAppUninstalled
            case "vercel-ci-repository-github-runners-updated": .vercelCiRepositoryGithubRunnersUpdated
            case "vercel-ci-repository-settings-updated": .vercelCiRepositorySettingsUpdated
            case "vercel-ci-run-approved": .vercelCiRunApproved
            case "vercel-ci-run-canceled": .vercelCiRunCanceled
            case "vercel-ci-task-analysis-created": .vercelCiTaskAnalysisCreated
            case "vercel-postgres-connection-limit-changed": .vercelPostgresConnectionLimitChanged
            case "vercel-postgres-database-created": .vercelPostgresDatabaseCreated
            case "vercel-postgres-database-deleted": .vercelPostgresDatabaseDeleted
            case "vercel-postgres-database-token-created": .vercelPostgresDatabaseTokenCreated
            case "vercel-postgres-pool-tier-changed": .vercelPostgresPoolTierChanged
            case "vercel-postgres-sql-query-executed": .vercelPostgresSqlQueryExecuted
            case "vercel-toolbar": .vercelToolbar
            case "vpc-peering-connection-accepted": .vpcPeeringConnectionAccepted
            case "vpc-peering-connection-deleted": .vpcPeeringConnectionDeleted
            case "vpc-peering-connection-rejected": .vpcPeeringConnectionRejected
            case "vpc-peering-connection-updated": .vpcPeeringConnectionUpdated
            case "vulnerability-banner-dismissed": .vulnerabilityBannerDismissed
            case "web-analytics-summary-subscription-updated": .webAnalyticsSummarySubscriptionUpdated
            case "web-analytics-tier-updated": .webAnalyticsTierUpdated
            case "webhook-created": .webhookCreated
            case "webhook-deleted": .webhookDeleted
            case "webhook-updated": .webhookUpdated
            case "workflow-deployment-key-accessed": .workflowDeploymentKeyAccessed
            case "workflow-run-reenqueued": .workflowRunReenqueued
            case "xaa-updated": .xaaUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessGroupCreated: "access-group-created"
        case .accessGroupDeleted: "access-group-deleted"
        case .accessGroupProjectUpdated: "access-group-project-updated"
        case .accessGroupUpdated: "access-group-updated"
        case .accessGroupUserAdded: "access-group-user-added"
        case .accessGroupUserRemoved: "access-group-user-removed"
        case .adminAgenticProvisioningAccountUnlinked: "admin-agentic-provisioning-account-unlinked"
        case .adminObservabilityDisabled: "admin-observability-disabled"
        case .adminPlanUpdated: "admin-plan-updated"
        case .adminPreviewDeploymentSuffixClear: "admin-preview-deployment-suffix-clear"
        case .adminProjectTransferRequestCanceled: "admin-project-transfer-request-canceled"
        case .adminSamlIdpMaterialDeleted: "admin-saml-idp-material-deleted"
        case .adminSamlIdpMaterialSet: "admin-saml-idp-material-set"
        case .adminSamlLoginProviderChanged: "admin-saml-login-provider-changed"
        case .adminSamlSpSigningKeyCreated: "admin-saml-sp-signing-key-created"
        case .adminSamlSpSigningKeyUpdated: "admin-saml-sp-signing-key-updated"
        case .adminSecondaryEmailAdded: "admin-secondary-email-added"
        case .adminSecondaryEmailRemoved: "admin-secondary-email-removed"
        case .adminTeamNameUpdate: "admin-team-name-update"
        case .adminTeamSlugUpdate: "admin-team-slug-update"
        case .adminUserDelete: "admin-user-delete"
        case .adminUserPrimaryEmailUpdated: "admin-user-primary-email-updated"
        case .adminUsernameUpdated: "admin-username-updated"
        case .agenticProvisioningAccountBlocked: "agentic-provisioning-account-blocked"
        case .agenticProvisioningAccountLinked: "agentic-provisioning-account-linked"
        case .agenticProvisioningAccountRelinked: "agentic-provisioning-account-relinked"
        case .agenticProvisioningAccountUnlinked: "agentic-provisioning-account-unlinked"
        case .agenticProvisioningCredentialsRotated: "agentic-provisioning-credentials-rotated"
        case .agenticProvisioningPlanChanged: "agentic-provisioning-plan-changed"
        case .agenticProvisioningTeamCreated: "agentic-provisioning-team-created"
        case .aiAgentUsageBilling: "ai-agent-usage-billing"
        case .aiAgentUsageBillingConsent: "ai-agent-usage-billing-consent"
        case .aiAlertInvestigation: "ai-alert-investigation"
        case .aiCodeReview: "ai-code-review"
        case .aiCodeReviewScope: "ai-code-review-scope"
        case .aiGatewayAccessPolicyCreated: "ai-gateway-access-policy-created"
        case .aiGatewayAccessPolicyDeleted: "ai-gateway-access-policy-deleted"
        case .aiGatewayAccessPolicyMemberAdded: "ai-gateway-access-policy-member-added"
        case .aiGatewayAccessPolicyMemberRemoved: "ai-gateway-access-policy-member-removed"
        case .aiGatewayAccessPolicyUpdated: "ai-gateway-access-policy-updated"
        case .aiGatewayAiTracingRetentionUpdated: "ai-gateway-ai-tracing-retention-updated"
        case .aiGatewayApiKeyCreated: "ai-gateway-api-key-created"
        case .aiGatewayApiKeyDeleted: "ai-gateway-api-key-deleted"
        case .aiGatewayApiKeyQuotaUpdated: "ai-gateway-api-key-quota-updated"
        case .aiGatewayAutoReloadUpdated: "ai-gateway-auto-reload-updated"
        case .aiGatewayAutoRouterCreated: "ai-gateway-auto-router-created"
        case .aiGatewayAutoRouterDeleted: "ai-gateway-auto-router-deleted"
        case .aiGatewayAutoRouterUpdated: "ai-gateway-auto-router-updated"
        case .aiGatewayBudgetDefaultUpdated: "ai-gateway-budget-default-updated"
        case .aiGatewayByokCredentialCreated: "ai-gateway-byok-credential-created"
        case .aiGatewayByokCredentialDeleted: "ai-gateway-byok-credential-deleted"
        case .aiGatewayByokCredentialUpdated: "ai-gateway-byok-credential-updated"
        case .aiGatewayByokModelMappingsUpdated: "ai-gateway-byok-model-mappings-updated"
        case .aiGatewayCreditsPurchased: "ai-gateway-credits-purchased"
        case .aiGatewayGuardrailsUpdated: "ai-gateway-guardrails-updated"
        case .aiGatewayHeadquartersUpdated: "ai-gateway-headquarters-updated"
        case .aiGatewayHipaaComplianceToggled: "ai-gateway-hipaa-compliance-toggled"
        case .aiGatewayInferenceHooksConsentGiven: "ai-gateway-inference-hooks-consent-given"
        case .aiGatewayInferenceHooksEndpointUpdated: "ai-gateway-inference-hooks-endpoint-updated"
        case .aiGatewayInferenceHooksHeadersCleared: "ai-gateway-inference-hooks-headers-cleared"
        case .aiGatewayInferenceHooksHeadersUpdated: "ai-gateway-inference-hooks-headers-updated"
        case .aiGatewayInferenceHooksOptionChanged: "ai-gateway-inference-hooks-option-changed"
        case .aiGatewayInferenceHooksPreviousSigningSecretRetired: "ai-gateway-inference-hooks-previous-signing-secret-retired"
        case .aiGatewayInferenceHooksRemoved: "ai-gateway-inference-hooks-removed"
        case .aiGatewayInferenceHooksSettingsUpdated: "ai-gateway-inference-hooks-settings-updated"
        case .aiGatewayInferenceHooksSigningSecretCreated: "ai-gateway-inference-hooks-signing-secret-created"
        case .aiGatewayInferenceHooksSigningSecretRotated: "ai-gateway-inference-hooks-signing-secret-rotated"
        case .aiGatewayInferenceHooksToggled: "ai-gateway-inference-hooks-toggled"
        case .aiGatewayInferenceRegionsUpdated: "ai-gateway-inference-regions-updated"
        case .aiGatewayMemberBudgetChanges: "ai-gateway-member-budget-changes"
        case .aiGatewayModelAllowlistModelsUpdated: "ai-gateway-model-allowlist-models-updated"
        case .aiGatewayModelAllowlistToggled: "ai-gateway-model-allowlist-toggled"
        case .aiGatewayModelCatalogAlertSettingsUpdated: "ai-gateway-model-catalog-alert-settings-updated"
        case .aiGatewayPolicyOverrideUpdated: "ai-gateway-policy-override-updated"
        case .aiGatewayPrivateModelCreated: "ai-gateway-private-model-created"
        case .aiGatewayPrivateModelDeleted: "ai-gateway-private-model-deleted"
        case .aiGatewayPrivateModelUpdated: "ai-gateway-private-model-updated"
        case .aiGatewayPrivateProviderCreated: "ai-gateway-private-provider-created"
        case .aiGatewayPrivateProviderDeleted: "ai-gateway-private-provider-deleted"
        case .aiGatewayPrivateProviderUpdated: "ai-gateway-private-provider-updated"
        case .aiGatewayPromptTrainingOptOutToggled: "ai-gateway-prompt-training-opt-out-toggled"
        case .aiGatewayProviderAllowlistProvidersUpdated: "ai-gateway-provider-allowlist-providers-updated"
        case .aiGatewayProviderAllowlistToggled: "ai-gateway-provider-allowlist-toggled"
        case .aiGatewayRouterArchived: "ai-gateway-router-archived"
        case .aiGatewayRouterCreated: "ai-gateway-router-created"
        case .aiGatewayRouterDeleted: "ai-gateway-router-deleted"
        case .aiGatewayRouterRestored: "ai-gateway-router-restored"
        case .aiGatewayRouterUpdated: "ai-gateway-router-updated"
        case .aiGatewayRuleCreated: "ai-gateway-rule-created"
        case .aiGatewayRuleDeleted: "ai-gateway-rule-deleted"
        case .aiGatewayRuleUpdated: "ai-gateway-rule-updated"
        case .aiGatewayScopeBudgetUpdated: "ai-gateway-scope-budget-updated"
        case .aiGatewaySystemCredentialFallbackOptOutToggled: "ai-gateway-system-credential-fallback-opt-out-toggled"
        case .aiGatewayTranscriptsDefaultDisabled: "ai-gateway-transcripts-default-disabled"
        case .aiGatewayTranscriptsDefaultEnabled: "ai-gateway-transcripts-default-enabled"
        case .aiGatewayTranscriptsDisabled: "ai-gateway-transcripts-disabled"
        case .aiGatewayTranscriptsEnabled: "ai-gateway-transcripts-enabled"
        case .aiGatewayTranscriptsRetentionUpdated: "ai-gateway-transcripts-retention-updated"
        case .aiGatewayVirtualModelConfigArchived: "ai-gateway-virtual-model-config-archived"
        case .aiGatewayVirtualModelConfigCreated: "ai-gateway-virtual-model-config-created"
        case .aiGatewayVirtualModelConfigDeleted: "ai-gateway-virtual-model-config-deleted"
        case .aiGatewayVirtualModelConfigRestored: "ai-gateway-virtual-model-config-restored"
        case .aiGatewayVirtualModelConfigUpdated: "ai-gateway-virtual-model-config-updated"
        case .aiGatewayZeroDataRetentionToggled: "ai-gateway-zero-data-retention-toggled"
        case .aiOmniagent: "ai-omniagent"
        case .aiSecurityReview: "ai-security-review"
        case .aiVerification: "ai-verification"
        case .alertGroupAcknowledged: "alert-group-acknowledged"
        case .alertGroupDetected: "alert-group-detected"
        case .alertGroupInvestigationCompleted: "alert-group-investigation-completed"
        case .alertGroupInvestigationRequested: "alert-group-investigation-requested"
        case .alertGroupMuteUpdated: "alert-group-mute-updated"
        case .alertGroupMuted: "alert-group-muted"
        case .alertGroupPublished: "alert-group-published"
        case .alertGroupUnacknowledged: "alert-group-unacknowledged"
        case .alertGroupUnmuted: "alert-group-unmuted"
        case .alertInvestigationProjectAllowlistUpdated: "alert-investigation-project-allowlist-updated"
        case .alertInvestigationSeverityScopeUpdated: "alert-investigation-severity-scope-updated"
        case .alertResolved: "alert-resolved"
        case .alertRuleCreated: "alert-rule-created"
        case .alertRuleDeleted: "alert-rule-deleted"
        case .alertRuleUpdated: "alert-rule-updated"
        case .alias: "alias"
        case .aliasChown: "alias-chown"
        case .aliasDelete: "alias-delete"
        case .aliasInviteCreated: "alias-invite-created"
        case .aliasInviteJoined: "alias-invite-joined"
        case .aliasInviteRevoked: "alias-invite-revoked"
        case .aliasProtectionBypassCreated: "alias-protection-bypass-created"
        case .aliasProtectionBypassException: "alias-protection-bypass-exception"
        case .aliasProtectionBypassRegenerated: "alias-protection-bypass-regenerated"
        case .aliasProtectionBypassRevoked: "alias-protection-bypass-revoked"
        case .aliasSystem: "alias-system"
        case .aliasUserScopedAccessDenied: "alias-user-scoped-access-denied"
        case .aliasUserScopedAccessGranted: "alias-user-scoped-access-granted"
        case .aliasUserScopedAccessRequested: "alias-user-scoped-access-requested"
        case .aliasUserScopedAccessRevoked: "alias-user-scoped-access-revoked"
        case .aliasesAssigned: "aliases-assigned"
        case .apiKeyUpdated: "api-key-updated"
        case .attackModeDisabled: "attack-mode-disabled"
        case .attackModeEnabled: "attack-mode-enabled"
        case .auditLogExportDownloaded: "audit-log-export-downloaded"
        case .auditLogExportRequested: "audit-log-export-requested"
        case .authorizationSessionCreated: "authorization-session-created"
        case .authorizationSessionRevoked: "authorization-session-revoked"
        case .authorizeGitDeployment: "authorize-git-deployment"
        case .autoExposeSystemEnvs: "auto-expose-system-envs"
        case .automationApprovalChanged: "automation-approval-changed"
        case .avatar: "avatar"
        case .billingSettingsUpdated: "billing-settings-updated"
        case .bulkRedirectsSettingsUpdated: "bulk-redirects-settings-updated"
        case .bulkRedirectsVersionPromoted: "bulk-redirects-version-promoted"
        case .bulkRedirectsVersionRestored: "bulk-redirects-version-restored"
        case .cert: "cert"
        case .certAutorenew: "cert-autorenew"
        case .certChown: "cert-chown"
        case .certClone: "cert-clone"
        case .certDelete: "cert-delete"
        case .certRenew: "cert-renew"
        case .certReplace: "cert-replace"
        case .certSystemCreate: "cert-system-create"
        case .codeOwnersAssumeOwners: "code-owners-assume-owners"
        case .codeOwnersConfigUpdated: "code-owners-config-updated"
        case .complianceDocumentDownloaded: "compliance-document-downloaded"
        case .complianceDocumentPreviewed: "compliance-document-previewed"
        case .complianceDocumentsBulkDownloaded: "compliance-documents-bulk-downloaded"
        case .concurrentBuildsUpdate: "concurrent-builds-update"
        case .connectApproveConnectorRequest: "connect-approve-connector-request"
        case .connectAttachProject: "connect-attach-project"
        case .connectBitbucket: "connect-bitbucket"
        case .connectBitbucketApp: "connect-bitbucket-app"
        case .connectBrandingUpdated: "connect-branding-updated"
        case .connectCancelMcpEventSubscription: "connect-cancel-mcp-event-subscription"
        case .connectConfigurationCreated: "connect-configuration-created"
        case .connectConfigurationDeleted: "connect-configuration-deleted"
        case .connectConfigurationLinkUpdated: "connect-configuration-link-updated"
        case .connectConfigurationLinked: "connect-configuration-linked"
        case .connectConfigurationUnlinked: "connect-configuration-unlinked"
        case .connectConfigurationUpdated: "connect-configuration-updated"
        case .connectCreateConnector: "connect-create-connector"
        case .connectCreateMcpEventSubscription: "connect-create-mcp-event-subscription"
        case .connectDeleteConnector: "connect-delete-connector"
        case .connectDeleteConnectorRequest: "connect-delete-connector-request"
        case .connectDeleteInstallation: "connect-delete-installation"
        case .connectDetachProject: "connect-detach-project"
        case .connectGithub: "connect-github"
        case .connectGithubCustomHost: "connect-github-custom-host"
        case .connectGithubLimited: "connect-github-limited"
        case .connectGitlab: "connect-gitlab"
        case .connectGitlabApp: "connect-gitlab-app"
        case .connectImportTokens: "connect-import-tokens"
        case .connectProvisionConnectorRequest: "connect-provision-connector-request"
        case .connectRejectConnectorRequest: "connect-reject-connector-request"
        case .connectRevokeAllTokens: "connect-revoke-all-tokens"
        case .connectSubmitConnectorRequest: "connect-submit-connector-request"
        case .connectUpdateConnector: "connect-update-connector"
        case .connectUpdateConnectorRequest: "connect-update-connector-request"
        case .connectUpdateTriggerDestinations: "connect-update-trigger-destinations"
        case .connectUpsertInstallation: "connect-upsert-installation"
        case .connectWithdrawConnectorRequest: "connect-withdraw-connector-request"
        case .customAlertCreated: "custom-alert-created"
        case .customAlertDeleted: "custom-alert-deleted"
        case .customAlertUpdated: "custom-alert-updated"
        case .customEnvironmentsSettingsUpdated: "custom-environments-settings-updated"
        case .customMetricMetadataDeleted: "custom-metric-metadata-deleted"
        case .customMetricMetadataUpdated: "custom-metric-metadata-updated"
        case .customSuffixClear: "custom-suffix-clear"
        case .customSuffixDisable: "custom-suffix-disable"
        case .customSuffixEnable: "custom-suffix-enable"
        case .customSuffixPending: "custom-suffix-pending"
        case .customSuffixReady: "custom-suffix-ready"
        case .defaultPasswordProtection: "default-password-protection"
        case .defaultSsoProtection: "default-sso-protection"
        case .deployHookCreated: "deploy-hook-created"
        case .deployHookDeduped: "deploy-hook-deduped"
        case .deployHookDeleted: "deploy-hook-deleted"
        case .deployHookProcessed: "deploy-hook-processed"
        case .deployment: "deployment"
        case .deploymentCheckCreated: "deployment-check-created"
        case .deploymentCheckDeleted: "deployment-check-deleted"
        case .deploymentCheckUpdated: "deployment-check-updated"
        case .deploymentChown: "deployment-chown"
        case .deploymentCreationBlocked: "deployment-creation-blocked"
        case .deploymentDelete: "deployment-delete"
        case .deploymentPolicyBlocked: "deployment-policy-blocked"
        case .deploymentProtectionAccessRequests: "deployment-protection-access-requests"
        case .deploymentUndeleted: "deployment-undeleted"
        case .disabledIntegrationInstallationRemoved: "disabled-integration-installation-removed"
        case .disconnectBitbucketApp: "disconnect-bitbucket-app"
        case .disconnectEntire: "disconnect-entire"
        case .disconnectEntireInstallation: "disconnect-entire-installation"
        case .disconnectGithub: "disconnect-github"
        case .disconnectGithubCustomHost: "disconnect-github-custom-host"
        case .disconnectGithubLimited: "disconnect-github-limited"
        case .disconnectGitlabApp: "disconnect-gitlab-app"
        case .dnsAdd: "dns-add"
        case .dnsDelete: "dns-delete"
        case .dnsRecordInternal: "dns-record-internal"
        case .dnsUpdate: "dns-update"
        case .dnsZonefileImport: "dns-zonefile-import"
        case .domain: "domain"
        case .domainBuy: "domain-buy"
        case .domainCdn: "domain-cdn"
        case .domainChown: "domain-chown"
        case .domainCustomNsChange: "domain-custom-ns-change"
        case .domainDelegated: "domain-delegated"
        case .domainDelete: "domain-delete"
        case .domainEchChange: "domain-ech-change"
        case .domainMoveIn: "domain-move-in"
        case .domainMoveOut: "domain-move-out"
        case .domainMoveOutRequestSent: "domain-move-out-request-sent"
        case .domainRenewChange: "domain-renew-change"
        case .domainServiceTypeUpdated: "domain-service-type-updated"
        case .domainTransferIn: "domain-transfer-in"
        case .domainTransferInCanceled: "domain-transfer-in-canceled"
        case .domainTransferInCompleted: "domain-transfer-in-completed"
        case .domainZoneChange: "domain-zone-change"
        case .domainZoneChangeInternal: "domain-zone-change-internal"
        case .drainCreated: "drain-created"
        case .drainDeleted: "drain-deleted"
        case .drainDisabled: "drain-disabled"
        case .drainEnabled: "drain-enabled"
        case .drainUpdated: "drain-updated"
        case .driveCreated: "drive-created"
        case .driveDeleted: "drive-deleted"
        case .driveSnapshotCreated: "drive-snapshot-created"
        case .driveSnapshotDeleted: "drive-snapshot-deleted"
        case .edgeCacheDangerouslyDeleteBySrcImages: "edge-cache-dangerously-delete-by-src-images"
        case .edgeCacheDangerouslyDeleteByTags: "edge-cache-dangerously-delete-by-tags"
        case .edgeCacheDangerouslyDeleteImmutableStatic: "edge-cache-dangerously-delete-immutable-static"
        case .edgeCacheInvalidateBySrcImages: "edge-cache-invalidate-by-src-images"
        case .edgeCacheInvalidateByTags: "edge-cache-invalidate-by-tags"
        case .edgeCachePurgeAll: "edge-cache-purge-all"
        case .edgeCacheRollbackPurge: "edge-cache-rollback-purge"
        case .edgeConfigBackupRestored: "edge-config-backup-restored"
        case .edgeConfigCreated: "edge-config-created"
        case .edgeConfigDeleted: "edge-config-deleted"
        case .edgeConfigItemsUpdated: "edge-config-items-updated"
        case .edgeConfigSchemaDeleted: "edge-config-schema-deleted"
        case .edgeConfigSchemaUpdated: "edge-config-schema-updated"
        case .edgeConfigTokenCreated: "edge-config-token-created"
        case .edgeConfigTokenDeleted: "edge-config-token-deleted"
        case .edgeConfigTransferIn: "edge-config-transfer-in"
        case .edgeConfigTransferOut: "edge-config-transfer-out"
        case .edgeConfigUpdated: "edge-config-updated"
        case .email: "email"
        case .emailNotificationRuleRemoved: "email-notification-rule-removed"
        case .emailNotificationRuleUpdated: "email-notification-rule-updated"
        case .emuMemberRemovedUnverifiedDomain: "emu-member-removed-unverified-domain"
        case .enforceDisjunctiveProductionSecrets: "enforce-disjunctive-production-secrets"
        case .enforceSensitiveEnvironmentVariables: "enforce-sensitive-environment-variables"
        case .envVariableAdd: "env-variable-add"
        case .envVariableDelete: "env-variable-delete"
        case .envVariableEdit: "env-variable-edit"
        case .envVariableMasked: "env-variable-masked"
        case .envVariableRead: "env-variable-read"
        case .envVariableReadCliDev: "env-variable-read:cli:dev"
        case .envVariableReadCliEnvAdd: "env-variable-read:cli:env:add"
        case .envVariableReadCliEnvLs: "env-variable-read:cli:env:ls"
        case .envVariableReadCliEnvPull: "env-variable-read:cli:env:pull"
        case .envVariableReadCliEnvRm: "env-variable-read:cli:env:rm"
        case .envVariableReadCliPull: "env-variable-read:cli:pull"
        case .envVariableReadUnknownSource: "env-variable-read:unknown-source"
        case .envVariableReadV0EnvPull: "env-variable-read:v0:env:pull"
        case .envVariableRotated: "env-variable-rotated"
        case .experimentCreated: "experiment-created"
        case .experimentDeleted: "experiment-deleted"
        case .experimentTransitioned: "experiment-transitioned"
        case .experimentUpdated: "experiment-updated"
        case .firewallBypassCreated: "firewall-bypass-created"
        case .firewallBypassDeleted: "firewall-bypass-deleted"
        case .firewallConditionalBypassCreated: "firewall-conditional-bypass-created"
        case .firewallConditionalBypassDeleted: "firewall-conditional-bypass-deleted"
        case .firewallConditionalBypassUpdated: "firewall-conditional-bypass-updated"
        case .firewallConfigModified: "firewall-config-modified"
        case .firewallConfigPromoted: "firewall-config-promoted"
        case .firewallConfigRemoved: "firewall-config-removed"
        case .firewallManagedRulegroupUpdated: "firewall-managed-rulegroup-updated"
        case .firewallManagedRulesetUpdated: "firewall-managed-ruleset-updated"
        case .flag: "flag"
        case .flagArchived: "flag-archived"
        case .flagCreated: "flag-created"
        case .flagDeleted: "flag-deleted"
        case .flagUnarchived: "flag-unarchived"
        case .flagUpdated: "flag-updated"
        case .flagsConnectionCreated: "flags-connection-created"
        case .flagsConnectionDeleted: "flags-connection-deleted"
        case .flagsExplorerSubscription: "flags-explorer-subscription"
        case .flagsLayerCreated: "flags-layer-created"
        case .flagsLayerDeleted: "flags-layer-deleted"
        case .flagsLayerUpdated: "flags-layer-updated"
        case .flagsOverridesSigned: "flags-overrides-signed"
        case .flagsSdkKey: "flags-sdk-key"
        case .flagsSdkKeyAdded: "flags-sdk-key-added"
        case .flagsSdkKeyDeleted: "flags-sdk-key-deleted"
        case .flagsSdkKeyRead: "flags-sdk-key-read"
        case .flagsSegment: "flags-segment"
        case .flagsSettings: "flags-settings"
        case .flagsTransferred: "flags-transferred"
        case .flatRateCdnAutoUpgradeConsent: "flat-rate-cdn-auto-upgrade-consent"
        case .flatRateCdnMigrationOptOut: "flat-rate-cdn-migration-opt-out"
        case .gitIntegrationRepoPush: "git-integration-repo-push"
        case .gitRepositoryClaimUpdated: "git-repository-claim-updated"
        case .gitAccountIntegrationLinkAdded: "git_account_integration_link_added"
        case .globalConfigBackupRestored: "global-config-backup-restored"
        case .globalConfigCreated: "global-config-created"
        case .globalConfigDeleted: "global-config-deleted"
        case .globalConfigItemsUpdated: "global-config-items-updated"
        case .globalConfigSchemaDeleted: "global-config-schema-deleted"
        case .globalConfigSchemaUpdated: "global-config-schema-updated"
        case .globalConfigTokenCreated: "global-config-token-created"
        case .globalConfigTokenDeleted: "global-config-token-deleted"
        case .globalConfigTransferIn: "global-config-transfer-in"
        case .globalConfigTransferOut: "global-config-transfer-out"
        case .globalConfigUpdated: "global-config-updated"
        case .instantRollbackCreated: "instant-rollback-created"
        case .integrationAccessTokenSettingsUpdated: "integration-access-token-settings-updated"
        case .integrationConfigurationCredentialRevoked: "integration-configuration-credential-revoked"
        case .integrationConfigurationCredentialRotated: "integration-configuration-credential-rotated"
        case .integrationConfigurationOwnerChanged: "integration-configuration-owner-changed"
        case .integrationConfigurationScopeChangeConfirmed: "integration-configuration-scope-change-confirmed"
        case .integrationConfigurationTransferInSuccess: "integration-configuration-transfer-in-success"
        case .integrationConfigurationTransferOutSuccess: "integration-configuration-transfer-out-success"
        case .integrationConfigurationsDisabled: "integration-configurations-disabled"
        case .integrationInstallationBillingPlanUpdated: "integration-installation-billing-plan-updated"
        case .integrationInstallationCompleted: "integration-installation-completed"
        case .integrationInstallationPermissionUpdated: "integration-installation-permission-updated"
        case .integrationInstallationRemoved: "integration-installation-removed"
        case .integrationPreviousSecretRevoked: "integration-previous-secret-revoked"
        case .integrationResourceRedisCommandExecuted: "integration-resource-redis-command-executed"
        case .integrationResourceSqlQueryExecuted: "integration-resource-sql-query-executed"
        case .integrationResourceTokenMinted: "integration-resource-token-minted"
        case .integrationResourceTokenRotationPolicyUpdated: "integration-resource-token-rotation-policy-updated"
        case .integrationResourceTokenSigningKeyActivated: "integration-resource-token-signing-key-activated"
        case .integrationResourceTokenSigningKeyRotated: "integration-resource-token-signing-key-rotated"
        case .integrationScopeChanged: "integration-scope-changed"
        case .integrationSecretRotated: "integration-secret-rotated"
        case .invoiceModified: "invoice-modified"
        case .invoiceRefunded: "invoice-refunded"
        case .invoiceReissued: "invoice-reissued"
        case .kmsIssuerCreated: "kms-issuer-created"
        case .kmsIssuerDeleted: "kms-issuer-deleted"
        case .kmsIssuerKeyActivated: "kms-issuer-key-activated"
        case .kmsIssuerKeyCreated: "kms-issuer-key-created"
        case .kmsIssuerKeyRevoked: "kms-issuer-key-revoked"
        case .kmsIssuerKeyRotated: "kms-issuer-key-rotated"
        case .kmsIssuerPolicyCreated: "kms-issuer-policy-created"
        case .kmsIssuerPolicyDeleted: "kms-issuer-policy-deleted"
        case .kmsIssuerPolicyUpdated: "kms-issuer-policy-updated"
        case .kmsIssuerUpdated: "kms-issuer-updated"
        case .logDrainCreated: "log-drain-created"
        case .logDrainDeleted: "log-drain-deleted"
        case .logDrainDisabled: "log-drain-disabled"
        case .logDrainEnabled: "log-drain-enabled"
        case .login: "login"
        case .loginConnectionLinked: "login-connection-linked"
        case .loginConnectionUnlinked: "login-connection-unlinked"
        case .managedProjectConfigUpdated: "managed-project-config-updated"
        case .managedProjectRequestTokenCreated: "managed-project-request-token-created"
        case .manualDeploymentPromotionCreated: "manual-deployment-promotion-created"
        case .marketplaceAutoCardCollectionUpdated: "marketplace-auto-card-collection-updated"
        case .marketplaceBillingCollectionUpdated: "marketplace-billing-collection-updated"
        case .marketplaceFlexCommitOptIn: "marketplace-flex-commit-opt-in"
        case .marketplaceIntegrationAllowlistUpdated: "marketplace-integration-allowlist-updated"
        case .messageboardChannelCreated: "messageboard-channel-created"
        case .messageboardChannelUpdated: "messageboard-channel-updated"
        case .messageboardCreated: "messageboard-created"
        case .messageboardDeleted: "messageboard-deleted"
        case .messageboardGrantCreated: "messageboard-grant-created"
        case .messageboardGrantRevoked: "messageboard-grant-revoked"
        case .messageboardGrantUpdated: "messageboard-grant-updated"
        case .messageboardPrivateChannelCreated: "messageboard-private-channel-created"
        case .messageboardPrivateChannelUpdated: "messageboard-private-channel-updated"
        case .messageboardPrivateCreated: "messageboard-private-created"
        case .messageboardPrivateDeleted: "messageboard-private-deleted"
        case .messageboardPrivateGrantCreated: "messageboard-private-grant-created"
        case .messageboardPrivateGrantRevoked: "messageboard-private-grant-revoked"
        case .messageboardPrivateGrantUpdated: "messageboard-private-grant-updated"
        case .messageboardPrivateProjectGranted: "messageboard-private-project-granted"
        case .messageboardPrivateProjectRevoked: "messageboard-private-project-revoked"
        case .messageboardPrivateRestored: "messageboard-private-restored"
        case .messageboardPrivateSyncCreated: "messageboard-private-sync-created"
        case .messageboardPrivateSyncRemoved: "messageboard-private-sync-removed"
        case .messageboardPrivateUpdated: "messageboard-private-updated"
        case .messageboardProjectChannelCreated: "messageboard-project-channel-created"
        case .messageboardProjectCreated: "messageboard-project-created"
        case .messageboardProjectGranted: "messageboard-project-granted"
        case .messageboardProjectPrivateChannelCreated: "messageboard-project-private-channel-created"
        case .messageboardProjectRevoked: "messageboard-project-revoked"
        case .messageboardRestored: "messageboard-restored"
        case .messageboardSchemaRegistered: "messageboard-schema-registered"
        case .messageboardSyncCreated: "messageboard-sync-created"
        case .messageboardSyncRemoved: "messageboard-sync-removed"
        case .messageboardUpdated: "messageboard-updated"
        case .messageboardVisibilityUpdated: "messageboard-visibility-updated"
        case .microfrontendGroupAdded: "microfrontend-group-added"
        case .microfrontendGroupDeleted: "microfrontend-group-deleted"
        case .microfrontendGroupUpdated: "microfrontend-group-updated"
        case .microfrontendProjectAddedToGroup: "microfrontend-project-added-to-group"
        case .microfrontendProjectRemovedFromGroup: "microfrontend-project-removed-from-group"
        case .microfrontendProjectUpdated: "microfrontend-project-updated"
        case .monitoringAlertUpdated: "monitoring-alert-updated"
        case .monitoringDisabled: "monitoring-disabled"
        case .monitoringEnabled: "monitoring-enabled"
        case .oauthAppConnectionCreated: "oauth-app-connection-created"
        case .oauthAppConnectionRemoved: "oauth-app-connection-removed"
        case .oauthAppConnectionUpdated: "oauth-app-connection-updated"
        case .oauthAppCreated: "oauth-app-created"
        case .oauthAppDeleted: "oauth-app-deleted"
        case .oauthAppSecretDeleted: "oauth-app-secret-deleted"
        case .oauthAppSecretGenerated: "oauth-app-secret-generated"
        case .oauthAppTokenCreated: "oauth-app-token-created"
        case .oauthAppUpdated: "oauth-app-updated"
        case .observabilityDisabled: "observability-disabled"
        case .observabilityEnabled: "observability-enabled"
        case .observabilityPlusProjectDisabled: "observability-plus-project-disabled"
        case .observabilityPlusProjectEnabled: "observability-plus-project-enabled"
        case .oidcPolicyCreated: "oidc-policy-created"
        case .oidcPolicyDeleted: "oidc-policy-deleted"
        case .oidcPolicyUpdated: "oidc-policy-updated"
        case .oidcPolicyUsedToObtainAppToken: "oidc-policy-used-to-obtain-app-token"
        case .orgFirewallConfigModified: "org-firewall-config-modified"
        case .orgFirewallConfigPromoted: "org-firewall-config-promoted"
        case .organizationAdminGrant: "organization-admin-grant"
        case .organizationAdminInviteRevoked: "organization-admin-invite-revoked"
        case .organizationAdminRemoved: "organization-admin-removed"
        case .organizationAvatarUpdate: "organization-avatar-update"
        case .organizationCreate: "organization-create"
        case .organizationDelete: "organization-delete"
        case .organizationDomainVerificationCreated: "organization-domain-verification-created"
        case .organizationDomainVerificationDeleted: "organization-domain-verification-deleted"
        case .organizationDomainVerificationVerified: "organization-domain-verification-verified"
        case .organizationDsyncActivate: "organization-dsync-activate"
        case .organizationDsyncDelete: "organization-dsync-delete"
        case .organizationDsyncGroupDelete: "organization-dsync-group-delete"
        case .organizationDsyncGroupUpsert: "organization-dsync-group-upsert"
        case .organizationDsyncSyncStart: "organization-dsync-sync-start"
        case .organizationEmuDomainsMerged: "organization-emu-domains-merged"
        case .organizationEmuTeamUpdated: "organization-emu-team-updated"
        case .organizationEmuUpdated: "organization-emu-updated"
        case .organizationMfaUpdated: "organization-mfa-updated"
        case .organizationNameUpdate: "organization-name-update"
        case .organizationSlugUpdate: "organization-slug-update"
        case .organizationSsoAdopted: "organization-sso-adopted"
        case .organizationSsoDeleted: "organization-sso-deleted"
        case .organizationSsoEnforced: "organization-sso-enforced"
        case .organizationSsoNewTeamsUpdate: "organization-sso-new-teams-update"
        case .organizationTeamAdd: "organization-team-add"
        case .organizationTeamCreate: "organization-team-create"
        case .organizationTeamDelete: "organization-team-delete"
        case .organizationTeamDsyncUpdate: "organization-team-dsync-update"
        case .organizationTeamSsoUpdate: "organization-team-sso-update"
        case .organizationUpdateAccountFlowDismissed: "organization-update-account-flow-dismissed"
        case .organizationUpdateAccountFlowTriggered: "organization-update-account-flow-triggered"
        case .ownerBlocked: "owner-blocked"
        case .ownerSoftBlocked: "owner-soft-blocked"
        case .ownerSoftUnblocked: "owner-soft-unblocked"
        case .ownerUnblocked: "owner-unblocked"
        case .pageIntegrityConfigUpdated: "page-integrity-config-updated"
        case .pageIntegrityHeaderApproved: "page-integrity-header-approved"
        case .pageIntegrityHeaderRejected: "page-integrity-header-rejected"
        case .pageIntegrityInventoryCleared: "page-integrity-inventory-cleared"
        case .pageIntegrityResourceApproved: "page-integrity-resource-approved"
        case .pageIntegrityResourceDeleted: "page-integrity-resource-deleted"
        case .pageIntegrityResourceRejected: "page-integrity-resource-rejected"
        case .pageIntegrityScriptApprovalRuleCreated: "page-integrity-script-approval-rule-created"
        case .pageIntegrityScriptApprovalRuleDeleted: "page-integrity-script-approval-rule-deleted"
        case .passkeyCreated: "passkey-created"
        case .passkeyDeleted: "passkey-deleted"
        case .passkeyUpdated: "passkey-updated"
        case .passportAccessGranted: "passport-access-granted"
        case .passwordProtectionDisabled: "password-protection-disabled"
        case .passwordProtectionEnabled: "password-protection-enabled"
        case .paymentMethodAdded: "payment-method-added"
        case .paymentMethodDefaultUpdated: "payment-method-default-updated"
        case .paymentMethodRemoved: "payment-method-removed"
        case .perimeterCreated: "perimeter-created"
        case .perimeterDeleted: "perimeter-deleted"
        case .perimeterRenamed: "perimeter-renamed"
        case .perimeterRolledBack: "perimeter-rolled-back"
        case .perimeterUpdated: "perimeter-updated"
        case .plan: "plan"
        case .planCancelationScheduled: "plan-cancelation-scheduled"
        case .planCancelationUnscheduled: "plan-cancelation-unscheduled"
        case .previewDeploymentSuffixDisabled: "preview-deployment-suffix-disabled"
        case .previewDeploymentSuffixEnabled: "preview-deployment-suffix-enabled"
        case .previewDeploymentSuffixUpdate: "preview-deployment-suffix-update"
        case .privatelinkEndpointCreated: "privatelink-endpoint-created"
        case .privatelinkEndpointDeleted: "privatelink-endpoint-deleted"
        case .privatelinkEndpointReconciled: "privatelink-endpoint-reconciled"
        case .privatelinkEndpointUpdated: "privatelink-endpoint-updated"
        case .productPaused: "product-paused"
        case .productResumed: "product-resumed"
        case .productionBranchUpdated: "production-branch-updated"
        case .projectAddAlias: "project-add-alias"
        case .projectAddRedirect: "project-add-redirect"
        case .projectAffectedProjectsDeploymentsUpdated: "project-affected-projects-deployments-updated"
        case .projectAliasConfiguredChange: "project-alias-configured-change"
        case .projectAnalyticsDisabled: "project-analytics-disabled"
        case .projectAnalyticsEnabled: "project-analytics-enabled"
        case .projectAutoAssignCustomProductionDomainsUpdated: "project-auto-assign-custom-production-domains-updated"
        case .projectAutomationBypass: "project-automation-bypass"
        case .projectAvatarDarkModeUpdate: "project-avatar-dark-mode-update"
        case .projectAvatarUpdate: "project-avatar-update"
        case .projectBuildCommandUpdated: "project-build-command-updated"
        case .projectBuildLogsAndSourceProtectionUpdated: "project-build-logs-and-source-protection-updated"
        case .projectBuildMachineArchitectureUpdated: "project-build-machine-architecture-updated"
        case .projectBuildMachineUpdated: "project-build-machine-updated"
        case .projectCardWidgetPreferenceUpdated: "project-card-widget-preference-updated"
        case .projectClientCertDelete: "project-client-cert-delete"
        case .projectClientCertUpload: "project-client-cert-upload"
        case .projectConnectConfigurations: "project-connect-configurations"
        case .projectConsolidatedGitCommitStatusUpdated: "project-consolidated-git-commit-status-updated"
        case .projectCreated: "project-created"
        case .projectCronJobsToggled: "project-cron-jobs-toggled"
        case .projectCustomEnvironmentCreated: "project-custom-environment-created"
        case .projectCustomEnvironmentDeleted: "project-custom-environment-deleted"
        case .projectCustomEnvironmentSchedulesDefaultUpdated: "project-custom-environment-schedules-default-updated"
        case .projectCustomEnvironmentUpdated: "project-custom-environment-updated"
        case .projectCustomerSuccessCodeVisibilityUpdated: "project-customer-success-code-visibility-updated"
        case .projectDelete: "project-delete"
        case .projectDeploymentPolicyUpdated: "project-deployment-policy-updated"
        case .projectDeploymentRetentionUpdated: "project-deployment-retention-updated"
        case .projectDirectoryListing: "project-directory-listing"
        case .projectDomainDeleted: "project-domain-deleted"
        case .projectDomainMoved: "project-domain-moved"
        case .projectDomainUnverified: "project-domain-unverified"
        case .projectDomainUpdated: "project-domain-updated"
        case .projectDomainVerified: "project-domain-verified"
        case .projectElasticConcurrencyUpdated: "project-elastic-concurrency-updated"
        case .projectExpirationLocked: "project-expiration-locked"
        case .projectExpirationReached: "project-expiration-reached"
        case .projectExpirationRemoved: "project-expiration-removed"
        case .projectExpirationScheduled: "project-expiration-scheduled"
        case .projectExpirationUnlocked: "project-expiration-unlocked"
        case .projectExternalRewriteCachingUpdated: "project-external-rewrite-caching-updated"
        case .projectFrameworkUpdated: "project-framework-updated"
        case .projectFunctionCpuMemory: "project-function-cpu-memory"
        case .projectFunctionFailover: "project-function-failover"
        case .projectFunctionMaxDuration: "project-function-max-duration"
        case .projectFunctionRegions: "project-function-regions"
        case .projectFunctionsBetaUpdated: "project-functions-beta-updated"
        case .projectFunctionsFluidDisabled: "project-functions-fluid-disabled"
        case .projectFunctionsFluidEnabled: "project-functions-fluid-enabled"
        case .projectGitCommitCommentsToggled: "project-git-commit-comments-toggled"
        case .projectGitCommitStatusToggled: "project-git-commit-status-toggled"
        case .projectGitCreateDeploymentsToggled: "project-git-create-deployments-toggled"
        case .projectGitCredentialAttestationCreated: "project-git-credential-attestation-created"
        case .projectGitCredentialAttestationDeleted: "project-git-credential-attestation-deleted"
        case .projectGitCredentialBoundCreated: "project-git-credential-bound-created"
        case .projectGitCredentialBoundDeleted: "project-git-credential-bound-deleted"
        case .projectGitCredentialBoundUpdated: "project-git-credential-bound-updated"
        case .projectGitCredentialGrantAttestationRevoked: "project-git-credential-grant-attestation-revoked"
        case .projectGitCredentialGrantAttested: "project-git-credential-grant-attested"
        case .projectGitCredentialGrantCreated: "project-git-credential-grant-created"
        case .projectGitCredentialGrantDeleted: "project-git-credential-grant-deleted"
        case .projectGitCredentialGrantUpdated: "project-git-credential-grant-updated"
        case .projectGitCredentialTokenMinted: "project-git-credential-token-minted"
        case .projectGitForkProtectionUpdated: "project-git-fork-protection-updated"
        case .projectGitLfsToggled: "project-git-lfs-toggled"
        case .projectGitPrCommentsToggled: "project-git-pr-comments-toggled"
        case .projectGitRepositoryConnected: "project-git-repository-connected"
        case .projectGitRepositoryDisconnected: "project-git-repository-disconnected"
        case .projectGitRepositoryDispatchEventsToggled: "project-git-repository-dispatch-events-toggled"
        case .projectGitRequireVerifiedCommitsToggled: "project-git-require-verified-commits-toggled"
        case .projectIgnoredBuildStepUpdated: "project-ignored-build-step-updated"
        case .projectInstallCommandUpdated: "project-install-command-updated"
        case .projectMemberAdded: "project-member-added"
        case .projectMemberInvited: "project-member-invited"
        case .projectMemberRemoved: "project-member-removed"
        case .projectMemberRemovedBatch: "project-member-removed-batch"
        case .projectMemberUpdated: "project-member-updated"
        case .projectMoveInSuccess: "project-move-in-success"
        case .projectMoveOutFailed: "project-move-out-failed"
        case .projectMoveOutStarted: "project-move-out-started"
        case .projectMoveOutSuccess: "project-move-out-success"
        case .projectName: "project-name"
        case .projectNodeVersionUpdated: "project-node-version-updated"
        case .projectOidcIssuerModeUpdated: "project-oidc-issuer-mode-updated"
        case .projectOidcTokenCreated: "project-oidc-token-created"
        case .projectOptionsAllowlist: "project-options-allowlist"
        case .projectOutputDirectoryUpdated: "project-output-directory-updated"
        case .projectPassportUpdated: "project-passport-updated"
        case .projectPasswordProtection: "project-password-protection"
        case .projectPaused: "project-paused"
        case .projectPerimetersUpdated: "project-perimeters-updated"
        case .projectPreviewDeploymentSuffix: "project-preview-deployment-suffix"
        case .projectPreviewEnvironmentBranchTrackingUpdated: "project-preview-environment-branch-tracking-updated"
        case .projectPrioritizeProductionBuildsUpdated: "project-prioritize-production-builds-updated"
        case .projectProgramEnrollmentChanged: "project-program-enrollment-changed"
        case .projectProtectedSourcemapsUpdated: "project-protected-sourcemaps-updated"
        case .projectRemoveVercelRequestHeadersUpdated: "project-remove-vercel-request-headers-updated"
        case .projectRollbackDescriptionUpdated: "project-rollback-description-updated"
        case .projectRollingReleaseAborted: "project-rolling-release-aborted"
        case .projectRollingReleaseApproved: "project-rolling-release-approved"
        case .projectRollingReleaseCompleted: "project-rolling-release-completed"
        case .projectRollingReleaseConfigured: "project-rolling-release-configured"
        case .projectRollingReleaseContinued: "project-rolling-release-continued"
        case .projectRollingReleaseDisabled: "project-rolling-release-disabled"
        case .projectRollingReleaseEnabled: "project-rolling-release-enabled"
        case .projectRollingReleasePaused: "project-rolling-release-paused"
        case .projectRollingReleaseStarted: "project-rolling-release-started"
        case .projectRollingReleaseTimer: "project-rolling-release-timer"
        case .projectRootDirectoryUpdated: "project-root-directory-updated"
        case .projectRoutesVersionPromoted: "project-routes-version-promoted"
        case .projectRoutesVersionRestored: "project-routes-version-restored"
        case .projectSandboxConfigUpdated: "project-sandbox-config-updated"
        case .projectSandboxUrlProtectionUpdated: "project-sandbox-url-protection-updated"
        case .projectSkewProtectionAllowedDomainsUpdated: "project-skew-protection-allowed-domains-updated"
        case .projectSkewProtectionMaxAgeUpdated: "project-skew-protection-max-age-updated"
        case .projectSkewProtectionThresholdUpdated: "project-skew-protection-threshold-updated"
        case .projectSourceFilesOutsideRootDirectoryUpdated: "project-source-files-outside-root-directory-updated"
        case .projectSpeedInsightsDisabled: "project-speed-insights-disabled"
        case .projectSpeedInsightsEnabled: "project-speed-insights-enabled"
        case .projectSpeedInsightsFreeDataStarted: "project-speed-insights-free-data-started"
        case .projectSsoProtection: "project-sso-protection"
        case .projectStaticIpsUpdated: "project-static-ips-updated"
        case .projectTransferRequestAccepted: "project-transfer-request-accepted"
        case .projectTransferRequestCanceled: "project-transfer-request-canceled"
        case .projectTransferRequestCreated: "project-transfer-request-created"
        case .projectTransferRequestRejected: "project-transfer-request-rejected"
        case .projectTransferRequestRejectedByDestination: "project-transfer-request-rejected-by-destination"
        case .projectTrustedIps: "project-trusted-ips"
        case .projectTrustedSources: "project-trusted-sources"
        case .projectUnpaused: "project-unpaused"
        case .projectWebAnalyticsDisabled: "project-web-analytics-disabled"
        case .projectWebAnalyticsEnabled: "project-web-analytics-enabled"
        case .protectedGitScopeAdded: "protected-git-scope-added"
        case .protectedGitScopeRemoved: "protected-git-scope-removed"
        case .repositoryCiEnvVariableCreate: "repository-ci-env-variable-create"
        case .repositoryCiEnvVariableDelete: "repository-ci-env-variable-delete"
        case .repositoryCiEnvVariableUpdate: "repository-ci-env-variable-update"
        case .runtimeCachePurgeAll: "runtime-cache-purge-all"
        case .samlConnectionCreated: "saml-connection-created"
        case .samlConnectionDeleted: "saml-connection-deleted"
        case .samlIdpMaterialDeleted: "saml-idp-material-deleted"
        case .samlIdpMaterialPendingSet: "saml-idp-material-pending-set"
        case .samlIdpMaterialSet: "saml-idp-material-set"
        case .samlIdpMaterialSystemDeleted: "saml-idp-material-system-deleted"
        case .samlIdpMaterialSystemSet: "saml-idp-material-system-set"
        case .samlLoginProviderChanged: "saml-login-provider-changed"
        case .sandboxAiGatewayCredentialsConfigured: "sandbox-ai-gateway-credentials-configured"
        case .sandboxAliasAssigned: "sandbox-alias-assigned"
        case .sandboxAliasDelete: "sandbox-alias-delete"
        case .sandboxDriveCreated: "sandbox-drive-created"
        case .sandboxDriveDeleted: "sandbox-drive-deleted"
        case .sandboxDriveSnapshotCreated: "sandbox-drive-snapshot-created"
        case .sandboxDriveSnapshotDeleted: "sandbox-drive-snapshot-deleted"
        case .sandboxExpiryNotificationLeadTimeUpdated: "sandbox-expiry-notification-lead-time-updated"
        case .sandboxNpmCredentialsConfigured: "sandbox-npm-credentials-configured"
        case .sandboxProcessesUpdated: "sandbox-processes-updated"
        case .sandboxSignedCommitIdentityConfigured: "sandbox-signed-commit-identity-configured"
        case .sandboxSnapshotRegionsUpdated: "sandbox-snapshot-regions-updated"
        case .scale: "scale"
        case .scaleAuto: "scale-auto"
        case .scheduleCreated: "schedule-created"
        case .scheduleDeleted: "schedule-deleted"
        case .scheduleDisabled: "schedule-disabled"
        case .scheduleEnabled: "schedule-enabled"
        case .scheduleInvoked: "schedule-invoked"
        case .schedulePayloadRead: "schedule-payload-read"
        case .scheduleUpdated: "schedule-updated"
        case .secondaryEmailAdded: "secondary-email-added"
        case .secondaryEmailRemoved: "secondary-email-removed"
        case .secondaryEmailVerified: "secondary-email-verified"
        case .secretAdd: "secret-add"
        case .secretDelete: "secret-delete"
        case .secretRename: "secret-rename"
        case .securityListCreated: "security-list-created"
        case .securityListDeleted: "security-list-deleted"
        case .securityListUpdated: "security-list-updated"
        case .securityPlusUpdated: "security-plus-updated"
        case .setBio: "set-bio"
        case .setName: "set-name"
        case .setProfiles: "set-profiles"
        case .setScale: "set-scale"
        case .sharedEnvVariableCreate: "shared-env-variable-create"
        case .sharedEnvVariableDelete: "shared-env-variable-delete"
        case .sharedEnvVariableRead: "shared-env-variable-read"
        case .sharedEnvVariableRepoLink: "shared-env-variable-repo-link"
        case .sharedEnvVariableRepoUnlink: "shared-env-variable-repo-unlink"
        case .sharedEnvVariableUpdate: "shared-env-variable-update"
        case .showIpAddresses: "show-ip-addresses"
        case .signup: "signup"
        case .signupViaBitbucket: "signup-via-bitbucket"
        case .signupViaGithub: "signup-via-github"
        case .signupViaGitlab: "signup-via-gitlab"
        case .speedInsightsSettingsUpdated: "speed-insights-settings-updated"
        case .spendCreated: "spend-created"
        case .spendDeleted: "spend-deleted"
        case .spendUpdated: "spend-updated"
        case .ssoLogin: "sso-login"
        case .startupTermsAccepted: "startup-terms-accepted"
        case .storageAcceptTos: "storage-accept-tos"
        case .storageAccessTokenSet: "storage-access-token-set"
        case .storageAccessedDataBrowser: "storage-accessed-data-browser"
        case .storageConnectProject: "storage-connect-project"
        case .storageCreate: "storage-create"
        case .storageDelete: "storage-delete"
        case .storageDisconnectProject: "storage-disconnect-project"
        case .storageDisconnectProjects: "storage-disconnect-projects"
        case .storageInactiveStoreDeleted: "storage-inactive-store-deleted"
        case .storageResetCredentials: "storage-reset-credentials"
        case .storageResourceReplCommand: "storage-resource-repl-command"
        case .storageSetLocked: "storage-set-locked"
        case .storageTransferInSuccess: "storage-transfer-in-success"
        case .storageTransferOutSuccess: "storage-transfer-out-success"
        case .storageTransferRequestCreated: "storage-transfer-request-created"
        case .storageUpdate: "storage-update"
        case .storageUpdateProjectConnection: "storage-update-project-connection"
        case .storageUpgradeProjectConnectionToOidc: "storage-upgrade-project-connection-to-oidc"
        case .storageViewSecret: "storage-view-secret"
        case .strictConnectors: "strict-connectors"
        case .strictDeploymentProtectionSettings: "strict-deployment-protection-settings"
        case .strictPasswordProtectionSettings: "strict-password-protection-settings"
        case .strictShareableLinks: "strict-shareable-links"
        case .subscriptionCreated: "subscription-created"
        case .subscriptionProductAdded: "subscription-product-added"
        case .subscriptionProductRemoved: "subscription-product-removed"
        case .subscriptionUpdated: "subscription-updated"
        case .supportSessionCreated: "support-session-created"
        case .team: "team"
        case .teamAgentBillingMigrationDecisionChanged: "team-agent-billing-migration-decision-changed"
        case .teamAvatarUpdate: "team-avatar-update"
        case .teamCollaborationSettingsUpdated: "team-collaboration-settings-updated"
        case .teamDataCacheUserDisabledUpdated: "team-data-cache-user-disabled-updated"
        case .teamDefaultBuildMachineUpdated: "team-default-build-machine-updated"
        case .teamDefaultPassportUpdated: "team-default-passport-updated"
        case .teamDelete: "team-delete"
        case .teamDeploymentPolicyUpdated: "team-deployment-policy-updated"
        case .teamDeploymentStorageHighRetentionOptIn: "team-deployment-storage-high-retention-opt-in"
        case .teamDeploymentStorageRetentionOptOut: "team-deployment-storage-retention-opt-out"
        case .teamDomainVerificationCreated: "team-domain-verification-created"
        case .teamDomainVerificationDeleted: "team-domain-verification-deleted"
        case .teamDomainVerificationVerified: "team-domain-verification-verified"
        case .teamEmailDomainUpdate: "team-email-domain-update"
        case .teamEmuUpdated: "team-emu-updated"
        case .teamEndedTrial: "team-ended-trial"
        case .teamFirewallConfigModified: "team-firewall-config-modified"
        case .teamFirewallConfigPromoted: "team-firewall-config-promoted"
        case .teamGitRepositoryDispatchEventsToggled: "team-git-repository-dispatch-events-toggled"
        case .teamGitRequireVerifiedCommitsToggled: "team-git-require-verified-commits-toggled"
        case .teamInviteBulkDelete: "team-invite-bulk-delete"
        case .teamInviteCodeReset: "team-invite-code-reset"
        case .teamInviteLinkCreated: "team-invite-link-created"
        case .teamInviteLinkDeleted: "team-invite-link-deleted"
        case .teamIpBlockingRulesCreated: "team-ip-blocking-rules-created"
        case .teamIpBlockingRulesRemoved: "team-ip-blocking-rules-removed"
        case .teamMemberAdd: "team-member-add"
        case .teamMemberConfirmRequest: "team-member-confirm-request"
        case .teamMemberDeclineRequest: "team-member-decline-request"
        case .teamMemberDelete: "team-member-delete"
        case .teamMemberEntitlementAdded: "team-member-entitlement-added"
        case .teamMemberEntitlementCanceled: "team-member-entitlement-canceled"
        case .teamMemberEntitlementReactivated: "team-member-entitlement-reactivated"
        case .teamMemberEntitlementRemoved: "team-member-entitlement-removed"
        case .teamMemberJoin: "team-member-join"
        case .teamMemberLeave: "team-member-leave"
        case .teamMemberRequestAccess: "team-member-request-access"
        case .teamMemberRoleUpdate: "team-member-role-update"
        case .teamMemberSsoAuthorizationAttempt: "team-member-sso-authorization-attempt"
        case .teamMfaEnforcementUpdated: "team-mfa-enforcement-updated"
        case .teamNameUpdate: "team-name-update"
        case .teamPaidInvoice: "team-paid-invoice"
        case .teamProgramEnrollmentChanged: "team-program-enrollment-changed"
        case .teamRemoteCachingPurge: "team-remote-caching-purge"
        case .teamRemoteCachingUpdate: "team-remote-caching-update"
        case .teamRuntimeCacheUpdated: "team-runtime-cache-updated"
        case .teamSamlEnforced: "team-saml-enforced"
        case .teamSamlRoles: "team-saml-roles"
        case .teamSlugUpdate: "team-slug-update"
        case .teamTokensInvalidated: "team-tokens-invalidated"
        case .tracingConfigured: "tracing-configured"
        case .tracingDisabled: "tracing-disabled"
        case .tracingPaused: "tracing-paused"
        case .tracingResumed: "tracing-resumed"
        case .unlinkLoginConnection: "unlink-login-connection"
        case .updateAccountFlowDismissed: "update-account-flow-dismissed"
        case .updateAccountFlowTriggered: "update-account-flow-triggered"
        case .userAutoBlockConfigured: "user-auto-block-configured"
        case .userBlocked: "user-blocked"
        case .userDelete: "user-delete"
        case .userDeleteRequested: "user-delete-requested"
        case .userEmuAccountArchived: "user-emu-account-archived"
        case .userEmuAccountDeleted: "user-emu-account-deleted"
        case .userEmuAccountRecovered: "user-emu-account-recovered"
        case .userEmuAccountUpdateOptedIn: "user-emu-account-update-opted-in"
        case .userEmuAccountUpdateOptedOut: "user-emu-account-update-opted-out"
        case .userEmuRecoveryEmailSent: "user-emu-recovery-email-sent"
        case .userEmuRecoveryInitiated: "user-emu-recovery-initiated"
        case .userEmuToggled: "user-emu-toggled"
        case .userLandingPageUpdated: "user-landing-page-updated"
        case .userMfaChallengeFailed: "user-mfa-challenge-failed"
        case .userMfaChallengeInitiated: "user-mfa-challenge-initiated"
        case .userMfaChallengeVerified: "user-mfa-challenge-verified"
        case .userMfaChangeFailed: "user-mfa-change-failed"
        case .userMfaConfigurationUpdated: "user-mfa-configuration-updated"
        case .userMfaRecoveryCodeUsed: "user-mfa-recovery-code-used"
        case .userMfaRecoveryCodesRegenerated: "user-mfa-recovery-codes-regenerated"
        case .userMfaRemoved: "user-mfa-removed"
        case .userMfaSetupSkipped: "user-mfa-setup-skipped"
        case .userMfaTotpVerificationStarted: "user-mfa-totp-verification-started"
        case .userMfaTotpVerified: "user-mfa-totp-verified"
        case .userPhoneRemoved: "user-phone-removed"
        case .userPhoneUpdated: "user-phone-updated"
        case .userPrimaryEmailUpdated: "user-primary-email-updated"
        case .userProviderEmailClaimEvaluated: "user-provider-email-claim-evaluated"
        case .userSudoModeRemoved: "user-sudo-mode-removed"
        case .userTokenCreated: "user-token-created"
        case .userTokenDeleted: "user-token-deleted"
        case .userTokensDeleted: "user-tokens-deleted"
        case .userUnblocked: "user-unblocked"
        case .username: "username"
        case .v0ChatAiUsage: "v0-chat-ai-usage"
        case .v0ChatCreated: "v0-chat-created"
        case .v0ChatMessageSent: "v0-chat-message-sent"
        case .v0MigrationPaymentConfirmed: "v0-migration-payment-confirmed"
        case .v0MigrationSubscriptionCompleted: "v0-migration-subscription-completed"
        case .v0SharedPoolCreditLimitDefaultUpdated: "v0-shared-pool-credit-limit-default-updated"
        case .v0SharedPoolCreditLimitUpdated: "v0-shared-pool-credit-limit-updated"
        case .vcrImageDeleted: "vcr-image-deleted"
        case .vcrImagePulled: "vcr-image-pulled"
        case .vcrImagePushed: "vcr-image-pushed"
        case .vcrRepositoryCreated: "vcr-repository-created"
        case .vcrRepositoryDeleted: "vcr-repository-deleted"
        case .vcrRepositoryPermissionAdded: "vcr-repository-permission-added"
        case .vcrRepositoryPermissionRemoved: "vcr-repository-permission-removed"
        case .vcrRepositoryPermissionsCleared: "vcr-repository-permissions-cleared"
        case .vcrRepositoryVisibilityChanged: "vcr-repository-visibility-changed"
        case .vercelAgentElevatedPermissionsApproved: "vercel-agent-elevated-permissions-approved"
        case .vercelAgentElevatedPermissionsClosed: "vercel-agent-elevated-permissions-closed"
        case .vercelAgentElevatedPermissionsDenied: "vercel-agent-elevated-permissions-denied"
        case .vercelAgentElevatedPermissionsRequested: "vercel-agent-elevated-permissions-requested"
        case .vercelAgentSecurityFindingClosed: "vercel-agent-security-finding-closed"
        case .vercelAgentSecurityFindingCreated: "vercel-agent-security-finding-created"
        case .vercelAgentSecurityFindingDismissed: "vercel-agent-security-finding-dismissed"
        case .vercelAgentSecurityFindingFixApplied: "vercel-agent-security-finding-fix-applied"
        case .vercelAgentSecurityFindingReopened: "vercel-agent-security-finding-reopened"
        case .vercelAgentSecurityFindingResolved: "vercel-agent-security-finding-resolved"
        case .vercelAgentSecurityReviewPolicyDeleted: "vercel-agent-security-review-policy-deleted"
        case .vercelAgentSecurityReviewPolicyUpdated: "vercel-agent-security-review-policy-updated"
        case .vercelAgentSessionCreated: "vercel-agent-session-created"
        case .vercelAgentTeamTrialCreditsApplied: "vercel-agent-team-trial-credits-applied"
        case .vercelAppInstallationRequestDismissed: "vercel-app-installation-request-dismissed"
        case .vercelAppInstallationRequested: "vercel-app-installation-requested"
        case .vercelAppInstallationUpdated: "vercel-app-installation-updated"
        case .vercelAppInstalled: "vercel-app-installed"
        case .vercelAppTokensRevoked: "vercel-app-tokens-revoked"
        case .vercelAppUninstalled: "vercel-app-uninstalled"
        case .vercelCiRepositoryGithubRunnersUpdated: "vercel-ci-repository-github-runners-updated"
        case .vercelCiRepositorySettingsUpdated: "vercel-ci-repository-settings-updated"
        case .vercelCiRunApproved: "vercel-ci-run-approved"
        case .vercelCiRunCanceled: "vercel-ci-run-canceled"
        case .vercelCiTaskAnalysisCreated: "vercel-ci-task-analysis-created"
        case .vercelPostgresConnectionLimitChanged: "vercel-postgres-connection-limit-changed"
        case .vercelPostgresDatabaseCreated: "vercel-postgres-database-created"
        case .vercelPostgresDatabaseDeleted: "vercel-postgres-database-deleted"
        case .vercelPostgresDatabaseTokenCreated: "vercel-postgres-database-token-created"
        case .vercelPostgresPoolTierChanged: "vercel-postgres-pool-tier-changed"
        case .vercelPostgresSqlQueryExecuted: "vercel-postgres-sql-query-executed"
        case .vercelToolbar: "vercel-toolbar"
        case .vpcPeeringConnectionAccepted: "vpc-peering-connection-accepted"
        case .vpcPeeringConnectionDeleted: "vpc-peering-connection-deleted"
        case .vpcPeeringConnectionRejected: "vpc-peering-connection-rejected"
        case .vpcPeeringConnectionUpdated: "vpc-peering-connection-updated"
        case .vulnerabilityBannerDismissed: "vulnerability-banner-dismissed"
        case .webAnalyticsSummarySubscriptionUpdated: "web-analytics-summary-subscription-updated"
        case .webAnalyticsTierUpdated: "web-analytics-tier-updated"
        case .webhookCreated: "webhook-created"
        case .webhookDeleted: "webhook-deleted"
        case .webhookUpdated: "webhook-updated"
        case .workflowDeploymentKeyAccessed: "workflow-deployment-key-accessed"
        case .workflowRunReenqueued: "workflow-run-reenqueued"
        case .xaaUpdated: "xaa-updated"
        case .other(let value): value
        }
    }
}

extension Vercel.ListEventType.ReplacedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access-group-created": .accessGroupCreated
            case "access-group-deleted": .accessGroupDeleted
            case "access-group-project-updated": .accessGroupProjectUpdated
            case "access-group-updated": .accessGroupUpdated
            case "access-group-user-added": .accessGroupUserAdded
            case "access-group-user-removed": .accessGroupUserRemoved
            case "admin-agentic-provisioning-account-unlinked": .adminAgenticProvisioningAccountUnlinked
            case "admin-observability-disabled": .adminObservabilityDisabled
            case "admin-plan-updated": .adminPlanUpdated
            case "admin-preview-deployment-suffix-clear": .adminPreviewDeploymentSuffixClear
            case "admin-project-transfer-request-canceled": .adminProjectTransferRequestCanceled
            case "admin-saml-idp-material-deleted": .adminSamlIdpMaterialDeleted
            case "admin-saml-idp-material-set": .adminSamlIdpMaterialSet
            case "admin-saml-login-provider-changed": .adminSamlLoginProviderChanged
            case "admin-saml-sp-signing-key-created": .adminSamlSpSigningKeyCreated
            case "admin-saml-sp-signing-key-updated": .adminSamlSpSigningKeyUpdated
            case "admin-secondary-email-added": .adminSecondaryEmailAdded
            case "admin-secondary-email-removed": .adminSecondaryEmailRemoved
            case "admin-team-name-update": .adminTeamNameUpdate
            case "admin-team-slug-update": .adminTeamSlugUpdate
            case "admin-user-delete": .adminUserDelete
            case "admin-user-primary-email-updated": .adminUserPrimaryEmailUpdated
            case "admin-username-updated": .adminUsernameUpdated
            case "agentic-provisioning-account-blocked": .agenticProvisioningAccountBlocked
            case "agentic-provisioning-account-linked": .agenticProvisioningAccountLinked
            case "agentic-provisioning-account-relinked": .agenticProvisioningAccountRelinked
            case "agentic-provisioning-account-unlinked": .agenticProvisioningAccountUnlinked
            case "agentic-provisioning-credentials-rotated": .agenticProvisioningCredentialsRotated
            case "agentic-provisioning-plan-changed": .agenticProvisioningPlanChanged
            case "agentic-provisioning-team-created": .agenticProvisioningTeamCreated
            case "ai-agent-usage-billing": .aiAgentUsageBilling
            case "ai-agent-usage-billing-consent": .aiAgentUsageBillingConsent
            case "ai-alert-investigation": .aiAlertInvestigation
            case "ai-code-review": .aiCodeReview
            case "ai-code-review-scope": .aiCodeReviewScope
            case "ai-gateway-access-policy-created": .aiGatewayAccessPolicyCreated
            case "ai-gateway-access-policy-deleted": .aiGatewayAccessPolicyDeleted
            case "ai-gateway-access-policy-member-added": .aiGatewayAccessPolicyMemberAdded
            case "ai-gateway-access-policy-member-removed": .aiGatewayAccessPolicyMemberRemoved
            case "ai-gateway-access-policy-updated": .aiGatewayAccessPolicyUpdated
            case "ai-gateway-ai-tracing-retention-updated": .aiGatewayAiTracingRetentionUpdated
            case "ai-gateway-api-key-created": .aiGatewayApiKeyCreated
            case "ai-gateway-api-key-deleted": .aiGatewayApiKeyDeleted
            case "ai-gateway-api-key-quota-updated": .aiGatewayApiKeyQuotaUpdated
            case "ai-gateway-auto-reload-updated": .aiGatewayAutoReloadUpdated
            case "ai-gateway-auto-router-created": .aiGatewayAutoRouterCreated
            case "ai-gateway-auto-router-deleted": .aiGatewayAutoRouterDeleted
            case "ai-gateway-auto-router-updated": .aiGatewayAutoRouterUpdated
            case "ai-gateway-budget-default-updated": .aiGatewayBudgetDefaultUpdated
            case "ai-gateway-byok-credential-created": .aiGatewayByokCredentialCreated
            case "ai-gateway-byok-credential-deleted": .aiGatewayByokCredentialDeleted
            case "ai-gateway-byok-credential-updated": .aiGatewayByokCredentialUpdated
            case "ai-gateway-byok-model-mappings-updated": .aiGatewayByokModelMappingsUpdated
            case "ai-gateway-credits-purchased": .aiGatewayCreditsPurchased
            case "ai-gateway-guardrails-updated": .aiGatewayGuardrailsUpdated
            case "ai-gateway-headquarters-updated": .aiGatewayHeadquartersUpdated
            case "ai-gateway-hipaa-compliance-toggled": .aiGatewayHipaaComplianceToggled
            case "ai-gateway-inference-hooks-consent-given": .aiGatewayInferenceHooksConsentGiven
            case "ai-gateway-inference-hooks-endpoint-updated": .aiGatewayInferenceHooksEndpointUpdated
            case "ai-gateway-inference-hooks-headers-cleared": .aiGatewayInferenceHooksHeadersCleared
            case "ai-gateway-inference-hooks-headers-updated": .aiGatewayInferenceHooksHeadersUpdated
            case "ai-gateway-inference-hooks-option-changed": .aiGatewayInferenceHooksOptionChanged
            case "ai-gateway-inference-hooks-previous-signing-secret-retired": .aiGatewayInferenceHooksPreviousSigningSecretRetired
            case "ai-gateway-inference-hooks-removed": .aiGatewayInferenceHooksRemoved
            case "ai-gateway-inference-hooks-settings-updated": .aiGatewayInferenceHooksSettingsUpdated
            case "ai-gateway-inference-hooks-signing-secret-created": .aiGatewayInferenceHooksSigningSecretCreated
            case "ai-gateway-inference-hooks-signing-secret-rotated": .aiGatewayInferenceHooksSigningSecretRotated
            case "ai-gateway-inference-hooks-toggled": .aiGatewayInferenceHooksToggled
            case "ai-gateway-inference-regions-updated": .aiGatewayInferenceRegionsUpdated
            case "ai-gateway-member-budget-changes": .aiGatewayMemberBudgetChanges
            case "ai-gateway-model-allowlist-models-updated": .aiGatewayModelAllowlistModelsUpdated
            case "ai-gateway-model-allowlist-toggled": .aiGatewayModelAllowlistToggled
            case "ai-gateway-model-catalog-alert-settings-updated": .aiGatewayModelCatalogAlertSettingsUpdated
            case "ai-gateway-policy-override-updated": .aiGatewayPolicyOverrideUpdated
            case "ai-gateway-private-model-created": .aiGatewayPrivateModelCreated
            case "ai-gateway-private-model-deleted": .aiGatewayPrivateModelDeleted
            case "ai-gateway-private-model-updated": .aiGatewayPrivateModelUpdated
            case "ai-gateway-private-provider-created": .aiGatewayPrivateProviderCreated
            case "ai-gateway-private-provider-deleted": .aiGatewayPrivateProviderDeleted
            case "ai-gateway-private-provider-updated": .aiGatewayPrivateProviderUpdated
            case "ai-gateway-prompt-training-opt-out-toggled": .aiGatewayPromptTrainingOptOutToggled
            case "ai-gateway-provider-allowlist-providers-updated": .aiGatewayProviderAllowlistProvidersUpdated
            case "ai-gateway-provider-allowlist-toggled": .aiGatewayProviderAllowlistToggled
            case "ai-gateway-router-archived": .aiGatewayRouterArchived
            case "ai-gateway-router-created": .aiGatewayRouterCreated
            case "ai-gateway-router-deleted": .aiGatewayRouterDeleted
            case "ai-gateway-router-restored": .aiGatewayRouterRestored
            case "ai-gateway-router-updated": .aiGatewayRouterUpdated
            case "ai-gateway-rule-created": .aiGatewayRuleCreated
            case "ai-gateway-rule-deleted": .aiGatewayRuleDeleted
            case "ai-gateway-rule-updated": .aiGatewayRuleUpdated
            case "ai-gateway-scope-budget-updated": .aiGatewayScopeBudgetUpdated
            case "ai-gateway-system-credential-fallback-opt-out-toggled": .aiGatewaySystemCredentialFallbackOptOutToggled
            case "ai-gateway-transcripts-default-disabled": .aiGatewayTranscriptsDefaultDisabled
            case "ai-gateway-transcripts-default-enabled": .aiGatewayTranscriptsDefaultEnabled
            case "ai-gateway-transcripts-disabled": .aiGatewayTranscriptsDisabled
            case "ai-gateway-transcripts-enabled": .aiGatewayTranscriptsEnabled
            case "ai-gateway-transcripts-retention-updated": .aiGatewayTranscriptsRetentionUpdated
            case "ai-gateway-virtual-model-config-archived": .aiGatewayVirtualModelConfigArchived
            case "ai-gateway-virtual-model-config-created": .aiGatewayVirtualModelConfigCreated
            case "ai-gateway-virtual-model-config-deleted": .aiGatewayVirtualModelConfigDeleted
            case "ai-gateway-virtual-model-config-restored": .aiGatewayVirtualModelConfigRestored
            case "ai-gateway-virtual-model-config-updated": .aiGatewayVirtualModelConfigUpdated
            case "ai-gateway-zero-data-retention-toggled": .aiGatewayZeroDataRetentionToggled
            case "ai-omniagent": .aiOmniagent
            case "ai-security-review": .aiSecurityReview
            case "ai-verification": .aiVerification
            case "alert-group-acknowledged": .alertGroupAcknowledged
            case "alert-group-detected": .alertGroupDetected
            case "alert-group-investigation-completed": .alertGroupInvestigationCompleted
            case "alert-group-investigation-requested": .alertGroupInvestigationRequested
            case "alert-group-mute-updated": .alertGroupMuteUpdated
            case "alert-group-muted": .alertGroupMuted
            case "alert-group-published": .alertGroupPublished
            case "alert-group-unacknowledged": .alertGroupUnacknowledged
            case "alert-group-unmuted": .alertGroupUnmuted
            case "alert-investigation-project-allowlist-updated": .alertInvestigationProjectAllowlistUpdated
            case "alert-investigation-severity-scope-updated": .alertInvestigationSeverityScopeUpdated
            case "alert-resolved": .alertResolved
            case "alert-rule-created": .alertRuleCreated
            case "alert-rule-deleted": .alertRuleDeleted
            case "alert-rule-updated": .alertRuleUpdated
            case "alias": .alias
            case "alias-chown": .aliasChown
            case "alias-delete": .aliasDelete
            case "alias-invite-created": .aliasInviteCreated
            case "alias-invite-joined": .aliasInviteJoined
            case "alias-invite-revoked": .aliasInviteRevoked
            case "alias-protection-bypass-created": .aliasProtectionBypassCreated
            case "alias-protection-bypass-exception": .aliasProtectionBypassException
            case "alias-protection-bypass-regenerated": .aliasProtectionBypassRegenerated
            case "alias-protection-bypass-revoked": .aliasProtectionBypassRevoked
            case "alias-system": .aliasSystem
            case "alias-user-scoped-access-denied": .aliasUserScopedAccessDenied
            case "alias-user-scoped-access-granted": .aliasUserScopedAccessGranted
            case "alias-user-scoped-access-requested": .aliasUserScopedAccessRequested
            case "alias-user-scoped-access-revoked": .aliasUserScopedAccessRevoked
            case "aliases-assigned": .aliasesAssigned
            case "api-key-updated": .apiKeyUpdated
            case "attack-mode-disabled": .attackModeDisabled
            case "attack-mode-enabled": .attackModeEnabled
            case "audit-log-export-downloaded": .auditLogExportDownloaded
            case "audit-log-export-requested": .auditLogExportRequested
            case "authorization-session-created": .authorizationSessionCreated
            case "authorization-session-revoked": .authorizationSessionRevoked
            case "authorize-git-deployment": .authorizeGitDeployment
            case "auto-expose-system-envs": .autoExposeSystemEnvs
            case "automation-approval-changed": .automationApprovalChanged
            case "avatar": .avatar
            case "billing-settings-updated": .billingSettingsUpdated
            case "bulk-redirects-settings-updated": .bulkRedirectsSettingsUpdated
            case "bulk-redirects-version-promoted": .bulkRedirectsVersionPromoted
            case "bulk-redirects-version-restored": .bulkRedirectsVersionRestored
            case "cert": .cert
            case "cert-autorenew": .certAutorenew
            case "cert-chown": .certChown
            case "cert-clone": .certClone
            case "cert-delete": .certDelete
            case "cert-renew": .certRenew
            case "cert-replace": .certReplace
            case "cert-system-create": .certSystemCreate
            case "code-owners-assume-owners": .codeOwnersAssumeOwners
            case "code-owners-config-updated": .codeOwnersConfigUpdated
            case "compliance-document-downloaded": .complianceDocumentDownloaded
            case "compliance-document-previewed": .complianceDocumentPreviewed
            case "compliance-documents-bulk-downloaded": .complianceDocumentsBulkDownloaded
            case "concurrent-builds-update": .concurrentBuildsUpdate
            case "connect-approve-connector-request": .connectApproveConnectorRequest
            case "connect-attach-project": .connectAttachProject
            case "connect-bitbucket": .connectBitbucket
            case "connect-bitbucket-app": .connectBitbucketApp
            case "connect-branding-updated": .connectBrandingUpdated
            case "connect-cancel-mcp-event-subscription": .connectCancelMcpEventSubscription
            case "connect-configuration-created": .connectConfigurationCreated
            case "connect-configuration-deleted": .connectConfigurationDeleted
            case "connect-configuration-link-updated": .connectConfigurationLinkUpdated
            case "connect-configuration-linked": .connectConfigurationLinked
            case "connect-configuration-unlinked": .connectConfigurationUnlinked
            case "connect-configuration-updated": .connectConfigurationUpdated
            case "connect-create-connector": .connectCreateConnector
            case "connect-create-mcp-event-subscription": .connectCreateMcpEventSubscription
            case "connect-delete-connector": .connectDeleteConnector
            case "connect-delete-connector-request": .connectDeleteConnectorRequest
            case "connect-delete-installation": .connectDeleteInstallation
            case "connect-detach-project": .connectDetachProject
            case "connect-github": .connectGithub
            case "connect-github-custom-host": .connectGithubCustomHost
            case "connect-github-limited": .connectGithubLimited
            case "connect-gitlab": .connectGitlab
            case "connect-gitlab-app": .connectGitlabApp
            case "connect-import-tokens": .connectImportTokens
            case "connect-provision-connector-request": .connectProvisionConnectorRequest
            case "connect-reject-connector-request": .connectRejectConnectorRequest
            case "connect-revoke-all-tokens": .connectRevokeAllTokens
            case "connect-submit-connector-request": .connectSubmitConnectorRequest
            case "connect-update-connector": .connectUpdateConnector
            case "connect-update-connector-request": .connectUpdateConnectorRequest
            case "connect-update-trigger-destinations": .connectUpdateTriggerDestinations
            case "connect-upsert-installation": .connectUpsertInstallation
            case "connect-withdraw-connector-request": .connectWithdrawConnectorRequest
            case "custom-alert-created": .customAlertCreated
            case "custom-alert-deleted": .customAlertDeleted
            case "custom-alert-updated": .customAlertUpdated
            case "custom-environments-settings-updated": .customEnvironmentsSettingsUpdated
            case "custom-metric-metadata-deleted": .customMetricMetadataDeleted
            case "custom-metric-metadata-updated": .customMetricMetadataUpdated
            case "custom-suffix-clear": .customSuffixClear
            case "custom-suffix-disable": .customSuffixDisable
            case "custom-suffix-enable": .customSuffixEnable
            case "custom-suffix-pending": .customSuffixPending
            case "custom-suffix-ready": .customSuffixReady
            case "default-password-protection": .defaultPasswordProtection
            case "default-sso-protection": .defaultSsoProtection
            case "deploy-hook-created": .deployHookCreated
            case "deploy-hook-deduped": .deployHookDeduped
            case "deploy-hook-deleted": .deployHookDeleted
            case "deploy-hook-processed": .deployHookProcessed
            case "deployment": .deployment
            case "deployment-check-created": .deploymentCheckCreated
            case "deployment-check-deleted": .deploymentCheckDeleted
            case "deployment-check-updated": .deploymentCheckUpdated
            case "deployment-chown": .deploymentChown
            case "deployment-creation-blocked": .deploymentCreationBlocked
            case "deployment-delete": .deploymentDelete
            case "deployment-policy-blocked": .deploymentPolicyBlocked
            case "deployment-protection-access-requests": .deploymentProtectionAccessRequests
            case "deployment-undeleted": .deploymentUndeleted
            case "disabled-integration-installation-removed": .disabledIntegrationInstallationRemoved
            case "disconnect-bitbucket-app": .disconnectBitbucketApp
            case "disconnect-entire": .disconnectEntire
            case "disconnect-entire-installation": .disconnectEntireInstallation
            case "disconnect-github": .disconnectGithub
            case "disconnect-github-custom-host": .disconnectGithubCustomHost
            case "disconnect-github-limited": .disconnectGithubLimited
            case "disconnect-gitlab-app": .disconnectGitlabApp
            case "dns-add": .dnsAdd
            case "dns-delete": .dnsDelete
            case "dns-record-internal": .dnsRecordInternal
            case "dns-update": .dnsUpdate
            case "dns-zonefile-import": .dnsZonefileImport
            case "domain": .domain
            case "domain-buy": .domainBuy
            case "domain-cdn": .domainCdn
            case "domain-chown": .domainChown
            case "domain-custom-ns-change": .domainCustomNsChange
            case "domain-delegated": .domainDelegated
            case "domain-delete": .domainDelete
            case "domain-ech-change": .domainEchChange
            case "domain-move-in": .domainMoveIn
            case "domain-move-out": .domainMoveOut
            case "domain-move-out-request-sent": .domainMoveOutRequestSent
            case "domain-renew-change": .domainRenewChange
            case "domain-service-type-updated": .domainServiceTypeUpdated
            case "domain-transfer-in": .domainTransferIn
            case "domain-transfer-in-canceled": .domainTransferInCanceled
            case "domain-transfer-in-completed": .domainTransferInCompleted
            case "domain-zone-change": .domainZoneChange
            case "domain-zone-change-internal": .domainZoneChangeInternal
            case "drain-created": .drainCreated
            case "drain-deleted": .drainDeleted
            case "drain-disabled": .drainDisabled
            case "drain-enabled": .drainEnabled
            case "drain-updated": .drainUpdated
            case "drive-created": .driveCreated
            case "drive-deleted": .driveDeleted
            case "drive-snapshot-created": .driveSnapshotCreated
            case "drive-snapshot-deleted": .driveSnapshotDeleted
            case "edge-cache-dangerously-delete-by-src-images": .edgeCacheDangerouslyDeleteBySrcImages
            case "edge-cache-dangerously-delete-by-tags": .edgeCacheDangerouslyDeleteByTags
            case "edge-cache-dangerously-delete-immutable-static": .edgeCacheDangerouslyDeleteImmutableStatic
            case "edge-cache-invalidate-by-src-images": .edgeCacheInvalidateBySrcImages
            case "edge-cache-invalidate-by-tags": .edgeCacheInvalidateByTags
            case "edge-cache-purge-all": .edgeCachePurgeAll
            case "edge-cache-rollback-purge": .edgeCacheRollbackPurge
            case "edge-config-backup-restored": .edgeConfigBackupRestored
            case "edge-config-created": .edgeConfigCreated
            case "edge-config-deleted": .edgeConfigDeleted
            case "edge-config-items-updated": .edgeConfigItemsUpdated
            case "edge-config-schema-deleted": .edgeConfigSchemaDeleted
            case "edge-config-schema-updated": .edgeConfigSchemaUpdated
            case "edge-config-token-created": .edgeConfigTokenCreated
            case "edge-config-token-deleted": .edgeConfigTokenDeleted
            case "edge-config-transfer-in": .edgeConfigTransferIn
            case "edge-config-transfer-out": .edgeConfigTransferOut
            case "edge-config-updated": .edgeConfigUpdated
            case "email": .email
            case "email-notification-rule-removed": .emailNotificationRuleRemoved
            case "email-notification-rule-updated": .emailNotificationRuleUpdated
            case "emu-member-removed-unverified-domain": .emuMemberRemovedUnverifiedDomain
            case "enforce-disjunctive-production-secrets": .enforceDisjunctiveProductionSecrets
            case "enforce-sensitive-environment-variables": .enforceSensitiveEnvironmentVariables
            case "env-variable-add": .envVariableAdd
            case "env-variable-delete": .envVariableDelete
            case "env-variable-edit": .envVariableEdit
            case "env-variable-masked": .envVariableMasked
            case "env-variable-read": .envVariableRead
            case "env-variable-read:cli:dev": .envVariableReadCliDev
            case "env-variable-read:cli:env:add": .envVariableReadCliEnvAdd
            case "env-variable-read:cli:env:ls": .envVariableReadCliEnvLs
            case "env-variable-read:cli:env:pull": .envVariableReadCliEnvPull
            case "env-variable-read:cli:env:rm": .envVariableReadCliEnvRm
            case "env-variable-read:cli:pull": .envVariableReadCliPull
            case "env-variable-read:unknown-source": .envVariableReadUnknownSource
            case "env-variable-read:v0:env:pull": .envVariableReadV0EnvPull
            case "env-variable-rotated": .envVariableRotated
            case "experiment-created": .experimentCreated
            case "experiment-deleted": .experimentDeleted
            case "experiment-transitioned": .experimentTransitioned
            case "experiment-updated": .experimentUpdated
            case "firewall-bypass-created": .firewallBypassCreated
            case "firewall-bypass-deleted": .firewallBypassDeleted
            case "firewall-conditional-bypass-created": .firewallConditionalBypassCreated
            case "firewall-conditional-bypass-deleted": .firewallConditionalBypassDeleted
            case "firewall-conditional-bypass-updated": .firewallConditionalBypassUpdated
            case "firewall-config-modified": .firewallConfigModified
            case "firewall-config-promoted": .firewallConfigPromoted
            case "firewall-config-removed": .firewallConfigRemoved
            case "firewall-managed-rulegroup-updated": .firewallManagedRulegroupUpdated
            case "firewall-managed-ruleset-updated": .firewallManagedRulesetUpdated
            case "flag": .flag
            case "flag-archived": .flagArchived
            case "flag-created": .flagCreated
            case "flag-deleted": .flagDeleted
            case "flag-unarchived": .flagUnarchived
            case "flag-updated": .flagUpdated
            case "flags-connection-created": .flagsConnectionCreated
            case "flags-connection-deleted": .flagsConnectionDeleted
            case "flags-explorer-subscription": .flagsExplorerSubscription
            case "flags-layer-created": .flagsLayerCreated
            case "flags-layer-deleted": .flagsLayerDeleted
            case "flags-layer-updated": .flagsLayerUpdated
            case "flags-overrides-signed": .flagsOverridesSigned
            case "flags-sdk-key": .flagsSdkKey
            case "flags-sdk-key-added": .flagsSdkKeyAdded
            case "flags-sdk-key-deleted": .flagsSdkKeyDeleted
            case "flags-sdk-key-read": .flagsSdkKeyRead
            case "flags-segment": .flagsSegment
            case "flags-settings": .flagsSettings
            case "flags-transferred": .flagsTransferred
            case "flat-rate-cdn-auto-upgrade-consent": .flatRateCdnAutoUpgradeConsent
            case "flat-rate-cdn-migration-opt-out": .flatRateCdnMigrationOptOut
            case "git-integration-repo-push": .gitIntegrationRepoPush
            case "git-repository-claim-updated": .gitRepositoryClaimUpdated
            case "git_account_integration_link_added": .gitAccountIntegrationLinkAdded
            case "global-config-backup-restored": .globalConfigBackupRestored
            case "global-config-created": .globalConfigCreated
            case "global-config-deleted": .globalConfigDeleted
            case "global-config-items-updated": .globalConfigItemsUpdated
            case "global-config-schema-deleted": .globalConfigSchemaDeleted
            case "global-config-schema-updated": .globalConfigSchemaUpdated
            case "global-config-token-created": .globalConfigTokenCreated
            case "global-config-token-deleted": .globalConfigTokenDeleted
            case "global-config-transfer-in": .globalConfigTransferIn
            case "global-config-transfer-out": .globalConfigTransferOut
            case "global-config-updated": .globalConfigUpdated
            case "instant-rollback-created": .instantRollbackCreated
            case "integration-access-token-settings-updated": .integrationAccessTokenSettingsUpdated
            case "integration-configuration-credential-revoked": .integrationConfigurationCredentialRevoked
            case "integration-configuration-credential-rotated": .integrationConfigurationCredentialRotated
            case "integration-configuration-owner-changed": .integrationConfigurationOwnerChanged
            case "integration-configuration-scope-change-confirmed": .integrationConfigurationScopeChangeConfirmed
            case "integration-configuration-transfer-in-success": .integrationConfigurationTransferInSuccess
            case "integration-configuration-transfer-out-success": .integrationConfigurationTransferOutSuccess
            case "integration-configurations-disabled": .integrationConfigurationsDisabled
            case "integration-installation-billing-plan-updated": .integrationInstallationBillingPlanUpdated
            case "integration-installation-completed": .integrationInstallationCompleted
            case "integration-installation-permission-updated": .integrationInstallationPermissionUpdated
            case "integration-installation-removed": .integrationInstallationRemoved
            case "integration-previous-secret-revoked": .integrationPreviousSecretRevoked
            case "integration-resource-redis-command-executed": .integrationResourceRedisCommandExecuted
            case "integration-resource-sql-query-executed": .integrationResourceSqlQueryExecuted
            case "integration-resource-token-minted": .integrationResourceTokenMinted
            case "integration-resource-token-rotation-policy-updated": .integrationResourceTokenRotationPolicyUpdated
            case "integration-resource-token-signing-key-activated": .integrationResourceTokenSigningKeyActivated
            case "integration-resource-token-signing-key-rotated": .integrationResourceTokenSigningKeyRotated
            case "integration-scope-changed": .integrationScopeChanged
            case "integration-secret-rotated": .integrationSecretRotated
            case "invoice-modified": .invoiceModified
            case "invoice-refunded": .invoiceRefunded
            case "invoice-reissued": .invoiceReissued
            case "kms-issuer-created": .kmsIssuerCreated
            case "kms-issuer-deleted": .kmsIssuerDeleted
            case "kms-issuer-key-activated": .kmsIssuerKeyActivated
            case "kms-issuer-key-created": .kmsIssuerKeyCreated
            case "kms-issuer-key-revoked": .kmsIssuerKeyRevoked
            case "kms-issuer-key-rotated": .kmsIssuerKeyRotated
            case "kms-issuer-policy-created": .kmsIssuerPolicyCreated
            case "kms-issuer-policy-deleted": .kmsIssuerPolicyDeleted
            case "kms-issuer-policy-updated": .kmsIssuerPolicyUpdated
            case "kms-issuer-updated": .kmsIssuerUpdated
            case "log-drain-created": .logDrainCreated
            case "log-drain-deleted": .logDrainDeleted
            case "log-drain-disabled": .logDrainDisabled
            case "log-drain-enabled": .logDrainEnabled
            case "login": .login
            case "login-connection-linked": .loginConnectionLinked
            case "login-connection-unlinked": .loginConnectionUnlinked
            case "managed-project-config-updated": .managedProjectConfigUpdated
            case "managed-project-request-token-created": .managedProjectRequestTokenCreated
            case "manual-deployment-promotion-created": .manualDeploymentPromotionCreated
            case "marketplace-auto-card-collection-updated": .marketplaceAutoCardCollectionUpdated
            case "marketplace-billing-collection-updated": .marketplaceBillingCollectionUpdated
            case "marketplace-flex-commit-opt-in": .marketplaceFlexCommitOptIn
            case "marketplace-integration-allowlist-updated": .marketplaceIntegrationAllowlistUpdated
            case "messageboard-channel-created": .messageboardChannelCreated
            case "messageboard-channel-updated": .messageboardChannelUpdated
            case "messageboard-created": .messageboardCreated
            case "messageboard-deleted": .messageboardDeleted
            case "messageboard-grant-created": .messageboardGrantCreated
            case "messageboard-grant-revoked": .messageboardGrantRevoked
            case "messageboard-grant-updated": .messageboardGrantUpdated
            case "messageboard-private-channel-created": .messageboardPrivateChannelCreated
            case "messageboard-private-channel-updated": .messageboardPrivateChannelUpdated
            case "messageboard-private-created": .messageboardPrivateCreated
            case "messageboard-private-deleted": .messageboardPrivateDeleted
            case "messageboard-private-grant-created": .messageboardPrivateGrantCreated
            case "messageboard-private-grant-revoked": .messageboardPrivateGrantRevoked
            case "messageboard-private-grant-updated": .messageboardPrivateGrantUpdated
            case "messageboard-private-project-granted": .messageboardPrivateProjectGranted
            case "messageboard-private-project-revoked": .messageboardPrivateProjectRevoked
            case "messageboard-private-restored": .messageboardPrivateRestored
            case "messageboard-private-sync-created": .messageboardPrivateSyncCreated
            case "messageboard-private-sync-removed": .messageboardPrivateSyncRemoved
            case "messageboard-private-updated": .messageboardPrivateUpdated
            case "messageboard-project-channel-created": .messageboardProjectChannelCreated
            case "messageboard-project-created": .messageboardProjectCreated
            case "messageboard-project-granted": .messageboardProjectGranted
            case "messageboard-project-private-channel-created": .messageboardProjectPrivateChannelCreated
            case "messageboard-project-revoked": .messageboardProjectRevoked
            case "messageboard-restored": .messageboardRestored
            case "messageboard-schema-registered": .messageboardSchemaRegistered
            case "messageboard-sync-created": .messageboardSyncCreated
            case "messageboard-sync-removed": .messageboardSyncRemoved
            case "messageboard-updated": .messageboardUpdated
            case "messageboard-visibility-updated": .messageboardVisibilityUpdated
            case "microfrontend-group-added": .microfrontendGroupAdded
            case "microfrontend-group-deleted": .microfrontendGroupDeleted
            case "microfrontend-group-updated": .microfrontendGroupUpdated
            case "microfrontend-project-added-to-group": .microfrontendProjectAddedToGroup
            case "microfrontend-project-removed-from-group": .microfrontendProjectRemovedFromGroup
            case "microfrontend-project-updated": .microfrontendProjectUpdated
            case "monitoring-alert-updated": .monitoringAlertUpdated
            case "monitoring-disabled": .monitoringDisabled
            case "monitoring-enabled": .monitoringEnabled
            case "oauth-app-connection-created": .oauthAppConnectionCreated
            case "oauth-app-connection-removed": .oauthAppConnectionRemoved
            case "oauth-app-connection-updated": .oauthAppConnectionUpdated
            case "oauth-app-created": .oauthAppCreated
            case "oauth-app-deleted": .oauthAppDeleted
            case "oauth-app-secret-deleted": .oauthAppSecretDeleted
            case "oauth-app-secret-generated": .oauthAppSecretGenerated
            case "oauth-app-token-created": .oauthAppTokenCreated
            case "oauth-app-updated": .oauthAppUpdated
            case "observability-disabled": .observabilityDisabled
            case "observability-enabled": .observabilityEnabled
            case "observability-plus-project-disabled": .observabilityPlusProjectDisabled
            case "observability-plus-project-enabled": .observabilityPlusProjectEnabled
            case "oidc-policy-created": .oidcPolicyCreated
            case "oidc-policy-deleted": .oidcPolicyDeleted
            case "oidc-policy-updated": .oidcPolicyUpdated
            case "oidc-policy-used-to-obtain-app-token": .oidcPolicyUsedToObtainAppToken
            case "org-firewall-config-modified": .orgFirewallConfigModified
            case "org-firewall-config-promoted": .orgFirewallConfigPromoted
            case "organization-admin-grant": .organizationAdminGrant
            case "organization-admin-invite-revoked": .organizationAdminInviteRevoked
            case "organization-admin-removed": .organizationAdminRemoved
            case "organization-avatar-update": .organizationAvatarUpdate
            case "organization-create": .organizationCreate
            case "organization-delete": .organizationDelete
            case "organization-domain-verification-created": .organizationDomainVerificationCreated
            case "organization-domain-verification-deleted": .organizationDomainVerificationDeleted
            case "organization-domain-verification-verified": .organizationDomainVerificationVerified
            case "organization-dsync-activate": .organizationDsyncActivate
            case "organization-dsync-delete": .organizationDsyncDelete
            case "organization-dsync-group-delete": .organizationDsyncGroupDelete
            case "organization-dsync-group-upsert": .organizationDsyncGroupUpsert
            case "organization-dsync-sync-start": .organizationDsyncSyncStart
            case "organization-emu-domains-merged": .organizationEmuDomainsMerged
            case "organization-emu-team-updated": .organizationEmuTeamUpdated
            case "organization-emu-updated": .organizationEmuUpdated
            case "organization-mfa-updated": .organizationMfaUpdated
            case "organization-name-update": .organizationNameUpdate
            case "organization-slug-update": .organizationSlugUpdate
            case "organization-sso-adopted": .organizationSsoAdopted
            case "organization-sso-deleted": .organizationSsoDeleted
            case "organization-sso-enforced": .organizationSsoEnforced
            case "organization-sso-new-teams-update": .organizationSsoNewTeamsUpdate
            case "organization-team-add": .organizationTeamAdd
            case "organization-team-create": .organizationTeamCreate
            case "organization-team-delete": .organizationTeamDelete
            case "organization-team-dsync-update": .organizationTeamDsyncUpdate
            case "organization-team-sso-update": .organizationTeamSsoUpdate
            case "organization-update-account-flow-dismissed": .organizationUpdateAccountFlowDismissed
            case "organization-update-account-flow-triggered": .organizationUpdateAccountFlowTriggered
            case "owner-blocked": .ownerBlocked
            case "owner-soft-blocked": .ownerSoftBlocked
            case "owner-soft-unblocked": .ownerSoftUnblocked
            case "owner-unblocked": .ownerUnblocked
            case "page-integrity-config-updated": .pageIntegrityConfigUpdated
            case "page-integrity-header-approved": .pageIntegrityHeaderApproved
            case "page-integrity-header-rejected": .pageIntegrityHeaderRejected
            case "page-integrity-inventory-cleared": .pageIntegrityInventoryCleared
            case "page-integrity-resource-approved": .pageIntegrityResourceApproved
            case "page-integrity-resource-deleted": .pageIntegrityResourceDeleted
            case "page-integrity-resource-rejected": .pageIntegrityResourceRejected
            case "page-integrity-script-approval-rule-created": .pageIntegrityScriptApprovalRuleCreated
            case "page-integrity-script-approval-rule-deleted": .pageIntegrityScriptApprovalRuleDeleted
            case "passkey-created": .passkeyCreated
            case "passkey-deleted": .passkeyDeleted
            case "passkey-updated": .passkeyUpdated
            case "passport-access-granted": .passportAccessGranted
            case "password-protection-disabled": .passwordProtectionDisabled
            case "password-protection-enabled": .passwordProtectionEnabled
            case "payment-method-added": .paymentMethodAdded
            case "payment-method-default-updated": .paymentMethodDefaultUpdated
            case "payment-method-removed": .paymentMethodRemoved
            case "perimeter-created": .perimeterCreated
            case "perimeter-deleted": .perimeterDeleted
            case "perimeter-renamed": .perimeterRenamed
            case "perimeter-rolled-back": .perimeterRolledBack
            case "perimeter-updated": .perimeterUpdated
            case "plan": .plan
            case "plan-cancelation-scheduled": .planCancelationScheduled
            case "plan-cancelation-unscheduled": .planCancelationUnscheduled
            case "preview-deployment-suffix-disabled": .previewDeploymentSuffixDisabled
            case "preview-deployment-suffix-enabled": .previewDeploymentSuffixEnabled
            case "preview-deployment-suffix-update": .previewDeploymentSuffixUpdate
            case "privatelink-endpoint-created": .privatelinkEndpointCreated
            case "privatelink-endpoint-deleted": .privatelinkEndpointDeleted
            case "privatelink-endpoint-reconciled": .privatelinkEndpointReconciled
            case "privatelink-endpoint-updated": .privatelinkEndpointUpdated
            case "product-paused": .productPaused
            case "product-resumed": .productResumed
            case "production-branch-updated": .productionBranchUpdated
            case "project-add-alias": .projectAddAlias
            case "project-add-redirect": .projectAddRedirect
            case "project-affected-projects-deployments-updated": .projectAffectedProjectsDeploymentsUpdated
            case "project-alias-configured-change": .projectAliasConfiguredChange
            case "project-analytics-disabled": .projectAnalyticsDisabled
            case "project-analytics-enabled": .projectAnalyticsEnabled
            case "project-auto-assign-custom-production-domains-updated": .projectAutoAssignCustomProductionDomainsUpdated
            case "project-automation-bypass": .projectAutomationBypass
            case "project-avatar-dark-mode-update": .projectAvatarDarkModeUpdate
            case "project-avatar-update": .projectAvatarUpdate
            case "project-build-command-updated": .projectBuildCommandUpdated
            case "project-build-logs-and-source-protection-updated": .projectBuildLogsAndSourceProtectionUpdated
            case "project-build-machine-architecture-updated": .projectBuildMachineArchitectureUpdated
            case "project-build-machine-updated": .projectBuildMachineUpdated
            case "project-card-widget-preference-updated": .projectCardWidgetPreferenceUpdated
            case "project-client-cert-delete": .projectClientCertDelete
            case "project-client-cert-upload": .projectClientCertUpload
            case "project-connect-configurations": .projectConnectConfigurations
            case "project-consolidated-git-commit-status-updated": .projectConsolidatedGitCommitStatusUpdated
            case "project-created": .projectCreated
            case "project-cron-jobs-toggled": .projectCronJobsToggled
            case "project-custom-environment-created": .projectCustomEnvironmentCreated
            case "project-custom-environment-deleted": .projectCustomEnvironmentDeleted
            case "project-custom-environment-schedules-default-updated": .projectCustomEnvironmentSchedulesDefaultUpdated
            case "project-custom-environment-updated": .projectCustomEnvironmentUpdated
            case "project-customer-success-code-visibility-updated": .projectCustomerSuccessCodeVisibilityUpdated
            case "project-delete": .projectDelete
            case "project-deployment-policy-updated": .projectDeploymentPolicyUpdated
            case "project-deployment-retention-updated": .projectDeploymentRetentionUpdated
            case "project-directory-listing": .projectDirectoryListing
            case "project-domain-deleted": .projectDomainDeleted
            case "project-domain-moved": .projectDomainMoved
            case "project-domain-unverified": .projectDomainUnverified
            case "project-domain-updated": .projectDomainUpdated
            case "project-domain-verified": .projectDomainVerified
            case "project-elastic-concurrency-updated": .projectElasticConcurrencyUpdated
            case "project-expiration-locked": .projectExpirationLocked
            case "project-expiration-reached": .projectExpirationReached
            case "project-expiration-removed": .projectExpirationRemoved
            case "project-expiration-scheduled": .projectExpirationScheduled
            case "project-expiration-unlocked": .projectExpirationUnlocked
            case "project-external-rewrite-caching-updated": .projectExternalRewriteCachingUpdated
            case "project-framework-updated": .projectFrameworkUpdated
            case "project-function-cpu-memory": .projectFunctionCpuMemory
            case "project-function-failover": .projectFunctionFailover
            case "project-function-max-duration": .projectFunctionMaxDuration
            case "project-function-regions": .projectFunctionRegions
            case "project-functions-beta-updated": .projectFunctionsBetaUpdated
            case "project-functions-fluid-disabled": .projectFunctionsFluidDisabled
            case "project-functions-fluid-enabled": .projectFunctionsFluidEnabled
            case "project-git-commit-comments-toggled": .projectGitCommitCommentsToggled
            case "project-git-commit-status-toggled": .projectGitCommitStatusToggled
            case "project-git-create-deployments-toggled": .projectGitCreateDeploymentsToggled
            case "project-git-credential-attestation-created": .projectGitCredentialAttestationCreated
            case "project-git-credential-attestation-deleted": .projectGitCredentialAttestationDeleted
            case "project-git-credential-bound-created": .projectGitCredentialBoundCreated
            case "project-git-credential-bound-deleted": .projectGitCredentialBoundDeleted
            case "project-git-credential-bound-updated": .projectGitCredentialBoundUpdated
            case "project-git-credential-grant-attestation-revoked": .projectGitCredentialGrantAttestationRevoked
            case "project-git-credential-grant-attested": .projectGitCredentialGrantAttested
            case "project-git-credential-grant-created": .projectGitCredentialGrantCreated
            case "project-git-credential-grant-deleted": .projectGitCredentialGrantDeleted
            case "project-git-credential-grant-updated": .projectGitCredentialGrantUpdated
            case "project-git-credential-token-minted": .projectGitCredentialTokenMinted
            case "project-git-fork-protection-updated": .projectGitForkProtectionUpdated
            case "project-git-lfs-toggled": .projectGitLfsToggled
            case "project-git-pr-comments-toggled": .projectGitPrCommentsToggled
            case "project-git-repository-connected": .projectGitRepositoryConnected
            case "project-git-repository-disconnected": .projectGitRepositoryDisconnected
            case "project-git-repository-dispatch-events-toggled": .projectGitRepositoryDispatchEventsToggled
            case "project-git-require-verified-commits-toggled": .projectGitRequireVerifiedCommitsToggled
            case "project-ignored-build-step-updated": .projectIgnoredBuildStepUpdated
            case "project-install-command-updated": .projectInstallCommandUpdated
            case "project-member-added": .projectMemberAdded
            case "project-member-invited": .projectMemberInvited
            case "project-member-removed": .projectMemberRemoved
            case "project-member-removed-batch": .projectMemberRemovedBatch
            case "project-member-updated": .projectMemberUpdated
            case "project-move-in-success": .projectMoveInSuccess
            case "project-move-out-failed": .projectMoveOutFailed
            case "project-move-out-started": .projectMoveOutStarted
            case "project-move-out-success": .projectMoveOutSuccess
            case "project-name": .projectName
            case "project-node-version-updated": .projectNodeVersionUpdated
            case "project-oidc-issuer-mode-updated": .projectOidcIssuerModeUpdated
            case "project-oidc-token-created": .projectOidcTokenCreated
            case "project-options-allowlist": .projectOptionsAllowlist
            case "project-output-directory-updated": .projectOutputDirectoryUpdated
            case "project-passport-updated": .projectPassportUpdated
            case "project-password-protection": .projectPasswordProtection
            case "project-paused": .projectPaused
            case "project-perimeters-updated": .projectPerimetersUpdated
            case "project-preview-deployment-suffix": .projectPreviewDeploymentSuffix
            case "project-preview-environment-branch-tracking-updated": .projectPreviewEnvironmentBranchTrackingUpdated
            case "project-prioritize-production-builds-updated": .projectPrioritizeProductionBuildsUpdated
            case "project-program-enrollment-changed": .projectProgramEnrollmentChanged
            case "project-protected-sourcemaps-updated": .projectProtectedSourcemapsUpdated
            case "project-remove-vercel-request-headers-updated": .projectRemoveVercelRequestHeadersUpdated
            case "project-rollback-description-updated": .projectRollbackDescriptionUpdated
            case "project-rolling-release-aborted": .projectRollingReleaseAborted
            case "project-rolling-release-approved": .projectRollingReleaseApproved
            case "project-rolling-release-completed": .projectRollingReleaseCompleted
            case "project-rolling-release-configured": .projectRollingReleaseConfigured
            case "project-rolling-release-continued": .projectRollingReleaseContinued
            case "project-rolling-release-disabled": .projectRollingReleaseDisabled
            case "project-rolling-release-enabled": .projectRollingReleaseEnabled
            case "project-rolling-release-paused": .projectRollingReleasePaused
            case "project-rolling-release-started": .projectRollingReleaseStarted
            case "project-rolling-release-timer": .projectRollingReleaseTimer
            case "project-root-directory-updated": .projectRootDirectoryUpdated
            case "project-routes-version-promoted": .projectRoutesVersionPromoted
            case "project-routes-version-restored": .projectRoutesVersionRestored
            case "project-sandbox-config-updated": .projectSandboxConfigUpdated
            case "project-sandbox-url-protection-updated": .projectSandboxUrlProtectionUpdated
            case "project-skew-protection-allowed-domains-updated": .projectSkewProtectionAllowedDomainsUpdated
            case "project-skew-protection-max-age-updated": .projectSkewProtectionMaxAgeUpdated
            case "project-skew-protection-threshold-updated": .projectSkewProtectionThresholdUpdated
            case "project-source-files-outside-root-directory-updated": .projectSourceFilesOutsideRootDirectoryUpdated
            case "project-speed-insights-disabled": .projectSpeedInsightsDisabled
            case "project-speed-insights-enabled": .projectSpeedInsightsEnabled
            case "project-speed-insights-free-data-started": .projectSpeedInsightsFreeDataStarted
            case "project-sso-protection": .projectSsoProtection
            case "project-static-ips-updated": .projectStaticIpsUpdated
            case "project-transfer-request-accepted": .projectTransferRequestAccepted
            case "project-transfer-request-canceled": .projectTransferRequestCanceled
            case "project-transfer-request-created": .projectTransferRequestCreated
            case "project-transfer-request-rejected": .projectTransferRequestRejected
            case "project-transfer-request-rejected-by-destination": .projectTransferRequestRejectedByDestination
            case "project-trusted-ips": .projectTrustedIps
            case "project-trusted-sources": .projectTrustedSources
            case "project-unpaused": .projectUnpaused
            case "project-web-analytics-disabled": .projectWebAnalyticsDisabled
            case "project-web-analytics-enabled": .projectWebAnalyticsEnabled
            case "protected-git-scope-added": .protectedGitScopeAdded
            case "protected-git-scope-removed": .protectedGitScopeRemoved
            case "repository-ci-env-variable-create": .repositoryCiEnvVariableCreate
            case "repository-ci-env-variable-delete": .repositoryCiEnvVariableDelete
            case "repository-ci-env-variable-update": .repositoryCiEnvVariableUpdate
            case "runtime-cache-purge-all": .runtimeCachePurgeAll
            case "saml-connection-created": .samlConnectionCreated
            case "saml-connection-deleted": .samlConnectionDeleted
            case "saml-idp-material-deleted": .samlIdpMaterialDeleted
            case "saml-idp-material-pending-set": .samlIdpMaterialPendingSet
            case "saml-idp-material-set": .samlIdpMaterialSet
            case "saml-idp-material-system-deleted": .samlIdpMaterialSystemDeleted
            case "saml-idp-material-system-set": .samlIdpMaterialSystemSet
            case "saml-login-provider-changed": .samlLoginProviderChanged
            case "sandbox-ai-gateway-credentials-configured": .sandboxAiGatewayCredentialsConfigured
            case "sandbox-alias-assigned": .sandboxAliasAssigned
            case "sandbox-alias-delete": .sandboxAliasDelete
            case "sandbox-drive-created": .sandboxDriveCreated
            case "sandbox-drive-deleted": .sandboxDriveDeleted
            case "sandbox-drive-snapshot-created": .sandboxDriveSnapshotCreated
            case "sandbox-drive-snapshot-deleted": .sandboxDriveSnapshotDeleted
            case "sandbox-expiry-notification-lead-time-updated": .sandboxExpiryNotificationLeadTimeUpdated
            case "sandbox-npm-credentials-configured": .sandboxNpmCredentialsConfigured
            case "sandbox-processes-updated": .sandboxProcessesUpdated
            case "sandbox-signed-commit-identity-configured": .sandboxSignedCommitIdentityConfigured
            case "sandbox-snapshot-regions-updated": .sandboxSnapshotRegionsUpdated
            case "scale": .scale
            case "scale-auto": .scaleAuto
            case "schedule-created": .scheduleCreated
            case "schedule-deleted": .scheduleDeleted
            case "schedule-disabled": .scheduleDisabled
            case "schedule-enabled": .scheduleEnabled
            case "schedule-invoked": .scheduleInvoked
            case "schedule-payload-read": .schedulePayloadRead
            case "schedule-updated": .scheduleUpdated
            case "secondary-email-added": .secondaryEmailAdded
            case "secondary-email-removed": .secondaryEmailRemoved
            case "secondary-email-verified": .secondaryEmailVerified
            case "secret-add": .secretAdd
            case "secret-delete": .secretDelete
            case "secret-rename": .secretRename
            case "security-list-created": .securityListCreated
            case "security-list-deleted": .securityListDeleted
            case "security-list-updated": .securityListUpdated
            case "security-plus-updated": .securityPlusUpdated
            case "set-bio": .setBio
            case "set-name": .setName
            case "set-profiles": .setProfiles
            case "set-scale": .setScale
            case "shared-env-variable-create": .sharedEnvVariableCreate
            case "shared-env-variable-delete": .sharedEnvVariableDelete
            case "shared-env-variable-read": .sharedEnvVariableRead
            case "shared-env-variable-repo-link": .sharedEnvVariableRepoLink
            case "shared-env-variable-repo-unlink": .sharedEnvVariableRepoUnlink
            case "shared-env-variable-update": .sharedEnvVariableUpdate
            case "show-ip-addresses": .showIpAddresses
            case "signup": .signup
            case "signup-via-bitbucket": .signupViaBitbucket
            case "signup-via-github": .signupViaGithub
            case "signup-via-gitlab": .signupViaGitlab
            case "speed-insights-settings-updated": .speedInsightsSettingsUpdated
            case "spend-created": .spendCreated
            case "spend-deleted": .spendDeleted
            case "spend-updated": .spendUpdated
            case "sso-login": .ssoLogin
            case "startup-terms-accepted": .startupTermsAccepted
            case "storage-accept-tos": .storageAcceptTos
            case "storage-access-token-set": .storageAccessTokenSet
            case "storage-accessed-data-browser": .storageAccessedDataBrowser
            case "storage-connect-project": .storageConnectProject
            case "storage-create": .storageCreate
            case "storage-delete": .storageDelete
            case "storage-disconnect-project": .storageDisconnectProject
            case "storage-disconnect-projects": .storageDisconnectProjects
            case "storage-inactive-store-deleted": .storageInactiveStoreDeleted
            case "storage-reset-credentials": .storageResetCredentials
            case "storage-resource-repl-command": .storageResourceReplCommand
            case "storage-set-locked": .storageSetLocked
            case "storage-transfer-in-success": .storageTransferInSuccess
            case "storage-transfer-out-success": .storageTransferOutSuccess
            case "storage-transfer-request-created": .storageTransferRequestCreated
            case "storage-update": .storageUpdate
            case "storage-update-project-connection": .storageUpdateProjectConnection
            case "storage-upgrade-project-connection-to-oidc": .storageUpgradeProjectConnectionToOidc
            case "storage-view-secret": .storageViewSecret
            case "strict-connectors": .strictConnectors
            case "strict-deployment-protection-settings": .strictDeploymentProtectionSettings
            case "strict-password-protection-settings": .strictPasswordProtectionSettings
            case "strict-shareable-links": .strictShareableLinks
            case "subscription-created": .subscriptionCreated
            case "subscription-product-added": .subscriptionProductAdded
            case "subscription-product-removed": .subscriptionProductRemoved
            case "subscription-updated": .subscriptionUpdated
            case "support-session-created": .supportSessionCreated
            case "team": .team
            case "team-agent-billing-migration-decision-changed": .teamAgentBillingMigrationDecisionChanged
            case "team-avatar-update": .teamAvatarUpdate
            case "team-collaboration-settings-updated": .teamCollaborationSettingsUpdated
            case "team-data-cache-user-disabled-updated": .teamDataCacheUserDisabledUpdated
            case "team-default-build-machine-updated": .teamDefaultBuildMachineUpdated
            case "team-default-passport-updated": .teamDefaultPassportUpdated
            case "team-delete": .teamDelete
            case "team-deployment-policy-updated": .teamDeploymentPolicyUpdated
            case "team-deployment-storage-high-retention-opt-in": .teamDeploymentStorageHighRetentionOptIn
            case "team-deployment-storage-retention-opt-out": .teamDeploymentStorageRetentionOptOut
            case "team-domain-verification-created": .teamDomainVerificationCreated
            case "team-domain-verification-deleted": .teamDomainVerificationDeleted
            case "team-domain-verification-verified": .teamDomainVerificationVerified
            case "team-email-domain-update": .teamEmailDomainUpdate
            case "team-emu-updated": .teamEmuUpdated
            case "team-ended-trial": .teamEndedTrial
            case "team-firewall-config-modified": .teamFirewallConfigModified
            case "team-firewall-config-promoted": .teamFirewallConfigPromoted
            case "team-git-repository-dispatch-events-toggled": .teamGitRepositoryDispatchEventsToggled
            case "team-git-require-verified-commits-toggled": .teamGitRequireVerifiedCommitsToggled
            case "team-invite-bulk-delete": .teamInviteBulkDelete
            case "team-invite-code-reset": .teamInviteCodeReset
            case "team-invite-link-created": .teamInviteLinkCreated
            case "team-invite-link-deleted": .teamInviteLinkDeleted
            case "team-ip-blocking-rules-created": .teamIpBlockingRulesCreated
            case "team-ip-blocking-rules-removed": .teamIpBlockingRulesRemoved
            case "team-member-add": .teamMemberAdd
            case "team-member-confirm-request": .teamMemberConfirmRequest
            case "team-member-decline-request": .teamMemberDeclineRequest
            case "team-member-delete": .teamMemberDelete
            case "team-member-entitlement-added": .teamMemberEntitlementAdded
            case "team-member-entitlement-canceled": .teamMemberEntitlementCanceled
            case "team-member-entitlement-reactivated": .teamMemberEntitlementReactivated
            case "team-member-entitlement-removed": .teamMemberEntitlementRemoved
            case "team-member-join": .teamMemberJoin
            case "team-member-leave": .teamMemberLeave
            case "team-member-request-access": .teamMemberRequestAccess
            case "team-member-role-update": .teamMemberRoleUpdate
            case "team-member-sso-authorization-attempt": .teamMemberSsoAuthorizationAttempt
            case "team-mfa-enforcement-updated": .teamMfaEnforcementUpdated
            case "team-name-update": .teamNameUpdate
            case "team-paid-invoice": .teamPaidInvoice
            case "team-program-enrollment-changed": .teamProgramEnrollmentChanged
            case "team-remote-caching-purge": .teamRemoteCachingPurge
            case "team-remote-caching-update": .teamRemoteCachingUpdate
            case "team-runtime-cache-updated": .teamRuntimeCacheUpdated
            case "team-saml-enforced": .teamSamlEnforced
            case "team-saml-roles": .teamSamlRoles
            case "team-slug-update": .teamSlugUpdate
            case "team-tokens-invalidated": .teamTokensInvalidated
            case "tracing-configured": .tracingConfigured
            case "tracing-disabled": .tracingDisabled
            case "tracing-paused": .tracingPaused
            case "tracing-resumed": .tracingResumed
            case "unlink-login-connection": .unlinkLoginConnection
            case "update-account-flow-dismissed": .updateAccountFlowDismissed
            case "update-account-flow-triggered": .updateAccountFlowTriggered
            case "user-auto-block-configured": .userAutoBlockConfigured
            case "user-blocked": .userBlocked
            case "user-delete": .userDelete
            case "user-delete-requested": .userDeleteRequested
            case "user-emu-account-archived": .userEmuAccountArchived
            case "user-emu-account-deleted": .userEmuAccountDeleted
            case "user-emu-account-recovered": .userEmuAccountRecovered
            case "user-emu-account-update-opted-in": .userEmuAccountUpdateOptedIn
            case "user-emu-account-update-opted-out": .userEmuAccountUpdateOptedOut
            case "user-emu-recovery-email-sent": .userEmuRecoveryEmailSent
            case "user-emu-recovery-initiated": .userEmuRecoveryInitiated
            case "user-emu-toggled": .userEmuToggled
            case "user-landing-page-updated": .userLandingPageUpdated
            case "user-mfa-challenge-failed": .userMfaChallengeFailed
            case "user-mfa-challenge-initiated": .userMfaChallengeInitiated
            case "user-mfa-challenge-verified": .userMfaChallengeVerified
            case "user-mfa-change-failed": .userMfaChangeFailed
            case "user-mfa-configuration-updated": .userMfaConfigurationUpdated
            case "user-mfa-recovery-code-used": .userMfaRecoveryCodeUsed
            case "user-mfa-recovery-codes-regenerated": .userMfaRecoveryCodesRegenerated
            case "user-mfa-removed": .userMfaRemoved
            case "user-mfa-setup-skipped": .userMfaSetupSkipped
            case "user-mfa-totp-verification-started": .userMfaTotpVerificationStarted
            case "user-mfa-totp-verified": .userMfaTotpVerified
            case "user-phone-removed": .userPhoneRemoved
            case "user-phone-updated": .userPhoneUpdated
            case "user-primary-email-updated": .userPrimaryEmailUpdated
            case "user-provider-email-claim-evaluated": .userProviderEmailClaimEvaluated
            case "user-sudo-mode-removed": .userSudoModeRemoved
            case "user-token-created": .userTokenCreated
            case "user-token-deleted": .userTokenDeleted
            case "user-tokens-deleted": .userTokensDeleted
            case "user-unblocked": .userUnblocked
            case "username": .username
            case "v0-chat-ai-usage": .v0ChatAiUsage
            case "v0-chat-created": .v0ChatCreated
            case "v0-chat-message-sent": .v0ChatMessageSent
            case "v0-migration-payment-confirmed": .v0MigrationPaymentConfirmed
            case "v0-migration-subscription-completed": .v0MigrationSubscriptionCompleted
            case "v0-shared-pool-credit-limit-default-updated": .v0SharedPoolCreditLimitDefaultUpdated
            case "v0-shared-pool-credit-limit-updated": .v0SharedPoolCreditLimitUpdated
            case "vcr-image-deleted": .vcrImageDeleted
            case "vcr-image-pulled": .vcrImagePulled
            case "vcr-image-pushed": .vcrImagePushed
            case "vcr-repository-created": .vcrRepositoryCreated
            case "vcr-repository-deleted": .vcrRepositoryDeleted
            case "vcr-repository-permission-added": .vcrRepositoryPermissionAdded
            case "vcr-repository-permission-removed": .vcrRepositoryPermissionRemoved
            case "vcr-repository-permissions-cleared": .vcrRepositoryPermissionsCleared
            case "vcr-repository-visibility-changed": .vcrRepositoryVisibilityChanged
            case "vercel-agent-elevated-permissions-approved": .vercelAgentElevatedPermissionsApproved
            case "vercel-agent-elevated-permissions-closed": .vercelAgentElevatedPermissionsClosed
            case "vercel-agent-elevated-permissions-denied": .vercelAgentElevatedPermissionsDenied
            case "vercel-agent-elevated-permissions-requested": .vercelAgentElevatedPermissionsRequested
            case "vercel-agent-security-finding-closed": .vercelAgentSecurityFindingClosed
            case "vercel-agent-security-finding-created": .vercelAgentSecurityFindingCreated
            case "vercel-agent-security-finding-dismissed": .vercelAgentSecurityFindingDismissed
            case "vercel-agent-security-finding-fix-applied": .vercelAgentSecurityFindingFixApplied
            case "vercel-agent-security-finding-reopened": .vercelAgentSecurityFindingReopened
            case "vercel-agent-security-finding-resolved": .vercelAgentSecurityFindingResolved
            case "vercel-agent-security-review-policy-deleted": .vercelAgentSecurityReviewPolicyDeleted
            case "vercel-agent-security-review-policy-updated": .vercelAgentSecurityReviewPolicyUpdated
            case "vercel-agent-session-created": .vercelAgentSessionCreated
            case "vercel-agent-team-trial-credits-applied": .vercelAgentTeamTrialCreditsApplied
            case "vercel-app-installation-request-dismissed": .vercelAppInstallationRequestDismissed
            case "vercel-app-installation-requested": .vercelAppInstallationRequested
            case "vercel-app-installation-updated": .vercelAppInstallationUpdated
            case "vercel-app-installed": .vercelAppInstalled
            case "vercel-app-tokens-revoked": .vercelAppTokensRevoked
            case "vercel-app-uninstalled": .vercelAppUninstalled
            case "vercel-ci-repository-github-runners-updated": .vercelCiRepositoryGithubRunnersUpdated
            case "vercel-ci-repository-settings-updated": .vercelCiRepositorySettingsUpdated
            case "vercel-ci-run-approved": .vercelCiRunApproved
            case "vercel-ci-run-canceled": .vercelCiRunCanceled
            case "vercel-ci-task-analysis-created": .vercelCiTaskAnalysisCreated
            case "vercel-postgres-connection-limit-changed": .vercelPostgresConnectionLimitChanged
            case "vercel-postgres-database-created": .vercelPostgresDatabaseCreated
            case "vercel-postgres-database-deleted": .vercelPostgresDatabaseDeleted
            case "vercel-postgres-database-token-created": .vercelPostgresDatabaseTokenCreated
            case "vercel-postgres-pool-tier-changed": .vercelPostgresPoolTierChanged
            case "vercel-postgres-sql-query-executed": .vercelPostgresSqlQueryExecuted
            case "vercel-toolbar": .vercelToolbar
            case "vpc-peering-connection-accepted": .vpcPeeringConnectionAccepted
            case "vpc-peering-connection-deleted": .vpcPeeringConnectionDeleted
            case "vpc-peering-connection-rejected": .vpcPeeringConnectionRejected
            case "vpc-peering-connection-updated": .vpcPeeringConnectionUpdated
            case "vulnerability-banner-dismissed": .vulnerabilityBannerDismissed
            case "web-analytics-summary-subscription-updated": .webAnalyticsSummarySubscriptionUpdated
            case "web-analytics-tier-updated": .webAnalyticsTierUpdated
            case "webhook-created": .webhookCreated
            case "webhook-deleted": .webhookDeleted
            case "webhook-updated": .webhookUpdated
            case "workflow-deployment-key-accessed": .workflowDeploymentKeyAccessed
            case "workflow-run-reenqueued": .workflowRunReenqueued
            case "xaa-updated": .xaaUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessGroupCreated: "access-group-created"
        case .accessGroupDeleted: "access-group-deleted"
        case .accessGroupProjectUpdated: "access-group-project-updated"
        case .accessGroupUpdated: "access-group-updated"
        case .accessGroupUserAdded: "access-group-user-added"
        case .accessGroupUserRemoved: "access-group-user-removed"
        case .adminAgenticProvisioningAccountUnlinked: "admin-agentic-provisioning-account-unlinked"
        case .adminObservabilityDisabled: "admin-observability-disabled"
        case .adminPlanUpdated: "admin-plan-updated"
        case .adminPreviewDeploymentSuffixClear: "admin-preview-deployment-suffix-clear"
        case .adminProjectTransferRequestCanceled: "admin-project-transfer-request-canceled"
        case .adminSamlIdpMaterialDeleted: "admin-saml-idp-material-deleted"
        case .adminSamlIdpMaterialSet: "admin-saml-idp-material-set"
        case .adminSamlLoginProviderChanged: "admin-saml-login-provider-changed"
        case .adminSamlSpSigningKeyCreated: "admin-saml-sp-signing-key-created"
        case .adminSamlSpSigningKeyUpdated: "admin-saml-sp-signing-key-updated"
        case .adminSecondaryEmailAdded: "admin-secondary-email-added"
        case .adminSecondaryEmailRemoved: "admin-secondary-email-removed"
        case .adminTeamNameUpdate: "admin-team-name-update"
        case .adminTeamSlugUpdate: "admin-team-slug-update"
        case .adminUserDelete: "admin-user-delete"
        case .adminUserPrimaryEmailUpdated: "admin-user-primary-email-updated"
        case .adminUsernameUpdated: "admin-username-updated"
        case .agenticProvisioningAccountBlocked: "agentic-provisioning-account-blocked"
        case .agenticProvisioningAccountLinked: "agentic-provisioning-account-linked"
        case .agenticProvisioningAccountRelinked: "agentic-provisioning-account-relinked"
        case .agenticProvisioningAccountUnlinked: "agentic-provisioning-account-unlinked"
        case .agenticProvisioningCredentialsRotated: "agentic-provisioning-credentials-rotated"
        case .agenticProvisioningPlanChanged: "agentic-provisioning-plan-changed"
        case .agenticProvisioningTeamCreated: "agentic-provisioning-team-created"
        case .aiAgentUsageBilling: "ai-agent-usage-billing"
        case .aiAgentUsageBillingConsent: "ai-agent-usage-billing-consent"
        case .aiAlertInvestigation: "ai-alert-investigation"
        case .aiCodeReview: "ai-code-review"
        case .aiCodeReviewScope: "ai-code-review-scope"
        case .aiGatewayAccessPolicyCreated: "ai-gateway-access-policy-created"
        case .aiGatewayAccessPolicyDeleted: "ai-gateway-access-policy-deleted"
        case .aiGatewayAccessPolicyMemberAdded: "ai-gateway-access-policy-member-added"
        case .aiGatewayAccessPolicyMemberRemoved: "ai-gateway-access-policy-member-removed"
        case .aiGatewayAccessPolicyUpdated: "ai-gateway-access-policy-updated"
        case .aiGatewayAiTracingRetentionUpdated: "ai-gateway-ai-tracing-retention-updated"
        case .aiGatewayApiKeyCreated: "ai-gateway-api-key-created"
        case .aiGatewayApiKeyDeleted: "ai-gateway-api-key-deleted"
        case .aiGatewayApiKeyQuotaUpdated: "ai-gateway-api-key-quota-updated"
        case .aiGatewayAutoReloadUpdated: "ai-gateway-auto-reload-updated"
        case .aiGatewayAutoRouterCreated: "ai-gateway-auto-router-created"
        case .aiGatewayAutoRouterDeleted: "ai-gateway-auto-router-deleted"
        case .aiGatewayAutoRouterUpdated: "ai-gateway-auto-router-updated"
        case .aiGatewayBudgetDefaultUpdated: "ai-gateway-budget-default-updated"
        case .aiGatewayByokCredentialCreated: "ai-gateway-byok-credential-created"
        case .aiGatewayByokCredentialDeleted: "ai-gateway-byok-credential-deleted"
        case .aiGatewayByokCredentialUpdated: "ai-gateway-byok-credential-updated"
        case .aiGatewayByokModelMappingsUpdated: "ai-gateway-byok-model-mappings-updated"
        case .aiGatewayCreditsPurchased: "ai-gateway-credits-purchased"
        case .aiGatewayGuardrailsUpdated: "ai-gateway-guardrails-updated"
        case .aiGatewayHeadquartersUpdated: "ai-gateway-headquarters-updated"
        case .aiGatewayHipaaComplianceToggled: "ai-gateway-hipaa-compliance-toggled"
        case .aiGatewayInferenceHooksConsentGiven: "ai-gateway-inference-hooks-consent-given"
        case .aiGatewayInferenceHooksEndpointUpdated: "ai-gateway-inference-hooks-endpoint-updated"
        case .aiGatewayInferenceHooksHeadersCleared: "ai-gateway-inference-hooks-headers-cleared"
        case .aiGatewayInferenceHooksHeadersUpdated: "ai-gateway-inference-hooks-headers-updated"
        case .aiGatewayInferenceHooksOptionChanged: "ai-gateway-inference-hooks-option-changed"
        case .aiGatewayInferenceHooksPreviousSigningSecretRetired: "ai-gateway-inference-hooks-previous-signing-secret-retired"
        case .aiGatewayInferenceHooksRemoved: "ai-gateway-inference-hooks-removed"
        case .aiGatewayInferenceHooksSettingsUpdated: "ai-gateway-inference-hooks-settings-updated"
        case .aiGatewayInferenceHooksSigningSecretCreated: "ai-gateway-inference-hooks-signing-secret-created"
        case .aiGatewayInferenceHooksSigningSecretRotated: "ai-gateway-inference-hooks-signing-secret-rotated"
        case .aiGatewayInferenceHooksToggled: "ai-gateway-inference-hooks-toggled"
        case .aiGatewayInferenceRegionsUpdated: "ai-gateway-inference-regions-updated"
        case .aiGatewayMemberBudgetChanges: "ai-gateway-member-budget-changes"
        case .aiGatewayModelAllowlistModelsUpdated: "ai-gateway-model-allowlist-models-updated"
        case .aiGatewayModelAllowlistToggled: "ai-gateway-model-allowlist-toggled"
        case .aiGatewayModelCatalogAlertSettingsUpdated: "ai-gateway-model-catalog-alert-settings-updated"
        case .aiGatewayPolicyOverrideUpdated: "ai-gateway-policy-override-updated"
        case .aiGatewayPrivateModelCreated: "ai-gateway-private-model-created"
        case .aiGatewayPrivateModelDeleted: "ai-gateway-private-model-deleted"
        case .aiGatewayPrivateModelUpdated: "ai-gateway-private-model-updated"
        case .aiGatewayPrivateProviderCreated: "ai-gateway-private-provider-created"
        case .aiGatewayPrivateProviderDeleted: "ai-gateway-private-provider-deleted"
        case .aiGatewayPrivateProviderUpdated: "ai-gateway-private-provider-updated"
        case .aiGatewayPromptTrainingOptOutToggled: "ai-gateway-prompt-training-opt-out-toggled"
        case .aiGatewayProviderAllowlistProvidersUpdated: "ai-gateway-provider-allowlist-providers-updated"
        case .aiGatewayProviderAllowlistToggled: "ai-gateway-provider-allowlist-toggled"
        case .aiGatewayRouterArchived: "ai-gateway-router-archived"
        case .aiGatewayRouterCreated: "ai-gateway-router-created"
        case .aiGatewayRouterDeleted: "ai-gateway-router-deleted"
        case .aiGatewayRouterRestored: "ai-gateway-router-restored"
        case .aiGatewayRouterUpdated: "ai-gateway-router-updated"
        case .aiGatewayRuleCreated: "ai-gateway-rule-created"
        case .aiGatewayRuleDeleted: "ai-gateway-rule-deleted"
        case .aiGatewayRuleUpdated: "ai-gateway-rule-updated"
        case .aiGatewayScopeBudgetUpdated: "ai-gateway-scope-budget-updated"
        case .aiGatewaySystemCredentialFallbackOptOutToggled: "ai-gateway-system-credential-fallback-opt-out-toggled"
        case .aiGatewayTranscriptsDefaultDisabled: "ai-gateway-transcripts-default-disabled"
        case .aiGatewayTranscriptsDefaultEnabled: "ai-gateway-transcripts-default-enabled"
        case .aiGatewayTranscriptsDisabled: "ai-gateway-transcripts-disabled"
        case .aiGatewayTranscriptsEnabled: "ai-gateway-transcripts-enabled"
        case .aiGatewayTranscriptsRetentionUpdated: "ai-gateway-transcripts-retention-updated"
        case .aiGatewayVirtualModelConfigArchived: "ai-gateway-virtual-model-config-archived"
        case .aiGatewayVirtualModelConfigCreated: "ai-gateway-virtual-model-config-created"
        case .aiGatewayVirtualModelConfigDeleted: "ai-gateway-virtual-model-config-deleted"
        case .aiGatewayVirtualModelConfigRestored: "ai-gateway-virtual-model-config-restored"
        case .aiGatewayVirtualModelConfigUpdated: "ai-gateway-virtual-model-config-updated"
        case .aiGatewayZeroDataRetentionToggled: "ai-gateway-zero-data-retention-toggled"
        case .aiOmniagent: "ai-omniagent"
        case .aiSecurityReview: "ai-security-review"
        case .aiVerification: "ai-verification"
        case .alertGroupAcknowledged: "alert-group-acknowledged"
        case .alertGroupDetected: "alert-group-detected"
        case .alertGroupInvestigationCompleted: "alert-group-investigation-completed"
        case .alertGroupInvestigationRequested: "alert-group-investigation-requested"
        case .alertGroupMuteUpdated: "alert-group-mute-updated"
        case .alertGroupMuted: "alert-group-muted"
        case .alertGroupPublished: "alert-group-published"
        case .alertGroupUnacknowledged: "alert-group-unacknowledged"
        case .alertGroupUnmuted: "alert-group-unmuted"
        case .alertInvestigationProjectAllowlistUpdated: "alert-investigation-project-allowlist-updated"
        case .alertInvestigationSeverityScopeUpdated: "alert-investigation-severity-scope-updated"
        case .alertResolved: "alert-resolved"
        case .alertRuleCreated: "alert-rule-created"
        case .alertRuleDeleted: "alert-rule-deleted"
        case .alertRuleUpdated: "alert-rule-updated"
        case .alias: "alias"
        case .aliasChown: "alias-chown"
        case .aliasDelete: "alias-delete"
        case .aliasInviteCreated: "alias-invite-created"
        case .aliasInviteJoined: "alias-invite-joined"
        case .aliasInviteRevoked: "alias-invite-revoked"
        case .aliasProtectionBypassCreated: "alias-protection-bypass-created"
        case .aliasProtectionBypassException: "alias-protection-bypass-exception"
        case .aliasProtectionBypassRegenerated: "alias-protection-bypass-regenerated"
        case .aliasProtectionBypassRevoked: "alias-protection-bypass-revoked"
        case .aliasSystem: "alias-system"
        case .aliasUserScopedAccessDenied: "alias-user-scoped-access-denied"
        case .aliasUserScopedAccessGranted: "alias-user-scoped-access-granted"
        case .aliasUserScopedAccessRequested: "alias-user-scoped-access-requested"
        case .aliasUserScopedAccessRevoked: "alias-user-scoped-access-revoked"
        case .aliasesAssigned: "aliases-assigned"
        case .apiKeyUpdated: "api-key-updated"
        case .attackModeDisabled: "attack-mode-disabled"
        case .attackModeEnabled: "attack-mode-enabled"
        case .auditLogExportDownloaded: "audit-log-export-downloaded"
        case .auditLogExportRequested: "audit-log-export-requested"
        case .authorizationSessionCreated: "authorization-session-created"
        case .authorizationSessionRevoked: "authorization-session-revoked"
        case .authorizeGitDeployment: "authorize-git-deployment"
        case .autoExposeSystemEnvs: "auto-expose-system-envs"
        case .automationApprovalChanged: "automation-approval-changed"
        case .avatar: "avatar"
        case .billingSettingsUpdated: "billing-settings-updated"
        case .bulkRedirectsSettingsUpdated: "bulk-redirects-settings-updated"
        case .bulkRedirectsVersionPromoted: "bulk-redirects-version-promoted"
        case .bulkRedirectsVersionRestored: "bulk-redirects-version-restored"
        case .cert: "cert"
        case .certAutorenew: "cert-autorenew"
        case .certChown: "cert-chown"
        case .certClone: "cert-clone"
        case .certDelete: "cert-delete"
        case .certRenew: "cert-renew"
        case .certReplace: "cert-replace"
        case .certSystemCreate: "cert-system-create"
        case .codeOwnersAssumeOwners: "code-owners-assume-owners"
        case .codeOwnersConfigUpdated: "code-owners-config-updated"
        case .complianceDocumentDownloaded: "compliance-document-downloaded"
        case .complianceDocumentPreviewed: "compliance-document-previewed"
        case .complianceDocumentsBulkDownloaded: "compliance-documents-bulk-downloaded"
        case .concurrentBuildsUpdate: "concurrent-builds-update"
        case .connectApproveConnectorRequest: "connect-approve-connector-request"
        case .connectAttachProject: "connect-attach-project"
        case .connectBitbucket: "connect-bitbucket"
        case .connectBitbucketApp: "connect-bitbucket-app"
        case .connectBrandingUpdated: "connect-branding-updated"
        case .connectCancelMcpEventSubscription: "connect-cancel-mcp-event-subscription"
        case .connectConfigurationCreated: "connect-configuration-created"
        case .connectConfigurationDeleted: "connect-configuration-deleted"
        case .connectConfigurationLinkUpdated: "connect-configuration-link-updated"
        case .connectConfigurationLinked: "connect-configuration-linked"
        case .connectConfigurationUnlinked: "connect-configuration-unlinked"
        case .connectConfigurationUpdated: "connect-configuration-updated"
        case .connectCreateConnector: "connect-create-connector"
        case .connectCreateMcpEventSubscription: "connect-create-mcp-event-subscription"
        case .connectDeleteConnector: "connect-delete-connector"
        case .connectDeleteConnectorRequest: "connect-delete-connector-request"
        case .connectDeleteInstallation: "connect-delete-installation"
        case .connectDetachProject: "connect-detach-project"
        case .connectGithub: "connect-github"
        case .connectGithubCustomHost: "connect-github-custom-host"
        case .connectGithubLimited: "connect-github-limited"
        case .connectGitlab: "connect-gitlab"
        case .connectGitlabApp: "connect-gitlab-app"
        case .connectImportTokens: "connect-import-tokens"
        case .connectProvisionConnectorRequest: "connect-provision-connector-request"
        case .connectRejectConnectorRequest: "connect-reject-connector-request"
        case .connectRevokeAllTokens: "connect-revoke-all-tokens"
        case .connectSubmitConnectorRequest: "connect-submit-connector-request"
        case .connectUpdateConnector: "connect-update-connector"
        case .connectUpdateConnectorRequest: "connect-update-connector-request"
        case .connectUpdateTriggerDestinations: "connect-update-trigger-destinations"
        case .connectUpsertInstallation: "connect-upsert-installation"
        case .connectWithdrawConnectorRequest: "connect-withdraw-connector-request"
        case .customAlertCreated: "custom-alert-created"
        case .customAlertDeleted: "custom-alert-deleted"
        case .customAlertUpdated: "custom-alert-updated"
        case .customEnvironmentsSettingsUpdated: "custom-environments-settings-updated"
        case .customMetricMetadataDeleted: "custom-metric-metadata-deleted"
        case .customMetricMetadataUpdated: "custom-metric-metadata-updated"
        case .customSuffixClear: "custom-suffix-clear"
        case .customSuffixDisable: "custom-suffix-disable"
        case .customSuffixEnable: "custom-suffix-enable"
        case .customSuffixPending: "custom-suffix-pending"
        case .customSuffixReady: "custom-suffix-ready"
        case .defaultPasswordProtection: "default-password-protection"
        case .defaultSsoProtection: "default-sso-protection"
        case .deployHookCreated: "deploy-hook-created"
        case .deployHookDeduped: "deploy-hook-deduped"
        case .deployHookDeleted: "deploy-hook-deleted"
        case .deployHookProcessed: "deploy-hook-processed"
        case .deployment: "deployment"
        case .deploymentCheckCreated: "deployment-check-created"
        case .deploymentCheckDeleted: "deployment-check-deleted"
        case .deploymentCheckUpdated: "deployment-check-updated"
        case .deploymentChown: "deployment-chown"
        case .deploymentCreationBlocked: "deployment-creation-blocked"
        case .deploymentDelete: "deployment-delete"
        case .deploymentPolicyBlocked: "deployment-policy-blocked"
        case .deploymentProtectionAccessRequests: "deployment-protection-access-requests"
        case .deploymentUndeleted: "deployment-undeleted"
        case .disabledIntegrationInstallationRemoved: "disabled-integration-installation-removed"
        case .disconnectBitbucketApp: "disconnect-bitbucket-app"
        case .disconnectEntire: "disconnect-entire"
        case .disconnectEntireInstallation: "disconnect-entire-installation"
        case .disconnectGithub: "disconnect-github"
        case .disconnectGithubCustomHost: "disconnect-github-custom-host"
        case .disconnectGithubLimited: "disconnect-github-limited"
        case .disconnectGitlabApp: "disconnect-gitlab-app"
        case .dnsAdd: "dns-add"
        case .dnsDelete: "dns-delete"
        case .dnsRecordInternal: "dns-record-internal"
        case .dnsUpdate: "dns-update"
        case .dnsZonefileImport: "dns-zonefile-import"
        case .domain: "domain"
        case .domainBuy: "domain-buy"
        case .domainCdn: "domain-cdn"
        case .domainChown: "domain-chown"
        case .domainCustomNsChange: "domain-custom-ns-change"
        case .domainDelegated: "domain-delegated"
        case .domainDelete: "domain-delete"
        case .domainEchChange: "domain-ech-change"
        case .domainMoveIn: "domain-move-in"
        case .domainMoveOut: "domain-move-out"
        case .domainMoveOutRequestSent: "domain-move-out-request-sent"
        case .domainRenewChange: "domain-renew-change"
        case .domainServiceTypeUpdated: "domain-service-type-updated"
        case .domainTransferIn: "domain-transfer-in"
        case .domainTransferInCanceled: "domain-transfer-in-canceled"
        case .domainTransferInCompleted: "domain-transfer-in-completed"
        case .domainZoneChange: "domain-zone-change"
        case .domainZoneChangeInternal: "domain-zone-change-internal"
        case .drainCreated: "drain-created"
        case .drainDeleted: "drain-deleted"
        case .drainDisabled: "drain-disabled"
        case .drainEnabled: "drain-enabled"
        case .drainUpdated: "drain-updated"
        case .driveCreated: "drive-created"
        case .driveDeleted: "drive-deleted"
        case .driveSnapshotCreated: "drive-snapshot-created"
        case .driveSnapshotDeleted: "drive-snapshot-deleted"
        case .edgeCacheDangerouslyDeleteBySrcImages: "edge-cache-dangerously-delete-by-src-images"
        case .edgeCacheDangerouslyDeleteByTags: "edge-cache-dangerously-delete-by-tags"
        case .edgeCacheDangerouslyDeleteImmutableStatic: "edge-cache-dangerously-delete-immutable-static"
        case .edgeCacheInvalidateBySrcImages: "edge-cache-invalidate-by-src-images"
        case .edgeCacheInvalidateByTags: "edge-cache-invalidate-by-tags"
        case .edgeCachePurgeAll: "edge-cache-purge-all"
        case .edgeCacheRollbackPurge: "edge-cache-rollback-purge"
        case .edgeConfigBackupRestored: "edge-config-backup-restored"
        case .edgeConfigCreated: "edge-config-created"
        case .edgeConfigDeleted: "edge-config-deleted"
        case .edgeConfigItemsUpdated: "edge-config-items-updated"
        case .edgeConfigSchemaDeleted: "edge-config-schema-deleted"
        case .edgeConfigSchemaUpdated: "edge-config-schema-updated"
        case .edgeConfigTokenCreated: "edge-config-token-created"
        case .edgeConfigTokenDeleted: "edge-config-token-deleted"
        case .edgeConfigTransferIn: "edge-config-transfer-in"
        case .edgeConfigTransferOut: "edge-config-transfer-out"
        case .edgeConfigUpdated: "edge-config-updated"
        case .email: "email"
        case .emailNotificationRuleRemoved: "email-notification-rule-removed"
        case .emailNotificationRuleUpdated: "email-notification-rule-updated"
        case .emuMemberRemovedUnverifiedDomain: "emu-member-removed-unverified-domain"
        case .enforceDisjunctiveProductionSecrets: "enforce-disjunctive-production-secrets"
        case .enforceSensitiveEnvironmentVariables: "enforce-sensitive-environment-variables"
        case .envVariableAdd: "env-variable-add"
        case .envVariableDelete: "env-variable-delete"
        case .envVariableEdit: "env-variable-edit"
        case .envVariableMasked: "env-variable-masked"
        case .envVariableRead: "env-variable-read"
        case .envVariableReadCliDev: "env-variable-read:cli:dev"
        case .envVariableReadCliEnvAdd: "env-variable-read:cli:env:add"
        case .envVariableReadCliEnvLs: "env-variable-read:cli:env:ls"
        case .envVariableReadCliEnvPull: "env-variable-read:cli:env:pull"
        case .envVariableReadCliEnvRm: "env-variable-read:cli:env:rm"
        case .envVariableReadCliPull: "env-variable-read:cli:pull"
        case .envVariableReadUnknownSource: "env-variable-read:unknown-source"
        case .envVariableReadV0EnvPull: "env-variable-read:v0:env:pull"
        case .envVariableRotated: "env-variable-rotated"
        case .experimentCreated: "experiment-created"
        case .experimentDeleted: "experiment-deleted"
        case .experimentTransitioned: "experiment-transitioned"
        case .experimentUpdated: "experiment-updated"
        case .firewallBypassCreated: "firewall-bypass-created"
        case .firewallBypassDeleted: "firewall-bypass-deleted"
        case .firewallConditionalBypassCreated: "firewall-conditional-bypass-created"
        case .firewallConditionalBypassDeleted: "firewall-conditional-bypass-deleted"
        case .firewallConditionalBypassUpdated: "firewall-conditional-bypass-updated"
        case .firewallConfigModified: "firewall-config-modified"
        case .firewallConfigPromoted: "firewall-config-promoted"
        case .firewallConfigRemoved: "firewall-config-removed"
        case .firewallManagedRulegroupUpdated: "firewall-managed-rulegroup-updated"
        case .firewallManagedRulesetUpdated: "firewall-managed-ruleset-updated"
        case .flag: "flag"
        case .flagArchived: "flag-archived"
        case .flagCreated: "flag-created"
        case .flagDeleted: "flag-deleted"
        case .flagUnarchived: "flag-unarchived"
        case .flagUpdated: "flag-updated"
        case .flagsConnectionCreated: "flags-connection-created"
        case .flagsConnectionDeleted: "flags-connection-deleted"
        case .flagsExplorerSubscription: "flags-explorer-subscription"
        case .flagsLayerCreated: "flags-layer-created"
        case .flagsLayerDeleted: "flags-layer-deleted"
        case .flagsLayerUpdated: "flags-layer-updated"
        case .flagsOverridesSigned: "flags-overrides-signed"
        case .flagsSdkKey: "flags-sdk-key"
        case .flagsSdkKeyAdded: "flags-sdk-key-added"
        case .flagsSdkKeyDeleted: "flags-sdk-key-deleted"
        case .flagsSdkKeyRead: "flags-sdk-key-read"
        case .flagsSegment: "flags-segment"
        case .flagsSettings: "flags-settings"
        case .flagsTransferred: "flags-transferred"
        case .flatRateCdnAutoUpgradeConsent: "flat-rate-cdn-auto-upgrade-consent"
        case .flatRateCdnMigrationOptOut: "flat-rate-cdn-migration-opt-out"
        case .gitIntegrationRepoPush: "git-integration-repo-push"
        case .gitRepositoryClaimUpdated: "git-repository-claim-updated"
        case .gitAccountIntegrationLinkAdded: "git_account_integration_link_added"
        case .globalConfigBackupRestored: "global-config-backup-restored"
        case .globalConfigCreated: "global-config-created"
        case .globalConfigDeleted: "global-config-deleted"
        case .globalConfigItemsUpdated: "global-config-items-updated"
        case .globalConfigSchemaDeleted: "global-config-schema-deleted"
        case .globalConfigSchemaUpdated: "global-config-schema-updated"
        case .globalConfigTokenCreated: "global-config-token-created"
        case .globalConfigTokenDeleted: "global-config-token-deleted"
        case .globalConfigTransferIn: "global-config-transfer-in"
        case .globalConfigTransferOut: "global-config-transfer-out"
        case .globalConfigUpdated: "global-config-updated"
        case .instantRollbackCreated: "instant-rollback-created"
        case .integrationAccessTokenSettingsUpdated: "integration-access-token-settings-updated"
        case .integrationConfigurationCredentialRevoked: "integration-configuration-credential-revoked"
        case .integrationConfigurationCredentialRotated: "integration-configuration-credential-rotated"
        case .integrationConfigurationOwnerChanged: "integration-configuration-owner-changed"
        case .integrationConfigurationScopeChangeConfirmed: "integration-configuration-scope-change-confirmed"
        case .integrationConfigurationTransferInSuccess: "integration-configuration-transfer-in-success"
        case .integrationConfigurationTransferOutSuccess: "integration-configuration-transfer-out-success"
        case .integrationConfigurationsDisabled: "integration-configurations-disabled"
        case .integrationInstallationBillingPlanUpdated: "integration-installation-billing-plan-updated"
        case .integrationInstallationCompleted: "integration-installation-completed"
        case .integrationInstallationPermissionUpdated: "integration-installation-permission-updated"
        case .integrationInstallationRemoved: "integration-installation-removed"
        case .integrationPreviousSecretRevoked: "integration-previous-secret-revoked"
        case .integrationResourceRedisCommandExecuted: "integration-resource-redis-command-executed"
        case .integrationResourceSqlQueryExecuted: "integration-resource-sql-query-executed"
        case .integrationResourceTokenMinted: "integration-resource-token-minted"
        case .integrationResourceTokenRotationPolicyUpdated: "integration-resource-token-rotation-policy-updated"
        case .integrationResourceTokenSigningKeyActivated: "integration-resource-token-signing-key-activated"
        case .integrationResourceTokenSigningKeyRotated: "integration-resource-token-signing-key-rotated"
        case .integrationScopeChanged: "integration-scope-changed"
        case .integrationSecretRotated: "integration-secret-rotated"
        case .invoiceModified: "invoice-modified"
        case .invoiceRefunded: "invoice-refunded"
        case .invoiceReissued: "invoice-reissued"
        case .kmsIssuerCreated: "kms-issuer-created"
        case .kmsIssuerDeleted: "kms-issuer-deleted"
        case .kmsIssuerKeyActivated: "kms-issuer-key-activated"
        case .kmsIssuerKeyCreated: "kms-issuer-key-created"
        case .kmsIssuerKeyRevoked: "kms-issuer-key-revoked"
        case .kmsIssuerKeyRotated: "kms-issuer-key-rotated"
        case .kmsIssuerPolicyCreated: "kms-issuer-policy-created"
        case .kmsIssuerPolicyDeleted: "kms-issuer-policy-deleted"
        case .kmsIssuerPolicyUpdated: "kms-issuer-policy-updated"
        case .kmsIssuerUpdated: "kms-issuer-updated"
        case .logDrainCreated: "log-drain-created"
        case .logDrainDeleted: "log-drain-deleted"
        case .logDrainDisabled: "log-drain-disabled"
        case .logDrainEnabled: "log-drain-enabled"
        case .login: "login"
        case .loginConnectionLinked: "login-connection-linked"
        case .loginConnectionUnlinked: "login-connection-unlinked"
        case .managedProjectConfigUpdated: "managed-project-config-updated"
        case .managedProjectRequestTokenCreated: "managed-project-request-token-created"
        case .manualDeploymentPromotionCreated: "manual-deployment-promotion-created"
        case .marketplaceAutoCardCollectionUpdated: "marketplace-auto-card-collection-updated"
        case .marketplaceBillingCollectionUpdated: "marketplace-billing-collection-updated"
        case .marketplaceFlexCommitOptIn: "marketplace-flex-commit-opt-in"
        case .marketplaceIntegrationAllowlistUpdated: "marketplace-integration-allowlist-updated"
        case .messageboardChannelCreated: "messageboard-channel-created"
        case .messageboardChannelUpdated: "messageboard-channel-updated"
        case .messageboardCreated: "messageboard-created"
        case .messageboardDeleted: "messageboard-deleted"
        case .messageboardGrantCreated: "messageboard-grant-created"
        case .messageboardGrantRevoked: "messageboard-grant-revoked"
        case .messageboardGrantUpdated: "messageboard-grant-updated"
        case .messageboardPrivateChannelCreated: "messageboard-private-channel-created"
        case .messageboardPrivateChannelUpdated: "messageboard-private-channel-updated"
        case .messageboardPrivateCreated: "messageboard-private-created"
        case .messageboardPrivateDeleted: "messageboard-private-deleted"
        case .messageboardPrivateGrantCreated: "messageboard-private-grant-created"
        case .messageboardPrivateGrantRevoked: "messageboard-private-grant-revoked"
        case .messageboardPrivateGrantUpdated: "messageboard-private-grant-updated"
        case .messageboardPrivateProjectGranted: "messageboard-private-project-granted"
        case .messageboardPrivateProjectRevoked: "messageboard-private-project-revoked"
        case .messageboardPrivateRestored: "messageboard-private-restored"
        case .messageboardPrivateSyncCreated: "messageboard-private-sync-created"
        case .messageboardPrivateSyncRemoved: "messageboard-private-sync-removed"
        case .messageboardPrivateUpdated: "messageboard-private-updated"
        case .messageboardProjectChannelCreated: "messageboard-project-channel-created"
        case .messageboardProjectCreated: "messageboard-project-created"
        case .messageboardProjectGranted: "messageboard-project-granted"
        case .messageboardProjectPrivateChannelCreated: "messageboard-project-private-channel-created"
        case .messageboardProjectRevoked: "messageboard-project-revoked"
        case .messageboardRestored: "messageboard-restored"
        case .messageboardSchemaRegistered: "messageboard-schema-registered"
        case .messageboardSyncCreated: "messageboard-sync-created"
        case .messageboardSyncRemoved: "messageboard-sync-removed"
        case .messageboardUpdated: "messageboard-updated"
        case .messageboardVisibilityUpdated: "messageboard-visibility-updated"
        case .microfrontendGroupAdded: "microfrontend-group-added"
        case .microfrontendGroupDeleted: "microfrontend-group-deleted"
        case .microfrontendGroupUpdated: "microfrontend-group-updated"
        case .microfrontendProjectAddedToGroup: "microfrontend-project-added-to-group"
        case .microfrontendProjectRemovedFromGroup: "microfrontend-project-removed-from-group"
        case .microfrontendProjectUpdated: "microfrontend-project-updated"
        case .monitoringAlertUpdated: "monitoring-alert-updated"
        case .monitoringDisabled: "monitoring-disabled"
        case .monitoringEnabled: "monitoring-enabled"
        case .oauthAppConnectionCreated: "oauth-app-connection-created"
        case .oauthAppConnectionRemoved: "oauth-app-connection-removed"
        case .oauthAppConnectionUpdated: "oauth-app-connection-updated"
        case .oauthAppCreated: "oauth-app-created"
        case .oauthAppDeleted: "oauth-app-deleted"
        case .oauthAppSecretDeleted: "oauth-app-secret-deleted"
        case .oauthAppSecretGenerated: "oauth-app-secret-generated"
        case .oauthAppTokenCreated: "oauth-app-token-created"
        case .oauthAppUpdated: "oauth-app-updated"
        case .observabilityDisabled: "observability-disabled"
        case .observabilityEnabled: "observability-enabled"
        case .observabilityPlusProjectDisabled: "observability-plus-project-disabled"
        case .observabilityPlusProjectEnabled: "observability-plus-project-enabled"
        case .oidcPolicyCreated: "oidc-policy-created"
        case .oidcPolicyDeleted: "oidc-policy-deleted"
        case .oidcPolicyUpdated: "oidc-policy-updated"
        case .oidcPolicyUsedToObtainAppToken: "oidc-policy-used-to-obtain-app-token"
        case .orgFirewallConfigModified: "org-firewall-config-modified"
        case .orgFirewallConfigPromoted: "org-firewall-config-promoted"
        case .organizationAdminGrant: "organization-admin-grant"
        case .organizationAdminInviteRevoked: "organization-admin-invite-revoked"
        case .organizationAdminRemoved: "organization-admin-removed"
        case .organizationAvatarUpdate: "organization-avatar-update"
        case .organizationCreate: "organization-create"
        case .organizationDelete: "organization-delete"
        case .organizationDomainVerificationCreated: "organization-domain-verification-created"
        case .organizationDomainVerificationDeleted: "organization-domain-verification-deleted"
        case .organizationDomainVerificationVerified: "organization-domain-verification-verified"
        case .organizationDsyncActivate: "organization-dsync-activate"
        case .organizationDsyncDelete: "organization-dsync-delete"
        case .organizationDsyncGroupDelete: "organization-dsync-group-delete"
        case .organizationDsyncGroupUpsert: "organization-dsync-group-upsert"
        case .organizationDsyncSyncStart: "organization-dsync-sync-start"
        case .organizationEmuDomainsMerged: "organization-emu-domains-merged"
        case .organizationEmuTeamUpdated: "organization-emu-team-updated"
        case .organizationEmuUpdated: "organization-emu-updated"
        case .organizationMfaUpdated: "organization-mfa-updated"
        case .organizationNameUpdate: "organization-name-update"
        case .organizationSlugUpdate: "organization-slug-update"
        case .organizationSsoAdopted: "organization-sso-adopted"
        case .organizationSsoDeleted: "organization-sso-deleted"
        case .organizationSsoEnforced: "organization-sso-enforced"
        case .organizationSsoNewTeamsUpdate: "organization-sso-new-teams-update"
        case .organizationTeamAdd: "organization-team-add"
        case .organizationTeamCreate: "organization-team-create"
        case .organizationTeamDelete: "organization-team-delete"
        case .organizationTeamDsyncUpdate: "organization-team-dsync-update"
        case .organizationTeamSsoUpdate: "organization-team-sso-update"
        case .organizationUpdateAccountFlowDismissed: "organization-update-account-flow-dismissed"
        case .organizationUpdateAccountFlowTriggered: "organization-update-account-flow-triggered"
        case .ownerBlocked: "owner-blocked"
        case .ownerSoftBlocked: "owner-soft-blocked"
        case .ownerSoftUnblocked: "owner-soft-unblocked"
        case .ownerUnblocked: "owner-unblocked"
        case .pageIntegrityConfigUpdated: "page-integrity-config-updated"
        case .pageIntegrityHeaderApproved: "page-integrity-header-approved"
        case .pageIntegrityHeaderRejected: "page-integrity-header-rejected"
        case .pageIntegrityInventoryCleared: "page-integrity-inventory-cleared"
        case .pageIntegrityResourceApproved: "page-integrity-resource-approved"
        case .pageIntegrityResourceDeleted: "page-integrity-resource-deleted"
        case .pageIntegrityResourceRejected: "page-integrity-resource-rejected"
        case .pageIntegrityScriptApprovalRuleCreated: "page-integrity-script-approval-rule-created"
        case .pageIntegrityScriptApprovalRuleDeleted: "page-integrity-script-approval-rule-deleted"
        case .passkeyCreated: "passkey-created"
        case .passkeyDeleted: "passkey-deleted"
        case .passkeyUpdated: "passkey-updated"
        case .passportAccessGranted: "passport-access-granted"
        case .passwordProtectionDisabled: "password-protection-disabled"
        case .passwordProtectionEnabled: "password-protection-enabled"
        case .paymentMethodAdded: "payment-method-added"
        case .paymentMethodDefaultUpdated: "payment-method-default-updated"
        case .paymentMethodRemoved: "payment-method-removed"
        case .perimeterCreated: "perimeter-created"
        case .perimeterDeleted: "perimeter-deleted"
        case .perimeterRenamed: "perimeter-renamed"
        case .perimeterRolledBack: "perimeter-rolled-back"
        case .perimeterUpdated: "perimeter-updated"
        case .plan: "plan"
        case .planCancelationScheduled: "plan-cancelation-scheduled"
        case .planCancelationUnscheduled: "plan-cancelation-unscheduled"
        case .previewDeploymentSuffixDisabled: "preview-deployment-suffix-disabled"
        case .previewDeploymentSuffixEnabled: "preview-deployment-suffix-enabled"
        case .previewDeploymentSuffixUpdate: "preview-deployment-suffix-update"
        case .privatelinkEndpointCreated: "privatelink-endpoint-created"
        case .privatelinkEndpointDeleted: "privatelink-endpoint-deleted"
        case .privatelinkEndpointReconciled: "privatelink-endpoint-reconciled"
        case .privatelinkEndpointUpdated: "privatelink-endpoint-updated"
        case .productPaused: "product-paused"
        case .productResumed: "product-resumed"
        case .productionBranchUpdated: "production-branch-updated"
        case .projectAddAlias: "project-add-alias"
        case .projectAddRedirect: "project-add-redirect"
        case .projectAffectedProjectsDeploymentsUpdated: "project-affected-projects-deployments-updated"
        case .projectAliasConfiguredChange: "project-alias-configured-change"
        case .projectAnalyticsDisabled: "project-analytics-disabled"
        case .projectAnalyticsEnabled: "project-analytics-enabled"
        case .projectAutoAssignCustomProductionDomainsUpdated: "project-auto-assign-custom-production-domains-updated"
        case .projectAutomationBypass: "project-automation-bypass"
        case .projectAvatarDarkModeUpdate: "project-avatar-dark-mode-update"
        case .projectAvatarUpdate: "project-avatar-update"
        case .projectBuildCommandUpdated: "project-build-command-updated"
        case .projectBuildLogsAndSourceProtectionUpdated: "project-build-logs-and-source-protection-updated"
        case .projectBuildMachineArchitectureUpdated: "project-build-machine-architecture-updated"
        case .projectBuildMachineUpdated: "project-build-machine-updated"
        case .projectCardWidgetPreferenceUpdated: "project-card-widget-preference-updated"
        case .projectClientCertDelete: "project-client-cert-delete"
        case .projectClientCertUpload: "project-client-cert-upload"
        case .projectConnectConfigurations: "project-connect-configurations"
        case .projectConsolidatedGitCommitStatusUpdated: "project-consolidated-git-commit-status-updated"
        case .projectCreated: "project-created"
        case .projectCronJobsToggled: "project-cron-jobs-toggled"
        case .projectCustomEnvironmentCreated: "project-custom-environment-created"
        case .projectCustomEnvironmentDeleted: "project-custom-environment-deleted"
        case .projectCustomEnvironmentSchedulesDefaultUpdated: "project-custom-environment-schedules-default-updated"
        case .projectCustomEnvironmentUpdated: "project-custom-environment-updated"
        case .projectCustomerSuccessCodeVisibilityUpdated: "project-customer-success-code-visibility-updated"
        case .projectDelete: "project-delete"
        case .projectDeploymentPolicyUpdated: "project-deployment-policy-updated"
        case .projectDeploymentRetentionUpdated: "project-deployment-retention-updated"
        case .projectDirectoryListing: "project-directory-listing"
        case .projectDomainDeleted: "project-domain-deleted"
        case .projectDomainMoved: "project-domain-moved"
        case .projectDomainUnverified: "project-domain-unverified"
        case .projectDomainUpdated: "project-domain-updated"
        case .projectDomainVerified: "project-domain-verified"
        case .projectElasticConcurrencyUpdated: "project-elastic-concurrency-updated"
        case .projectExpirationLocked: "project-expiration-locked"
        case .projectExpirationReached: "project-expiration-reached"
        case .projectExpirationRemoved: "project-expiration-removed"
        case .projectExpirationScheduled: "project-expiration-scheduled"
        case .projectExpirationUnlocked: "project-expiration-unlocked"
        case .projectExternalRewriteCachingUpdated: "project-external-rewrite-caching-updated"
        case .projectFrameworkUpdated: "project-framework-updated"
        case .projectFunctionCpuMemory: "project-function-cpu-memory"
        case .projectFunctionFailover: "project-function-failover"
        case .projectFunctionMaxDuration: "project-function-max-duration"
        case .projectFunctionRegions: "project-function-regions"
        case .projectFunctionsBetaUpdated: "project-functions-beta-updated"
        case .projectFunctionsFluidDisabled: "project-functions-fluid-disabled"
        case .projectFunctionsFluidEnabled: "project-functions-fluid-enabled"
        case .projectGitCommitCommentsToggled: "project-git-commit-comments-toggled"
        case .projectGitCommitStatusToggled: "project-git-commit-status-toggled"
        case .projectGitCreateDeploymentsToggled: "project-git-create-deployments-toggled"
        case .projectGitCredentialAttestationCreated: "project-git-credential-attestation-created"
        case .projectGitCredentialAttestationDeleted: "project-git-credential-attestation-deleted"
        case .projectGitCredentialBoundCreated: "project-git-credential-bound-created"
        case .projectGitCredentialBoundDeleted: "project-git-credential-bound-deleted"
        case .projectGitCredentialBoundUpdated: "project-git-credential-bound-updated"
        case .projectGitCredentialGrantAttestationRevoked: "project-git-credential-grant-attestation-revoked"
        case .projectGitCredentialGrantAttested: "project-git-credential-grant-attested"
        case .projectGitCredentialGrantCreated: "project-git-credential-grant-created"
        case .projectGitCredentialGrantDeleted: "project-git-credential-grant-deleted"
        case .projectGitCredentialGrantUpdated: "project-git-credential-grant-updated"
        case .projectGitCredentialTokenMinted: "project-git-credential-token-minted"
        case .projectGitForkProtectionUpdated: "project-git-fork-protection-updated"
        case .projectGitLfsToggled: "project-git-lfs-toggled"
        case .projectGitPrCommentsToggled: "project-git-pr-comments-toggled"
        case .projectGitRepositoryConnected: "project-git-repository-connected"
        case .projectGitRepositoryDisconnected: "project-git-repository-disconnected"
        case .projectGitRepositoryDispatchEventsToggled: "project-git-repository-dispatch-events-toggled"
        case .projectGitRequireVerifiedCommitsToggled: "project-git-require-verified-commits-toggled"
        case .projectIgnoredBuildStepUpdated: "project-ignored-build-step-updated"
        case .projectInstallCommandUpdated: "project-install-command-updated"
        case .projectMemberAdded: "project-member-added"
        case .projectMemberInvited: "project-member-invited"
        case .projectMemberRemoved: "project-member-removed"
        case .projectMemberRemovedBatch: "project-member-removed-batch"
        case .projectMemberUpdated: "project-member-updated"
        case .projectMoveInSuccess: "project-move-in-success"
        case .projectMoveOutFailed: "project-move-out-failed"
        case .projectMoveOutStarted: "project-move-out-started"
        case .projectMoveOutSuccess: "project-move-out-success"
        case .projectName: "project-name"
        case .projectNodeVersionUpdated: "project-node-version-updated"
        case .projectOidcIssuerModeUpdated: "project-oidc-issuer-mode-updated"
        case .projectOidcTokenCreated: "project-oidc-token-created"
        case .projectOptionsAllowlist: "project-options-allowlist"
        case .projectOutputDirectoryUpdated: "project-output-directory-updated"
        case .projectPassportUpdated: "project-passport-updated"
        case .projectPasswordProtection: "project-password-protection"
        case .projectPaused: "project-paused"
        case .projectPerimetersUpdated: "project-perimeters-updated"
        case .projectPreviewDeploymentSuffix: "project-preview-deployment-suffix"
        case .projectPreviewEnvironmentBranchTrackingUpdated: "project-preview-environment-branch-tracking-updated"
        case .projectPrioritizeProductionBuildsUpdated: "project-prioritize-production-builds-updated"
        case .projectProgramEnrollmentChanged: "project-program-enrollment-changed"
        case .projectProtectedSourcemapsUpdated: "project-protected-sourcemaps-updated"
        case .projectRemoveVercelRequestHeadersUpdated: "project-remove-vercel-request-headers-updated"
        case .projectRollbackDescriptionUpdated: "project-rollback-description-updated"
        case .projectRollingReleaseAborted: "project-rolling-release-aborted"
        case .projectRollingReleaseApproved: "project-rolling-release-approved"
        case .projectRollingReleaseCompleted: "project-rolling-release-completed"
        case .projectRollingReleaseConfigured: "project-rolling-release-configured"
        case .projectRollingReleaseContinued: "project-rolling-release-continued"
        case .projectRollingReleaseDisabled: "project-rolling-release-disabled"
        case .projectRollingReleaseEnabled: "project-rolling-release-enabled"
        case .projectRollingReleasePaused: "project-rolling-release-paused"
        case .projectRollingReleaseStarted: "project-rolling-release-started"
        case .projectRollingReleaseTimer: "project-rolling-release-timer"
        case .projectRootDirectoryUpdated: "project-root-directory-updated"
        case .projectRoutesVersionPromoted: "project-routes-version-promoted"
        case .projectRoutesVersionRestored: "project-routes-version-restored"
        case .projectSandboxConfigUpdated: "project-sandbox-config-updated"
        case .projectSandboxUrlProtectionUpdated: "project-sandbox-url-protection-updated"
        case .projectSkewProtectionAllowedDomainsUpdated: "project-skew-protection-allowed-domains-updated"
        case .projectSkewProtectionMaxAgeUpdated: "project-skew-protection-max-age-updated"
        case .projectSkewProtectionThresholdUpdated: "project-skew-protection-threshold-updated"
        case .projectSourceFilesOutsideRootDirectoryUpdated: "project-source-files-outside-root-directory-updated"
        case .projectSpeedInsightsDisabled: "project-speed-insights-disabled"
        case .projectSpeedInsightsEnabled: "project-speed-insights-enabled"
        case .projectSpeedInsightsFreeDataStarted: "project-speed-insights-free-data-started"
        case .projectSsoProtection: "project-sso-protection"
        case .projectStaticIpsUpdated: "project-static-ips-updated"
        case .projectTransferRequestAccepted: "project-transfer-request-accepted"
        case .projectTransferRequestCanceled: "project-transfer-request-canceled"
        case .projectTransferRequestCreated: "project-transfer-request-created"
        case .projectTransferRequestRejected: "project-transfer-request-rejected"
        case .projectTransferRequestRejectedByDestination: "project-transfer-request-rejected-by-destination"
        case .projectTrustedIps: "project-trusted-ips"
        case .projectTrustedSources: "project-trusted-sources"
        case .projectUnpaused: "project-unpaused"
        case .projectWebAnalyticsDisabled: "project-web-analytics-disabled"
        case .projectWebAnalyticsEnabled: "project-web-analytics-enabled"
        case .protectedGitScopeAdded: "protected-git-scope-added"
        case .protectedGitScopeRemoved: "protected-git-scope-removed"
        case .repositoryCiEnvVariableCreate: "repository-ci-env-variable-create"
        case .repositoryCiEnvVariableDelete: "repository-ci-env-variable-delete"
        case .repositoryCiEnvVariableUpdate: "repository-ci-env-variable-update"
        case .runtimeCachePurgeAll: "runtime-cache-purge-all"
        case .samlConnectionCreated: "saml-connection-created"
        case .samlConnectionDeleted: "saml-connection-deleted"
        case .samlIdpMaterialDeleted: "saml-idp-material-deleted"
        case .samlIdpMaterialPendingSet: "saml-idp-material-pending-set"
        case .samlIdpMaterialSet: "saml-idp-material-set"
        case .samlIdpMaterialSystemDeleted: "saml-idp-material-system-deleted"
        case .samlIdpMaterialSystemSet: "saml-idp-material-system-set"
        case .samlLoginProviderChanged: "saml-login-provider-changed"
        case .sandboxAiGatewayCredentialsConfigured: "sandbox-ai-gateway-credentials-configured"
        case .sandboxAliasAssigned: "sandbox-alias-assigned"
        case .sandboxAliasDelete: "sandbox-alias-delete"
        case .sandboxDriveCreated: "sandbox-drive-created"
        case .sandboxDriveDeleted: "sandbox-drive-deleted"
        case .sandboxDriveSnapshotCreated: "sandbox-drive-snapshot-created"
        case .sandboxDriveSnapshotDeleted: "sandbox-drive-snapshot-deleted"
        case .sandboxExpiryNotificationLeadTimeUpdated: "sandbox-expiry-notification-lead-time-updated"
        case .sandboxNpmCredentialsConfigured: "sandbox-npm-credentials-configured"
        case .sandboxProcessesUpdated: "sandbox-processes-updated"
        case .sandboxSignedCommitIdentityConfigured: "sandbox-signed-commit-identity-configured"
        case .sandboxSnapshotRegionsUpdated: "sandbox-snapshot-regions-updated"
        case .scale: "scale"
        case .scaleAuto: "scale-auto"
        case .scheduleCreated: "schedule-created"
        case .scheduleDeleted: "schedule-deleted"
        case .scheduleDisabled: "schedule-disabled"
        case .scheduleEnabled: "schedule-enabled"
        case .scheduleInvoked: "schedule-invoked"
        case .schedulePayloadRead: "schedule-payload-read"
        case .scheduleUpdated: "schedule-updated"
        case .secondaryEmailAdded: "secondary-email-added"
        case .secondaryEmailRemoved: "secondary-email-removed"
        case .secondaryEmailVerified: "secondary-email-verified"
        case .secretAdd: "secret-add"
        case .secretDelete: "secret-delete"
        case .secretRename: "secret-rename"
        case .securityListCreated: "security-list-created"
        case .securityListDeleted: "security-list-deleted"
        case .securityListUpdated: "security-list-updated"
        case .securityPlusUpdated: "security-plus-updated"
        case .setBio: "set-bio"
        case .setName: "set-name"
        case .setProfiles: "set-profiles"
        case .setScale: "set-scale"
        case .sharedEnvVariableCreate: "shared-env-variable-create"
        case .sharedEnvVariableDelete: "shared-env-variable-delete"
        case .sharedEnvVariableRead: "shared-env-variable-read"
        case .sharedEnvVariableRepoLink: "shared-env-variable-repo-link"
        case .sharedEnvVariableRepoUnlink: "shared-env-variable-repo-unlink"
        case .sharedEnvVariableUpdate: "shared-env-variable-update"
        case .showIpAddresses: "show-ip-addresses"
        case .signup: "signup"
        case .signupViaBitbucket: "signup-via-bitbucket"
        case .signupViaGithub: "signup-via-github"
        case .signupViaGitlab: "signup-via-gitlab"
        case .speedInsightsSettingsUpdated: "speed-insights-settings-updated"
        case .spendCreated: "spend-created"
        case .spendDeleted: "spend-deleted"
        case .spendUpdated: "spend-updated"
        case .ssoLogin: "sso-login"
        case .startupTermsAccepted: "startup-terms-accepted"
        case .storageAcceptTos: "storage-accept-tos"
        case .storageAccessTokenSet: "storage-access-token-set"
        case .storageAccessedDataBrowser: "storage-accessed-data-browser"
        case .storageConnectProject: "storage-connect-project"
        case .storageCreate: "storage-create"
        case .storageDelete: "storage-delete"
        case .storageDisconnectProject: "storage-disconnect-project"
        case .storageDisconnectProjects: "storage-disconnect-projects"
        case .storageInactiveStoreDeleted: "storage-inactive-store-deleted"
        case .storageResetCredentials: "storage-reset-credentials"
        case .storageResourceReplCommand: "storage-resource-repl-command"
        case .storageSetLocked: "storage-set-locked"
        case .storageTransferInSuccess: "storage-transfer-in-success"
        case .storageTransferOutSuccess: "storage-transfer-out-success"
        case .storageTransferRequestCreated: "storage-transfer-request-created"
        case .storageUpdate: "storage-update"
        case .storageUpdateProjectConnection: "storage-update-project-connection"
        case .storageUpgradeProjectConnectionToOidc: "storage-upgrade-project-connection-to-oidc"
        case .storageViewSecret: "storage-view-secret"
        case .strictConnectors: "strict-connectors"
        case .strictDeploymentProtectionSettings: "strict-deployment-protection-settings"
        case .strictPasswordProtectionSettings: "strict-password-protection-settings"
        case .strictShareableLinks: "strict-shareable-links"
        case .subscriptionCreated: "subscription-created"
        case .subscriptionProductAdded: "subscription-product-added"
        case .subscriptionProductRemoved: "subscription-product-removed"
        case .subscriptionUpdated: "subscription-updated"
        case .supportSessionCreated: "support-session-created"
        case .team: "team"
        case .teamAgentBillingMigrationDecisionChanged: "team-agent-billing-migration-decision-changed"
        case .teamAvatarUpdate: "team-avatar-update"
        case .teamCollaborationSettingsUpdated: "team-collaboration-settings-updated"
        case .teamDataCacheUserDisabledUpdated: "team-data-cache-user-disabled-updated"
        case .teamDefaultBuildMachineUpdated: "team-default-build-machine-updated"
        case .teamDefaultPassportUpdated: "team-default-passport-updated"
        case .teamDelete: "team-delete"
        case .teamDeploymentPolicyUpdated: "team-deployment-policy-updated"
        case .teamDeploymentStorageHighRetentionOptIn: "team-deployment-storage-high-retention-opt-in"
        case .teamDeploymentStorageRetentionOptOut: "team-deployment-storage-retention-opt-out"
        case .teamDomainVerificationCreated: "team-domain-verification-created"
        case .teamDomainVerificationDeleted: "team-domain-verification-deleted"
        case .teamDomainVerificationVerified: "team-domain-verification-verified"
        case .teamEmailDomainUpdate: "team-email-domain-update"
        case .teamEmuUpdated: "team-emu-updated"
        case .teamEndedTrial: "team-ended-trial"
        case .teamFirewallConfigModified: "team-firewall-config-modified"
        case .teamFirewallConfigPromoted: "team-firewall-config-promoted"
        case .teamGitRepositoryDispatchEventsToggled: "team-git-repository-dispatch-events-toggled"
        case .teamGitRequireVerifiedCommitsToggled: "team-git-require-verified-commits-toggled"
        case .teamInviteBulkDelete: "team-invite-bulk-delete"
        case .teamInviteCodeReset: "team-invite-code-reset"
        case .teamInviteLinkCreated: "team-invite-link-created"
        case .teamInviteLinkDeleted: "team-invite-link-deleted"
        case .teamIpBlockingRulesCreated: "team-ip-blocking-rules-created"
        case .teamIpBlockingRulesRemoved: "team-ip-blocking-rules-removed"
        case .teamMemberAdd: "team-member-add"
        case .teamMemberConfirmRequest: "team-member-confirm-request"
        case .teamMemberDeclineRequest: "team-member-decline-request"
        case .teamMemberDelete: "team-member-delete"
        case .teamMemberEntitlementAdded: "team-member-entitlement-added"
        case .teamMemberEntitlementCanceled: "team-member-entitlement-canceled"
        case .teamMemberEntitlementReactivated: "team-member-entitlement-reactivated"
        case .teamMemberEntitlementRemoved: "team-member-entitlement-removed"
        case .teamMemberJoin: "team-member-join"
        case .teamMemberLeave: "team-member-leave"
        case .teamMemberRequestAccess: "team-member-request-access"
        case .teamMemberRoleUpdate: "team-member-role-update"
        case .teamMemberSsoAuthorizationAttempt: "team-member-sso-authorization-attempt"
        case .teamMfaEnforcementUpdated: "team-mfa-enforcement-updated"
        case .teamNameUpdate: "team-name-update"
        case .teamPaidInvoice: "team-paid-invoice"
        case .teamProgramEnrollmentChanged: "team-program-enrollment-changed"
        case .teamRemoteCachingPurge: "team-remote-caching-purge"
        case .teamRemoteCachingUpdate: "team-remote-caching-update"
        case .teamRuntimeCacheUpdated: "team-runtime-cache-updated"
        case .teamSamlEnforced: "team-saml-enforced"
        case .teamSamlRoles: "team-saml-roles"
        case .teamSlugUpdate: "team-slug-update"
        case .teamTokensInvalidated: "team-tokens-invalidated"
        case .tracingConfigured: "tracing-configured"
        case .tracingDisabled: "tracing-disabled"
        case .tracingPaused: "tracing-paused"
        case .tracingResumed: "tracing-resumed"
        case .unlinkLoginConnection: "unlink-login-connection"
        case .updateAccountFlowDismissed: "update-account-flow-dismissed"
        case .updateAccountFlowTriggered: "update-account-flow-triggered"
        case .userAutoBlockConfigured: "user-auto-block-configured"
        case .userBlocked: "user-blocked"
        case .userDelete: "user-delete"
        case .userDeleteRequested: "user-delete-requested"
        case .userEmuAccountArchived: "user-emu-account-archived"
        case .userEmuAccountDeleted: "user-emu-account-deleted"
        case .userEmuAccountRecovered: "user-emu-account-recovered"
        case .userEmuAccountUpdateOptedIn: "user-emu-account-update-opted-in"
        case .userEmuAccountUpdateOptedOut: "user-emu-account-update-opted-out"
        case .userEmuRecoveryEmailSent: "user-emu-recovery-email-sent"
        case .userEmuRecoveryInitiated: "user-emu-recovery-initiated"
        case .userEmuToggled: "user-emu-toggled"
        case .userLandingPageUpdated: "user-landing-page-updated"
        case .userMfaChallengeFailed: "user-mfa-challenge-failed"
        case .userMfaChallengeInitiated: "user-mfa-challenge-initiated"
        case .userMfaChallengeVerified: "user-mfa-challenge-verified"
        case .userMfaChangeFailed: "user-mfa-change-failed"
        case .userMfaConfigurationUpdated: "user-mfa-configuration-updated"
        case .userMfaRecoveryCodeUsed: "user-mfa-recovery-code-used"
        case .userMfaRecoveryCodesRegenerated: "user-mfa-recovery-codes-regenerated"
        case .userMfaRemoved: "user-mfa-removed"
        case .userMfaSetupSkipped: "user-mfa-setup-skipped"
        case .userMfaTotpVerificationStarted: "user-mfa-totp-verification-started"
        case .userMfaTotpVerified: "user-mfa-totp-verified"
        case .userPhoneRemoved: "user-phone-removed"
        case .userPhoneUpdated: "user-phone-updated"
        case .userPrimaryEmailUpdated: "user-primary-email-updated"
        case .userProviderEmailClaimEvaluated: "user-provider-email-claim-evaluated"
        case .userSudoModeRemoved: "user-sudo-mode-removed"
        case .userTokenCreated: "user-token-created"
        case .userTokenDeleted: "user-token-deleted"
        case .userTokensDeleted: "user-tokens-deleted"
        case .userUnblocked: "user-unblocked"
        case .username: "username"
        case .v0ChatAiUsage: "v0-chat-ai-usage"
        case .v0ChatCreated: "v0-chat-created"
        case .v0ChatMessageSent: "v0-chat-message-sent"
        case .v0MigrationPaymentConfirmed: "v0-migration-payment-confirmed"
        case .v0MigrationSubscriptionCompleted: "v0-migration-subscription-completed"
        case .v0SharedPoolCreditLimitDefaultUpdated: "v0-shared-pool-credit-limit-default-updated"
        case .v0SharedPoolCreditLimitUpdated: "v0-shared-pool-credit-limit-updated"
        case .vcrImageDeleted: "vcr-image-deleted"
        case .vcrImagePulled: "vcr-image-pulled"
        case .vcrImagePushed: "vcr-image-pushed"
        case .vcrRepositoryCreated: "vcr-repository-created"
        case .vcrRepositoryDeleted: "vcr-repository-deleted"
        case .vcrRepositoryPermissionAdded: "vcr-repository-permission-added"
        case .vcrRepositoryPermissionRemoved: "vcr-repository-permission-removed"
        case .vcrRepositoryPermissionsCleared: "vcr-repository-permissions-cleared"
        case .vcrRepositoryVisibilityChanged: "vcr-repository-visibility-changed"
        case .vercelAgentElevatedPermissionsApproved: "vercel-agent-elevated-permissions-approved"
        case .vercelAgentElevatedPermissionsClosed: "vercel-agent-elevated-permissions-closed"
        case .vercelAgentElevatedPermissionsDenied: "vercel-agent-elevated-permissions-denied"
        case .vercelAgentElevatedPermissionsRequested: "vercel-agent-elevated-permissions-requested"
        case .vercelAgentSecurityFindingClosed: "vercel-agent-security-finding-closed"
        case .vercelAgentSecurityFindingCreated: "vercel-agent-security-finding-created"
        case .vercelAgentSecurityFindingDismissed: "vercel-agent-security-finding-dismissed"
        case .vercelAgentSecurityFindingFixApplied: "vercel-agent-security-finding-fix-applied"
        case .vercelAgentSecurityFindingReopened: "vercel-agent-security-finding-reopened"
        case .vercelAgentSecurityFindingResolved: "vercel-agent-security-finding-resolved"
        case .vercelAgentSecurityReviewPolicyDeleted: "vercel-agent-security-review-policy-deleted"
        case .vercelAgentSecurityReviewPolicyUpdated: "vercel-agent-security-review-policy-updated"
        case .vercelAgentSessionCreated: "vercel-agent-session-created"
        case .vercelAgentTeamTrialCreditsApplied: "vercel-agent-team-trial-credits-applied"
        case .vercelAppInstallationRequestDismissed: "vercel-app-installation-request-dismissed"
        case .vercelAppInstallationRequested: "vercel-app-installation-requested"
        case .vercelAppInstallationUpdated: "vercel-app-installation-updated"
        case .vercelAppInstalled: "vercel-app-installed"
        case .vercelAppTokensRevoked: "vercel-app-tokens-revoked"
        case .vercelAppUninstalled: "vercel-app-uninstalled"
        case .vercelCiRepositoryGithubRunnersUpdated: "vercel-ci-repository-github-runners-updated"
        case .vercelCiRepositorySettingsUpdated: "vercel-ci-repository-settings-updated"
        case .vercelCiRunApproved: "vercel-ci-run-approved"
        case .vercelCiRunCanceled: "vercel-ci-run-canceled"
        case .vercelCiTaskAnalysisCreated: "vercel-ci-task-analysis-created"
        case .vercelPostgresConnectionLimitChanged: "vercel-postgres-connection-limit-changed"
        case .vercelPostgresDatabaseCreated: "vercel-postgres-database-created"
        case .vercelPostgresDatabaseDeleted: "vercel-postgres-database-deleted"
        case .vercelPostgresDatabaseTokenCreated: "vercel-postgres-database-token-created"
        case .vercelPostgresPoolTierChanged: "vercel-postgres-pool-tier-changed"
        case .vercelPostgresSqlQueryExecuted: "vercel-postgres-sql-query-executed"
        case .vercelToolbar: "vercel-toolbar"
        case .vpcPeeringConnectionAccepted: "vpc-peering-connection-accepted"
        case .vpcPeeringConnectionDeleted: "vpc-peering-connection-deleted"
        case .vpcPeeringConnectionRejected: "vpc-peering-connection-rejected"
        case .vpcPeeringConnectionUpdated: "vpc-peering-connection-updated"
        case .vulnerabilityBannerDismissed: "vulnerability-banner-dismissed"
        case .webAnalyticsSummarySubscriptionUpdated: "web-analytics-summary-subscription-updated"
        case .webAnalyticsTierUpdated: "web-analytics-tier-updated"
        case .webhookCreated: "webhook-created"
        case .webhookDeleted: "webhook-deleted"
        case .webhookUpdated: "webhook-updated"
        case .workflowDeploymentKeyAccessed: "workflow-deployment-key-accessed"
        case .workflowRunReenqueued: "workflow-run-reenqueued"
        case .xaaUpdated: "xaa-updated"
        case .other(let value): value
        }
    }
}

extension Vercel.ListEventType {
    public enum Categories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case ai
        case aiGateway
        case billing
        case connect
        case deployment
        case domain
        case edge
        case envVariable
        case featureFlags
        case firewall
        case integration
        case microfrontends
        case network
        case observability
        case other
        case project
        case security
        case storage
        case team
        case v0
        case vercelApp
        case workflow
        case otherValue(String)
    }
}

extension Vercel.ListEventType {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessGroupCreated
        case accessGroupDeleted
        case accessGroupProjectUpdated
        case accessGroupUpdated
        case accessGroupUserAdded
        case accessGroupUserRemoved
        case adminAgenticProvisioningAccountUnlinked
        case adminObservabilityDisabled
        case adminPlanUpdated
        case adminPreviewDeploymentSuffixClear
        case adminProjectTransferRequestCanceled
        case adminSamlIdpMaterialDeleted
        case adminSamlIdpMaterialSet
        case adminSamlLoginProviderChanged
        case adminSamlSpSigningKeyCreated
        case adminSamlSpSigningKeyUpdated
        case adminSecondaryEmailAdded
        case adminSecondaryEmailRemoved
        case adminTeamNameUpdate
        case adminTeamSlugUpdate
        case adminUserDelete
        case adminUserPrimaryEmailUpdated
        case adminUsernameUpdated
        case agenticProvisioningAccountBlocked
        case agenticProvisioningAccountLinked
        case agenticProvisioningAccountRelinked
        case agenticProvisioningAccountUnlinked
        case agenticProvisioningCredentialsRotated
        case agenticProvisioningPlanChanged
        case agenticProvisioningTeamCreated
        case aiAgentUsageBilling
        case aiAgentUsageBillingConsent
        case aiAlertInvestigation
        case aiCodeReview
        case aiCodeReviewScope
        case aiGatewayAccessPolicyCreated
        case aiGatewayAccessPolicyDeleted
        case aiGatewayAccessPolicyMemberAdded
        case aiGatewayAccessPolicyMemberRemoved
        case aiGatewayAccessPolicyUpdated
        case aiGatewayAiTracingRetentionUpdated
        case aiGatewayApiKeyCreated
        case aiGatewayApiKeyDeleted
        case aiGatewayApiKeyQuotaUpdated
        case aiGatewayAutoReloadUpdated
        case aiGatewayAutoRouterCreated
        case aiGatewayAutoRouterDeleted
        case aiGatewayAutoRouterUpdated
        case aiGatewayBudgetDefaultUpdated
        case aiGatewayByokCredentialCreated
        case aiGatewayByokCredentialDeleted
        case aiGatewayByokCredentialUpdated
        case aiGatewayByokModelMappingsUpdated
        case aiGatewayCreditsPurchased
        case aiGatewayGuardrailsUpdated
        case aiGatewayHeadquartersUpdated
        case aiGatewayHipaaComplianceToggled
        case aiGatewayInferenceHooksConsentGiven
        case aiGatewayInferenceHooksEndpointUpdated
        case aiGatewayInferenceHooksHeadersCleared
        case aiGatewayInferenceHooksHeadersUpdated
        case aiGatewayInferenceHooksOptionChanged
        case aiGatewayInferenceHooksPreviousSigningSecretRetired
        case aiGatewayInferenceHooksRemoved
        case aiGatewayInferenceHooksSettingsUpdated
        case aiGatewayInferenceHooksSigningSecretCreated
        case aiGatewayInferenceHooksSigningSecretRotated
        case aiGatewayInferenceHooksToggled
        case aiGatewayInferenceRegionsUpdated
        case aiGatewayMemberBudgetChanges
        case aiGatewayModelAllowlistModelsUpdated
        case aiGatewayModelAllowlistToggled
        case aiGatewayModelCatalogAlertSettingsUpdated
        case aiGatewayPolicyOverrideUpdated
        case aiGatewayPrivateModelCreated
        case aiGatewayPrivateModelDeleted
        case aiGatewayPrivateModelUpdated
        case aiGatewayPrivateProviderCreated
        case aiGatewayPrivateProviderDeleted
        case aiGatewayPrivateProviderUpdated
        case aiGatewayPromptTrainingOptOutToggled
        case aiGatewayProviderAllowlistProvidersUpdated
        case aiGatewayProviderAllowlistToggled
        case aiGatewayRouterArchived
        case aiGatewayRouterCreated
        case aiGatewayRouterDeleted
        case aiGatewayRouterRestored
        case aiGatewayRouterUpdated
        case aiGatewayRuleCreated
        case aiGatewayRuleDeleted
        case aiGatewayRuleUpdated
        case aiGatewayScopeBudgetUpdated
        case aiGatewaySystemCredentialFallbackOptOutToggled
        case aiGatewayTranscriptsDefaultDisabled
        case aiGatewayTranscriptsDefaultEnabled
        case aiGatewayTranscriptsDisabled
        case aiGatewayTranscriptsEnabled
        case aiGatewayTranscriptsRetentionUpdated
        case aiGatewayVirtualModelConfigArchived
        case aiGatewayVirtualModelConfigCreated
        case aiGatewayVirtualModelConfigDeleted
        case aiGatewayVirtualModelConfigRestored
        case aiGatewayVirtualModelConfigUpdated
        case aiGatewayZeroDataRetentionToggled
        case aiOmniagent
        case aiSecurityReview
        case aiVerification
        case alertGroupAcknowledged
        case alertGroupDetected
        case alertGroupInvestigationCompleted
        case alertGroupInvestigationRequested
        case alertGroupMuteUpdated
        case alertGroupMuted
        case alertGroupPublished
        case alertGroupUnacknowledged
        case alertGroupUnmuted
        case alertInvestigationProjectAllowlistUpdated
        case alertInvestigationSeverityScopeUpdated
        case alertResolved
        case alertRuleCreated
        case alertRuleDeleted
        case alertRuleUpdated
        case alias
        case aliasChown
        case aliasDelete
        case aliasInviteCreated
        case aliasInviteJoined
        case aliasInviteRevoked
        case aliasProtectionBypassCreated
        case aliasProtectionBypassException
        case aliasProtectionBypassRegenerated
        case aliasProtectionBypassRevoked
        case aliasSystem
        case aliasUserScopedAccessDenied
        case aliasUserScopedAccessGranted
        case aliasUserScopedAccessRequested
        case aliasUserScopedAccessRevoked
        case aliasesAssigned
        case apiKeyUpdated
        case attackModeDisabled
        case attackModeEnabled
        case auditLogExportDownloaded
        case auditLogExportRequested
        case authorizationSessionCreated
        case authorizationSessionRevoked
        case authorizeGitDeployment
        case autoExposeSystemEnvs
        case automationApprovalChanged
        case avatar
        case billingSettingsUpdated
        case bulkRedirectsSettingsUpdated
        case bulkRedirectsVersionPromoted
        case bulkRedirectsVersionRestored
        case cert
        case certAutorenew
        case certChown
        case certClone
        case certDelete
        case certRenew
        case certReplace
        case certSystemCreate
        case codeOwnersAssumeOwners
        case codeOwnersConfigUpdated
        case complianceDocumentDownloaded
        case complianceDocumentPreviewed
        case complianceDocumentsBulkDownloaded
        case concurrentBuildsUpdate
        case connectApproveConnectorRequest
        case connectAttachProject
        case connectBitbucket
        case connectBitbucketApp
        case connectBrandingUpdated
        case connectCancelMcpEventSubscription
        case connectConfigurationCreated
        case connectConfigurationDeleted
        case connectConfigurationLinkUpdated
        case connectConfigurationLinked
        case connectConfigurationUnlinked
        case connectConfigurationUpdated
        case connectCreateConnector
        case connectCreateMcpEventSubscription
        case connectDeleteConnector
        case connectDeleteConnectorRequest
        case connectDeleteInstallation
        case connectDetachProject
        case connectGithub
        case connectGithubCustomHost
        case connectGithubLimited
        case connectGitlab
        case connectGitlabApp
        case connectImportTokens
        case connectProvisionConnectorRequest
        case connectRejectConnectorRequest
        case connectRevokeAllTokens
        case connectSubmitConnectorRequest
        case connectUpdateConnector
        case connectUpdateConnectorRequest
        case connectUpdateTriggerDestinations
        case connectUpsertInstallation
        case connectWithdrawConnectorRequest
        case customAlertCreated
        case customAlertDeleted
        case customAlertUpdated
        case customEnvironmentsSettingsUpdated
        case customMetricMetadataDeleted
        case customMetricMetadataUpdated
        case customSuffixClear
        case customSuffixDisable
        case customSuffixEnable
        case customSuffixPending
        case customSuffixReady
        case defaultPasswordProtection
        case defaultSsoProtection
        case deployHookCreated
        case deployHookDeduped
        case deployHookDeleted
        case deployHookProcessed
        case deployment
        case deploymentCheckCreated
        case deploymentCheckDeleted
        case deploymentCheckUpdated
        case deploymentChown
        case deploymentCreationBlocked
        case deploymentDelete
        case deploymentPolicyBlocked
        case deploymentProtectionAccessRequests
        case deploymentUndeleted
        case disabledIntegrationInstallationRemoved
        case disconnectBitbucketApp
        case disconnectEntire
        case disconnectEntireInstallation
        case disconnectGithub
        case disconnectGithubCustomHost
        case disconnectGithubLimited
        case disconnectGitlabApp
        case dnsAdd
        case dnsDelete
        case dnsRecordInternal
        case dnsUpdate
        case dnsZonefileImport
        case domain
        case domainBuy
        case domainCdn
        case domainChown
        case domainCustomNsChange
        case domainDelegated
        case domainDelete
        case domainEchChange
        case domainMoveIn
        case domainMoveOut
        case domainMoveOutRequestSent
        case domainRenewChange
        case domainServiceTypeUpdated
        case domainTransferIn
        case domainTransferInCanceled
        case domainTransferInCompleted
        case domainZoneChange
        case domainZoneChangeInternal
        case drainCreated
        case drainDeleted
        case drainDisabled
        case drainEnabled
        case drainUpdated
        case driveCreated
        case driveDeleted
        case driveSnapshotCreated
        case driveSnapshotDeleted
        case edgeCacheDangerouslyDeleteBySrcImages
        case edgeCacheDangerouslyDeleteByTags
        case edgeCacheDangerouslyDeleteImmutableStatic
        case edgeCacheInvalidateBySrcImages
        case edgeCacheInvalidateByTags
        case edgeCachePurgeAll
        case edgeCacheRollbackPurge
        case edgeConfigBackupRestored
        case edgeConfigCreated
        case edgeConfigDeleted
        case edgeConfigItemsUpdated
        case edgeConfigSchemaDeleted
        case edgeConfigSchemaUpdated
        case edgeConfigTokenCreated
        case edgeConfigTokenDeleted
        case edgeConfigTransferIn
        case edgeConfigTransferOut
        case edgeConfigUpdated
        case email
        case emailNotificationRuleRemoved
        case emailNotificationRuleUpdated
        case emuMemberRemovedUnverifiedDomain
        case enforceDisjunctiveProductionSecrets
        case enforceSensitiveEnvironmentVariables
        case envVariableAdd
        case envVariableDelete
        case envVariableEdit
        case envVariableMasked
        case envVariableRead
        case envVariableReadCliDev
        case envVariableReadCliEnvAdd
        case envVariableReadCliEnvLs
        case envVariableReadCliEnvPull
        case envVariableReadCliEnvRm
        case envVariableReadCliPull
        case envVariableReadUnknownSource
        case envVariableReadV0EnvPull
        case envVariableRotated
        case experimentCreated
        case experimentDeleted
        case experimentTransitioned
        case experimentUpdated
        case firewallBypassCreated
        case firewallBypassDeleted
        case firewallConditionalBypassCreated
        case firewallConditionalBypassDeleted
        case firewallConditionalBypassUpdated
        case firewallConfigModified
        case firewallConfigPromoted
        case firewallConfigRemoved
        case firewallManagedRulegroupUpdated
        case firewallManagedRulesetUpdated
        case flag
        case flagArchived
        case flagCreated
        case flagDeleted
        case flagUnarchived
        case flagUpdated
        case flagsConnectionCreated
        case flagsConnectionDeleted
        case flagsExplorerSubscription
        case flagsLayerCreated
        case flagsLayerDeleted
        case flagsLayerUpdated
        case flagsOverridesSigned
        case flagsSdkKey
        case flagsSdkKeyAdded
        case flagsSdkKeyDeleted
        case flagsSdkKeyRead
        case flagsSegment
        case flagsSettings
        case flagsTransferred
        case flatRateCdnAutoUpgradeConsent
        case flatRateCdnMigrationOptOut
        case gitIntegrationRepoPush
        case gitRepositoryClaimUpdated
        case gitAccountIntegrationLinkAdded
        case globalConfigBackupRestored
        case globalConfigCreated
        case globalConfigDeleted
        case globalConfigItemsUpdated
        case globalConfigSchemaDeleted
        case globalConfigSchemaUpdated
        case globalConfigTokenCreated
        case globalConfigTokenDeleted
        case globalConfigTransferIn
        case globalConfigTransferOut
        case globalConfigUpdated
        case instantRollbackCreated
        case integrationAccessTokenSettingsUpdated
        case integrationConfigurationCredentialRevoked
        case integrationConfigurationCredentialRotated
        case integrationConfigurationOwnerChanged
        case integrationConfigurationScopeChangeConfirmed
        case integrationConfigurationTransferInSuccess
        case integrationConfigurationTransferOutSuccess
        case integrationConfigurationsDisabled
        case integrationInstallationBillingPlanUpdated
        case integrationInstallationCompleted
        case integrationInstallationPermissionUpdated
        case integrationInstallationRemoved
        case integrationPreviousSecretRevoked
        case integrationResourceRedisCommandExecuted
        case integrationResourceSqlQueryExecuted
        case integrationResourceTokenMinted
        case integrationResourceTokenRotationPolicyUpdated
        case integrationResourceTokenSigningKeyActivated
        case integrationResourceTokenSigningKeyRotated
        case integrationScopeChanged
        case integrationSecretRotated
        case invoiceModified
        case invoiceRefunded
        case invoiceReissued
        case kmsIssuerCreated
        case kmsIssuerDeleted
        case kmsIssuerKeyActivated
        case kmsIssuerKeyCreated
        case kmsIssuerKeyRevoked
        case kmsIssuerKeyRotated
        case kmsIssuerPolicyCreated
        case kmsIssuerPolicyDeleted
        case kmsIssuerPolicyUpdated
        case kmsIssuerUpdated
        case logDrainCreated
        case logDrainDeleted
        case logDrainDisabled
        case logDrainEnabled
        case login
        case loginConnectionLinked
        case loginConnectionUnlinked
        case managedProjectConfigUpdated
        case managedProjectRequestTokenCreated
        case manualDeploymentPromotionCreated
        case marketplaceAutoCardCollectionUpdated
        case marketplaceBillingCollectionUpdated
        case marketplaceFlexCommitOptIn
        case marketplaceIntegrationAllowlistUpdated
        case messageboardChannelCreated
        case messageboardChannelUpdated
        case messageboardCreated
        case messageboardDeleted
        case messageboardGrantCreated
        case messageboardGrantRevoked
        case messageboardGrantUpdated
        case messageboardPrivateChannelCreated
        case messageboardPrivateChannelUpdated
        case messageboardPrivateCreated
        case messageboardPrivateDeleted
        case messageboardPrivateGrantCreated
        case messageboardPrivateGrantRevoked
        case messageboardPrivateGrantUpdated
        case messageboardPrivateProjectGranted
        case messageboardPrivateProjectRevoked
        case messageboardPrivateRestored
        case messageboardPrivateSyncCreated
        case messageboardPrivateSyncRemoved
        case messageboardPrivateUpdated
        case messageboardProjectChannelCreated
        case messageboardProjectCreated
        case messageboardProjectGranted
        case messageboardProjectPrivateChannelCreated
        case messageboardProjectRevoked
        case messageboardRestored
        case messageboardSchemaRegistered
        case messageboardSyncCreated
        case messageboardSyncRemoved
        case messageboardUpdated
        case messageboardVisibilityUpdated
        case microfrontendGroupAdded
        case microfrontendGroupDeleted
        case microfrontendGroupUpdated
        case microfrontendProjectAddedToGroup
        case microfrontendProjectRemovedFromGroup
        case microfrontendProjectUpdated
        case monitoringAlertUpdated
        case monitoringDisabled
        case monitoringEnabled
        case oauthAppConnectionCreated
        case oauthAppConnectionRemoved
        case oauthAppConnectionUpdated
        case oauthAppCreated
        case oauthAppDeleted
        case oauthAppSecretDeleted
        case oauthAppSecretGenerated
        case oauthAppTokenCreated
        case oauthAppUpdated
        case observabilityDisabled
        case observabilityEnabled
        case observabilityPlusProjectDisabled
        case observabilityPlusProjectEnabled
        case oidcPolicyCreated
        case oidcPolicyDeleted
        case oidcPolicyUpdated
        case oidcPolicyUsedToObtainAppToken
        case orgFirewallConfigModified
        case orgFirewallConfigPromoted
        case organizationAdminGrant
        case organizationAdminInviteRevoked
        case organizationAdminRemoved
        case organizationAvatarUpdate
        case organizationCreate
        case organizationDelete
        case organizationDomainVerificationCreated
        case organizationDomainVerificationDeleted
        case organizationDomainVerificationVerified
        case organizationDsyncActivate
        case organizationDsyncDelete
        case organizationDsyncGroupDelete
        case organizationDsyncGroupUpsert
        case organizationDsyncSyncStart
        case organizationEmuDomainsMerged
        case organizationEmuTeamUpdated
        case organizationEmuUpdated
        case organizationMfaUpdated
        case organizationNameUpdate
        case organizationSlugUpdate
        case organizationSsoAdopted
        case organizationSsoDeleted
        case organizationSsoEnforced
        case organizationSsoNewTeamsUpdate
        case organizationTeamAdd
        case organizationTeamCreate
        case organizationTeamDelete
        case organizationTeamDsyncUpdate
        case organizationTeamSsoUpdate
        case organizationUpdateAccountFlowDismissed
        case organizationUpdateAccountFlowTriggered
        case ownerBlocked
        case ownerSoftBlocked
        case ownerSoftUnblocked
        case ownerUnblocked
        case pageIntegrityConfigUpdated
        case pageIntegrityHeaderApproved
        case pageIntegrityHeaderRejected
        case pageIntegrityInventoryCleared
        case pageIntegrityResourceApproved
        case pageIntegrityResourceDeleted
        case pageIntegrityResourceRejected
        case pageIntegrityScriptApprovalRuleCreated
        case pageIntegrityScriptApprovalRuleDeleted
        case passkeyCreated
        case passkeyDeleted
        case passkeyUpdated
        case passportAccessGranted
        case passwordProtectionDisabled
        case passwordProtectionEnabled
        case paymentMethodAdded
        case paymentMethodDefaultUpdated
        case paymentMethodRemoved
        case perimeterCreated
        case perimeterDeleted
        case perimeterRenamed
        case perimeterRolledBack
        case perimeterUpdated
        case plan
        case planCancelationScheduled
        case planCancelationUnscheduled
        case previewDeploymentSuffixDisabled
        case previewDeploymentSuffixEnabled
        case previewDeploymentSuffixUpdate
        case privatelinkEndpointCreated
        case privatelinkEndpointDeleted
        case privatelinkEndpointReconciled
        case privatelinkEndpointUpdated
        case productPaused
        case productResumed
        case productionBranchUpdated
        case projectAddAlias
        case projectAddRedirect
        case projectAffectedProjectsDeploymentsUpdated
        case projectAliasConfiguredChange
        case projectAnalyticsDisabled
        case projectAnalyticsEnabled
        case projectAutoAssignCustomProductionDomainsUpdated
        case projectAutomationBypass
        case projectAvatarDarkModeUpdate
        case projectAvatarUpdate
        case projectBuildCommandUpdated
        case projectBuildLogsAndSourceProtectionUpdated
        case projectBuildMachineArchitectureUpdated
        case projectBuildMachineUpdated
        case projectCardWidgetPreferenceUpdated
        case projectClientCertDelete
        case projectClientCertUpload
        case projectConnectConfigurations
        case projectConsolidatedGitCommitStatusUpdated
        case projectCreated
        case projectCronJobsToggled
        case projectCustomEnvironmentCreated
        case projectCustomEnvironmentDeleted
        case projectCustomEnvironmentSchedulesDefaultUpdated
        case projectCustomEnvironmentUpdated
        case projectCustomerSuccessCodeVisibilityUpdated
        case projectDelete
        case projectDeploymentPolicyUpdated
        case projectDeploymentRetentionUpdated
        case projectDirectoryListing
        case projectDomainDeleted
        case projectDomainMoved
        case projectDomainUnverified
        case projectDomainUpdated
        case projectDomainVerified
        case projectElasticConcurrencyUpdated
        case projectExpirationLocked
        case projectExpirationReached
        case projectExpirationRemoved
        case projectExpirationScheduled
        case projectExpirationUnlocked
        case projectExternalRewriteCachingUpdated
        case projectFrameworkUpdated
        case projectFunctionCpuMemory
        case projectFunctionFailover
        case projectFunctionMaxDuration
        case projectFunctionRegions
        case projectFunctionsBetaUpdated
        case projectFunctionsFluidDisabled
        case projectFunctionsFluidEnabled
        case projectGitCommitCommentsToggled
        case projectGitCommitStatusToggled
        case projectGitCreateDeploymentsToggled
        case projectGitCredentialAttestationCreated
        case projectGitCredentialAttestationDeleted
        case projectGitCredentialBoundCreated
        case projectGitCredentialBoundDeleted
        case projectGitCredentialBoundUpdated
        case projectGitCredentialGrantAttestationRevoked
        case projectGitCredentialGrantAttested
        case projectGitCredentialGrantCreated
        case projectGitCredentialGrantDeleted
        case projectGitCredentialGrantUpdated
        case projectGitCredentialTokenMinted
        case projectGitForkProtectionUpdated
        case projectGitLfsToggled
        case projectGitPrCommentsToggled
        case projectGitRepositoryConnected
        case projectGitRepositoryDisconnected
        case projectGitRepositoryDispatchEventsToggled
        case projectGitRequireVerifiedCommitsToggled
        case projectIgnoredBuildStepUpdated
        case projectInstallCommandUpdated
        case projectMemberAdded
        case projectMemberInvited
        case projectMemberRemoved
        case projectMemberRemovedBatch
        case projectMemberUpdated
        case projectMoveInSuccess
        case projectMoveOutFailed
        case projectMoveOutStarted
        case projectMoveOutSuccess
        case projectName
        case projectNodeVersionUpdated
        case projectOidcIssuerModeUpdated
        case projectOidcTokenCreated
        case projectOptionsAllowlist
        case projectOutputDirectoryUpdated
        case projectPassportUpdated
        case projectPasswordProtection
        case projectPaused
        case projectPerimetersUpdated
        case projectPreviewDeploymentSuffix
        case projectPreviewEnvironmentBranchTrackingUpdated
        case projectPrioritizeProductionBuildsUpdated
        case projectProgramEnrollmentChanged
        case projectProtectedSourcemapsUpdated
        case projectRemoveVercelRequestHeadersUpdated
        case projectRollbackDescriptionUpdated
        case projectRollingReleaseAborted
        case projectRollingReleaseApproved
        case projectRollingReleaseCompleted
        case projectRollingReleaseConfigured
        case projectRollingReleaseContinued
        case projectRollingReleaseDisabled
        case projectRollingReleaseEnabled
        case projectRollingReleasePaused
        case projectRollingReleaseStarted
        case projectRollingReleaseTimer
        case projectRootDirectoryUpdated
        case projectRoutesVersionPromoted
        case projectRoutesVersionRestored
        case projectSandboxConfigUpdated
        case projectSandboxUrlProtectionUpdated
        case projectSkewProtectionAllowedDomainsUpdated
        case projectSkewProtectionMaxAgeUpdated
        case projectSkewProtectionThresholdUpdated
        case projectSourceFilesOutsideRootDirectoryUpdated
        case projectSpeedInsightsDisabled
        case projectSpeedInsightsEnabled
        case projectSpeedInsightsFreeDataStarted
        case projectSsoProtection
        case projectStaticIpsUpdated
        case projectTransferRequestAccepted
        case projectTransferRequestCanceled
        case projectTransferRequestCreated
        case projectTransferRequestRejected
        case projectTransferRequestRejectedByDestination
        case projectTrustedIps
        case projectTrustedSources
        case projectUnpaused
        case projectWebAnalyticsDisabled
        case projectWebAnalyticsEnabled
        case protectedGitScopeAdded
        case protectedGitScopeRemoved
        case repositoryCiEnvVariableCreate
        case repositoryCiEnvVariableDelete
        case repositoryCiEnvVariableUpdate
        case runtimeCachePurgeAll
        case samlConnectionCreated
        case samlConnectionDeleted
        case samlIdpMaterialDeleted
        case samlIdpMaterialPendingSet
        case samlIdpMaterialSet
        case samlIdpMaterialSystemDeleted
        case samlIdpMaterialSystemSet
        case samlLoginProviderChanged
        case sandboxAiGatewayCredentialsConfigured
        case sandboxAliasAssigned
        case sandboxAliasDelete
        case sandboxDriveCreated
        case sandboxDriveDeleted
        case sandboxDriveSnapshotCreated
        case sandboxDriveSnapshotDeleted
        case sandboxExpiryNotificationLeadTimeUpdated
        case sandboxNpmCredentialsConfigured
        case sandboxProcessesUpdated
        case sandboxSignedCommitIdentityConfigured
        case sandboxSnapshotRegionsUpdated
        case scale
        case scaleAuto
        case scheduleCreated
        case scheduleDeleted
        case scheduleDisabled
        case scheduleEnabled
        case scheduleInvoked
        case schedulePayloadRead
        case scheduleUpdated
        case secondaryEmailAdded
        case secondaryEmailRemoved
        case secondaryEmailVerified
        case secretAdd
        case secretDelete
        case secretRename
        case securityListCreated
        case securityListDeleted
        case securityListUpdated
        case securityPlusUpdated
        case setBio
        case setName
        case setProfiles
        case setScale
        case sharedEnvVariableCreate
        case sharedEnvVariableDelete
        case sharedEnvVariableRead
        case sharedEnvVariableRepoLink
        case sharedEnvVariableRepoUnlink
        case sharedEnvVariableUpdate
        case showIpAddresses
        case signup
        case signupViaBitbucket
        case signupViaGithub
        case signupViaGitlab
        case speedInsightsSettingsUpdated
        case spendCreated
        case spendDeleted
        case spendUpdated
        case ssoLogin
        case startupTermsAccepted
        case storageAcceptTos
        case storageAccessTokenSet
        case storageAccessedDataBrowser
        case storageConnectProject
        case storageCreate
        case storageDelete
        case storageDisconnectProject
        case storageDisconnectProjects
        case storageInactiveStoreDeleted
        case storageResetCredentials
        case storageResourceReplCommand
        case storageSetLocked
        case storageTransferInSuccess
        case storageTransferOutSuccess
        case storageTransferRequestCreated
        case storageUpdate
        case storageUpdateProjectConnection
        case storageUpgradeProjectConnectionToOidc
        case storageViewSecret
        case strictConnectors
        case strictDeploymentProtectionSettings
        case strictPasswordProtectionSettings
        case strictShareableLinks
        case subscriptionCreated
        case subscriptionProductAdded
        case subscriptionProductRemoved
        case subscriptionUpdated
        case supportSessionCreated
        case team
        case teamAgentBillingMigrationDecisionChanged
        case teamAvatarUpdate
        case teamCollaborationSettingsUpdated
        case teamDataCacheUserDisabledUpdated
        case teamDefaultBuildMachineUpdated
        case teamDefaultPassportUpdated
        case teamDelete
        case teamDeploymentPolicyUpdated
        case teamDeploymentStorageHighRetentionOptIn
        case teamDeploymentStorageRetentionOptOut
        case teamDomainVerificationCreated
        case teamDomainVerificationDeleted
        case teamDomainVerificationVerified
        case teamEmailDomainUpdate
        case teamEmuUpdated
        case teamEndedTrial
        case teamFirewallConfigModified
        case teamFirewallConfigPromoted
        case teamGitRepositoryDispatchEventsToggled
        case teamGitRequireVerifiedCommitsToggled
        case teamInviteBulkDelete
        case teamInviteCodeReset
        case teamInviteLinkCreated
        case teamInviteLinkDeleted
        case teamIpBlockingRulesCreated
        case teamIpBlockingRulesRemoved
        case teamMemberAdd
        case teamMemberConfirmRequest
        case teamMemberDeclineRequest
        case teamMemberDelete
        case teamMemberEntitlementAdded
        case teamMemberEntitlementCanceled
        case teamMemberEntitlementReactivated
        case teamMemberEntitlementRemoved
        case teamMemberJoin
        case teamMemberLeave
        case teamMemberRequestAccess
        case teamMemberRoleUpdate
        case teamMemberSsoAuthorizationAttempt
        case teamMfaEnforcementUpdated
        case teamNameUpdate
        case teamPaidInvoice
        case teamProgramEnrollmentChanged
        case teamRemoteCachingPurge
        case teamRemoteCachingUpdate
        case teamRuntimeCacheUpdated
        case teamSamlEnforced
        case teamSamlRoles
        case teamSlugUpdate
        case teamTokensInvalidated
        case tracingConfigured
        case tracingDisabled
        case tracingPaused
        case tracingResumed
        case unlinkLoginConnection
        case updateAccountFlowDismissed
        case updateAccountFlowTriggered
        case userAutoBlockConfigured
        case userBlocked
        case userDelete
        case userDeleteRequested
        case userEmuAccountArchived
        case userEmuAccountDeleted
        case userEmuAccountRecovered
        case userEmuAccountUpdateOptedIn
        case userEmuAccountUpdateOptedOut
        case userEmuRecoveryEmailSent
        case userEmuRecoveryInitiated
        case userEmuToggled
        case userLandingPageUpdated
        case userMfaChallengeFailed
        case userMfaChallengeInitiated
        case userMfaChallengeVerified
        case userMfaChangeFailed
        case userMfaConfigurationUpdated
        case userMfaRecoveryCodeUsed
        case userMfaRecoveryCodesRegenerated
        case userMfaRemoved
        case userMfaSetupSkipped
        case userMfaTotpVerificationStarted
        case userMfaTotpVerified
        case userPhoneRemoved
        case userPhoneUpdated
        case userPrimaryEmailUpdated
        case userProviderEmailClaimEvaluated
        case userSudoModeRemoved
        case userTokenCreated
        case userTokenDeleted
        case userTokensDeleted
        case userUnblocked
        case username
        case v0ChatAiUsage
        case v0ChatCreated
        case v0ChatMessageSent
        case v0MigrationPaymentConfirmed
        case v0MigrationSubscriptionCompleted
        case v0SharedPoolCreditLimitDefaultUpdated
        case v0SharedPoolCreditLimitUpdated
        case vcrImageDeleted
        case vcrImagePulled
        case vcrImagePushed
        case vcrRepositoryCreated
        case vcrRepositoryDeleted
        case vcrRepositoryPermissionAdded
        case vcrRepositoryPermissionRemoved
        case vcrRepositoryPermissionsCleared
        case vcrRepositoryVisibilityChanged
        case vercelAgentElevatedPermissionsApproved
        case vercelAgentElevatedPermissionsClosed
        case vercelAgentElevatedPermissionsDenied
        case vercelAgentElevatedPermissionsRequested
        case vercelAgentSecurityFindingClosed
        case vercelAgentSecurityFindingCreated
        case vercelAgentSecurityFindingDismissed
        case vercelAgentSecurityFindingFixApplied
        case vercelAgentSecurityFindingReopened
        case vercelAgentSecurityFindingResolved
        case vercelAgentSecurityReviewPolicyDeleted
        case vercelAgentSecurityReviewPolicyUpdated
        case vercelAgentSessionCreated
        case vercelAgentTeamTrialCreditsApplied
        case vercelAppInstallationRequestDismissed
        case vercelAppInstallationRequested
        case vercelAppInstallationUpdated
        case vercelAppInstalled
        case vercelAppTokensRevoked
        case vercelAppUninstalled
        case vercelCiRepositoryGithubRunnersUpdated
        case vercelCiRepositorySettingsUpdated
        case vercelCiRunApproved
        case vercelCiRunCanceled
        case vercelCiTaskAnalysisCreated
        case vercelPostgresConnectionLimitChanged
        case vercelPostgresDatabaseCreated
        case vercelPostgresDatabaseDeleted
        case vercelPostgresDatabaseTokenCreated
        case vercelPostgresPoolTierChanged
        case vercelPostgresSqlQueryExecuted
        case vercelToolbar
        case vpcPeeringConnectionAccepted
        case vpcPeeringConnectionDeleted
        case vpcPeeringConnectionRejected
        case vpcPeeringConnectionUpdated
        case vulnerabilityBannerDismissed
        case webAnalyticsSummarySubscriptionUpdated
        case webAnalyticsTierUpdated
        case webhookCreated
        case webhookDeleted
        case webhookUpdated
        case workflowDeploymentKeyAccessed
        case workflowRunReenqueued
        case xaaUpdated
        case other(String)
    }
}

extension Vercel.ListEventType {
    public enum ReplacedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessGroupCreated
        case accessGroupDeleted
        case accessGroupProjectUpdated
        case accessGroupUpdated
        case accessGroupUserAdded
        case accessGroupUserRemoved
        case adminAgenticProvisioningAccountUnlinked
        case adminObservabilityDisabled
        case adminPlanUpdated
        case adminPreviewDeploymentSuffixClear
        case adminProjectTransferRequestCanceled
        case adminSamlIdpMaterialDeleted
        case adminSamlIdpMaterialSet
        case adminSamlLoginProviderChanged
        case adminSamlSpSigningKeyCreated
        case adminSamlSpSigningKeyUpdated
        case adminSecondaryEmailAdded
        case adminSecondaryEmailRemoved
        case adminTeamNameUpdate
        case adminTeamSlugUpdate
        case adminUserDelete
        case adminUserPrimaryEmailUpdated
        case adminUsernameUpdated
        case agenticProvisioningAccountBlocked
        case agenticProvisioningAccountLinked
        case agenticProvisioningAccountRelinked
        case agenticProvisioningAccountUnlinked
        case agenticProvisioningCredentialsRotated
        case agenticProvisioningPlanChanged
        case agenticProvisioningTeamCreated
        case aiAgentUsageBilling
        case aiAgentUsageBillingConsent
        case aiAlertInvestigation
        case aiCodeReview
        case aiCodeReviewScope
        case aiGatewayAccessPolicyCreated
        case aiGatewayAccessPolicyDeleted
        case aiGatewayAccessPolicyMemberAdded
        case aiGatewayAccessPolicyMemberRemoved
        case aiGatewayAccessPolicyUpdated
        case aiGatewayAiTracingRetentionUpdated
        case aiGatewayApiKeyCreated
        case aiGatewayApiKeyDeleted
        case aiGatewayApiKeyQuotaUpdated
        case aiGatewayAutoReloadUpdated
        case aiGatewayAutoRouterCreated
        case aiGatewayAutoRouterDeleted
        case aiGatewayAutoRouterUpdated
        case aiGatewayBudgetDefaultUpdated
        case aiGatewayByokCredentialCreated
        case aiGatewayByokCredentialDeleted
        case aiGatewayByokCredentialUpdated
        case aiGatewayByokModelMappingsUpdated
        case aiGatewayCreditsPurchased
        case aiGatewayGuardrailsUpdated
        case aiGatewayHeadquartersUpdated
        case aiGatewayHipaaComplianceToggled
        case aiGatewayInferenceHooksConsentGiven
        case aiGatewayInferenceHooksEndpointUpdated
        case aiGatewayInferenceHooksHeadersCleared
        case aiGatewayInferenceHooksHeadersUpdated
        case aiGatewayInferenceHooksOptionChanged
        case aiGatewayInferenceHooksPreviousSigningSecretRetired
        case aiGatewayInferenceHooksRemoved
        case aiGatewayInferenceHooksSettingsUpdated
        case aiGatewayInferenceHooksSigningSecretCreated
        case aiGatewayInferenceHooksSigningSecretRotated
        case aiGatewayInferenceHooksToggled
        case aiGatewayInferenceRegionsUpdated
        case aiGatewayMemberBudgetChanges
        case aiGatewayModelAllowlistModelsUpdated
        case aiGatewayModelAllowlistToggled
        case aiGatewayModelCatalogAlertSettingsUpdated
        case aiGatewayPolicyOverrideUpdated
        case aiGatewayPrivateModelCreated
        case aiGatewayPrivateModelDeleted
        case aiGatewayPrivateModelUpdated
        case aiGatewayPrivateProviderCreated
        case aiGatewayPrivateProviderDeleted
        case aiGatewayPrivateProviderUpdated
        case aiGatewayPromptTrainingOptOutToggled
        case aiGatewayProviderAllowlistProvidersUpdated
        case aiGatewayProviderAllowlistToggled
        case aiGatewayRouterArchived
        case aiGatewayRouterCreated
        case aiGatewayRouterDeleted
        case aiGatewayRouterRestored
        case aiGatewayRouterUpdated
        case aiGatewayRuleCreated
        case aiGatewayRuleDeleted
        case aiGatewayRuleUpdated
        case aiGatewayScopeBudgetUpdated
        case aiGatewaySystemCredentialFallbackOptOutToggled
        case aiGatewayTranscriptsDefaultDisabled
        case aiGatewayTranscriptsDefaultEnabled
        case aiGatewayTranscriptsDisabled
        case aiGatewayTranscriptsEnabled
        case aiGatewayTranscriptsRetentionUpdated
        case aiGatewayVirtualModelConfigArchived
        case aiGatewayVirtualModelConfigCreated
        case aiGatewayVirtualModelConfigDeleted
        case aiGatewayVirtualModelConfigRestored
        case aiGatewayVirtualModelConfigUpdated
        case aiGatewayZeroDataRetentionToggled
        case aiOmniagent
        case aiSecurityReview
        case aiVerification
        case alertGroupAcknowledged
        case alertGroupDetected
        case alertGroupInvestigationCompleted
        case alertGroupInvestigationRequested
        case alertGroupMuteUpdated
        case alertGroupMuted
        case alertGroupPublished
        case alertGroupUnacknowledged
        case alertGroupUnmuted
        case alertInvestigationProjectAllowlistUpdated
        case alertInvestigationSeverityScopeUpdated
        case alertResolved
        case alertRuleCreated
        case alertRuleDeleted
        case alertRuleUpdated
        case alias
        case aliasChown
        case aliasDelete
        case aliasInviteCreated
        case aliasInviteJoined
        case aliasInviteRevoked
        case aliasProtectionBypassCreated
        case aliasProtectionBypassException
        case aliasProtectionBypassRegenerated
        case aliasProtectionBypassRevoked
        case aliasSystem
        case aliasUserScopedAccessDenied
        case aliasUserScopedAccessGranted
        case aliasUserScopedAccessRequested
        case aliasUserScopedAccessRevoked
        case aliasesAssigned
        case apiKeyUpdated
        case attackModeDisabled
        case attackModeEnabled
        case auditLogExportDownloaded
        case auditLogExportRequested
        case authorizationSessionCreated
        case authorizationSessionRevoked
        case authorizeGitDeployment
        case autoExposeSystemEnvs
        case automationApprovalChanged
        case avatar
        case billingSettingsUpdated
        case bulkRedirectsSettingsUpdated
        case bulkRedirectsVersionPromoted
        case bulkRedirectsVersionRestored
        case cert
        case certAutorenew
        case certChown
        case certClone
        case certDelete
        case certRenew
        case certReplace
        case certSystemCreate
        case codeOwnersAssumeOwners
        case codeOwnersConfigUpdated
        case complianceDocumentDownloaded
        case complianceDocumentPreviewed
        case complianceDocumentsBulkDownloaded
        case concurrentBuildsUpdate
        case connectApproveConnectorRequest
        case connectAttachProject
        case connectBitbucket
        case connectBitbucketApp
        case connectBrandingUpdated
        case connectCancelMcpEventSubscription
        case connectConfigurationCreated
        case connectConfigurationDeleted
        case connectConfigurationLinkUpdated
        case connectConfigurationLinked
        case connectConfigurationUnlinked
        case connectConfigurationUpdated
        case connectCreateConnector
        case connectCreateMcpEventSubscription
        case connectDeleteConnector
        case connectDeleteConnectorRequest
        case connectDeleteInstallation
        case connectDetachProject
        case connectGithub
        case connectGithubCustomHost
        case connectGithubLimited
        case connectGitlab
        case connectGitlabApp
        case connectImportTokens
        case connectProvisionConnectorRequest
        case connectRejectConnectorRequest
        case connectRevokeAllTokens
        case connectSubmitConnectorRequest
        case connectUpdateConnector
        case connectUpdateConnectorRequest
        case connectUpdateTriggerDestinations
        case connectUpsertInstallation
        case connectWithdrawConnectorRequest
        case customAlertCreated
        case customAlertDeleted
        case customAlertUpdated
        case customEnvironmentsSettingsUpdated
        case customMetricMetadataDeleted
        case customMetricMetadataUpdated
        case customSuffixClear
        case customSuffixDisable
        case customSuffixEnable
        case customSuffixPending
        case customSuffixReady
        case defaultPasswordProtection
        case defaultSsoProtection
        case deployHookCreated
        case deployHookDeduped
        case deployHookDeleted
        case deployHookProcessed
        case deployment
        case deploymentCheckCreated
        case deploymentCheckDeleted
        case deploymentCheckUpdated
        case deploymentChown
        case deploymentCreationBlocked
        case deploymentDelete
        case deploymentPolicyBlocked
        case deploymentProtectionAccessRequests
        case deploymentUndeleted
        case disabledIntegrationInstallationRemoved
        case disconnectBitbucketApp
        case disconnectEntire
        case disconnectEntireInstallation
        case disconnectGithub
        case disconnectGithubCustomHost
        case disconnectGithubLimited
        case disconnectGitlabApp
        case dnsAdd
        case dnsDelete
        case dnsRecordInternal
        case dnsUpdate
        case dnsZonefileImport
        case domain
        case domainBuy
        case domainCdn
        case domainChown
        case domainCustomNsChange
        case domainDelegated
        case domainDelete
        case domainEchChange
        case domainMoveIn
        case domainMoveOut
        case domainMoveOutRequestSent
        case domainRenewChange
        case domainServiceTypeUpdated
        case domainTransferIn
        case domainTransferInCanceled
        case domainTransferInCompleted
        case domainZoneChange
        case domainZoneChangeInternal
        case drainCreated
        case drainDeleted
        case drainDisabled
        case drainEnabled
        case drainUpdated
        case driveCreated
        case driveDeleted
        case driveSnapshotCreated
        case driveSnapshotDeleted
        case edgeCacheDangerouslyDeleteBySrcImages
        case edgeCacheDangerouslyDeleteByTags
        case edgeCacheDangerouslyDeleteImmutableStatic
        case edgeCacheInvalidateBySrcImages
        case edgeCacheInvalidateByTags
        case edgeCachePurgeAll
        case edgeCacheRollbackPurge
        case edgeConfigBackupRestored
        case edgeConfigCreated
        case edgeConfigDeleted
        case edgeConfigItemsUpdated
        case edgeConfigSchemaDeleted
        case edgeConfigSchemaUpdated
        case edgeConfigTokenCreated
        case edgeConfigTokenDeleted
        case edgeConfigTransferIn
        case edgeConfigTransferOut
        case edgeConfigUpdated
        case email
        case emailNotificationRuleRemoved
        case emailNotificationRuleUpdated
        case emuMemberRemovedUnverifiedDomain
        case enforceDisjunctiveProductionSecrets
        case enforceSensitiveEnvironmentVariables
        case envVariableAdd
        case envVariableDelete
        case envVariableEdit
        case envVariableMasked
        case envVariableRead
        case envVariableReadCliDev
        case envVariableReadCliEnvAdd
        case envVariableReadCliEnvLs
        case envVariableReadCliEnvPull
        case envVariableReadCliEnvRm
        case envVariableReadCliPull
        case envVariableReadUnknownSource
        case envVariableReadV0EnvPull
        case envVariableRotated
        case experimentCreated
        case experimentDeleted
        case experimentTransitioned
        case experimentUpdated
        case firewallBypassCreated
        case firewallBypassDeleted
        case firewallConditionalBypassCreated
        case firewallConditionalBypassDeleted
        case firewallConditionalBypassUpdated
        case firewallConfigModified
        case firewallConfigPromoted
        case firewallConfigRemoved
        case firewallManagedRulegroupUpdated
        case firewallManagedRulesetUpdated
        case flag
        case flagArchived
        case flagCreated
        case flagDeleted
        case flagUnarchived
        case flagUpdated
        case flagsConnectionCreated
        case flagsConnectionDeleted
        case flagsExplorerSubscription
        case flagsLayerCreated
        case flagsLayerDeleted
        case flagsLayerUpdated
        case flagsOverridesSigned
        case flagsSdkKey
        case flagsSdkKeyAdded
        case flagsSdkKeyDeleted
        case flagsSdkKeyRead
        case flagsSegment
        case flagsSettings
        case flagsTransferred
        case flatRateCdnAutoUpgradeConsent
        case flatRateCdnMigrationOptOut
        case gitIntegrationRepoPush
        case gitRepositoryClaimUpdated
        case gitAccountIntegrationLinkAdded
        case globalConfigBackupRestored
        case globalConfigCreated
        case globalConfigDeleted
        case globalConfigItemsUpdated
        case globalConfigSchemaDeleted
        case globalConfigSchemaUpdated
        case globalConfigTokenCreated
        case globalConfigTokenDeleted
        case globalConfigTransferIn
        case globalConfigTransferOut
        case globalConfigUpdated
        case instantRollbackCreated
        case integrationAccessTokenSettingsUpdated
        case integrationConfigurationCredentialRevoked
        case integrationConfigurationCredentialRotated
        case integrationConfigurationOwnerChanged
        case integrationConfigurationScopeChangeConfirmed
        case integrationConfigurationTransferInSuccess
        case integrationConfigurationTransferOutSuccess
        case integrationConfigurationsDisabled
        case integrationInstallationBillingPlanUpdated
        case integrationInstallationCompleted
        case integrationInstallationPermissionUpdated
        case integrationInstallationRemoved
        case integrationPreviousSecretRevoked
        case integrationResourceRedisCommandExecuted
        case integrationResourceSqlQueryExecuted
        case integrationResourceTokenMinted
        case integrationResourceTokenRotationPolicyUpdated
        case integrationResourceTokenSigningKeyActivated
        case integrationResourceTokenSigningKeyRotated
        case integrationScopeChanged
        case integrationSecretRotated
        case invoiceModified
        case invoiceRefunded
        case invoiceReissued
        case kmsIssuerCreated
        case kmsIssuerDeleted
        case kmsIssuerKeyActivated
        case kmsIssuerKeyCreated
        case kmsIssuerKeyRevoked
        case kmsIssuerKeyRotated
        case kmsIssuerPolicyCreated
        case kmsIssuerPolicyDeleted
        case kmsIssuerPolicyUpdated
        case kmsIssuerUpdated
        case logDrainCreated
        case logDrainDeleted
        case logDrainDisabled
        case logDrainEnabled
        case login
        case loginConnectionLinked
        case loginConnectionUnlinked
        case managedProjectConfigUpdated
        case managedProjectRequestTokenCreated
        case manualDeploymentPromotionCreated
        case marketplaceAutoCardCollectionUpdated
        case marketplaceBillingCollectionUpdated
        case marketplaceFlexCommitOptIn
        case marketplaceIntegrationAllowlistUpdated
        case messageboardChannelCreated
        case messageboardChannelUpdated
        case messageboardCreated
        case messageboardDeleted
        case messageboardGrantCreated
        case messageboardGrantRevoked
        case messageboardGrantUpdated
        case messageboardPrivateChannelCreated
        case messageboardPrivateChannelUpdated
        case messageboardPrivateCreated
        case messageboardPrivateDeleted
        case messageboardPrivateGrantCreated
        case messageboardPrivateGrantRevoked
        case messageboardPrivateGrantUpdated
        case messageboardPrivateProjectGranted
        case messageboardPrivateProjectRevoked
        case messageboardPrivateRestored
        case messageboardPrivateSyncCreated
        case messageboardPrivateSyncRemoved
        case messageboardPrivateUpdated
        case messageboardProjectChannelCreated
        case messageboardProjectCreated
        case messageboardProjectGranted
        case messageboardProjectPrivateChannelCreated
        case messageboardProjectRevoked
        case messageboardRestored
        case messageboardSchemaRegistered
        case messageboardSyncCreated
        case messageboardSyncRemoved
        case messageboardUpdated
        case messageboardVisibilityUpdated
        case microfrontendGroupAdded
        case microfrontendGroupDeleted
        case microfrontendGroupUpdated
        case microfrontendProjectAddedToGroup
        case microfrontendProjectRemovedFromGroup
        case microfrontendProjectUpdated
        case monitoringAlertUpdated
        case monitoringDisabled
        case monitoringEnabled
        case oauthAppConnectionCreated
        case oauthAppConnectionRemoved
        case oauthAppConnectionUpdated
        case oauthAppCreated
        case oauthAppDeleted
        case oauthAppSecretDeleted
        case oauthAppSecretGenerated
        case oauthAppTokenCreated
        case oauthAppUpdated
        case observabilityDisabled
        case observabilityEnabled
        case observabilityPlusProjectDisabled
        case observabilityPlusProjectEnabled
        case oidcPolicyCreated
        case oidcPolicyDeleted
        case oidcPolicyUpdated
        case oidcPolicyUsedToObtainAppToken
        case orgFirewallConfigModified
        case orgFirewallConfigPromoted
        case organizationAdminGrant
        case organizationAdminInviteRevoked
        case organizationAdminRemoved
        case organizationAvatarUpdate
        case organizationCreate
        case organizationDelete
        case organizationDomainVerificationCreated
        case organizationDomainVerificationDeleted
        case organizationDomainVerificationVerified
        case organizationDsyncActivate
        case organizationDsyncDelete
        case organizationDsyncGroupDelete
        case organizationDsyncGroupUpsert
        case organizationDsyncSyncStart
        case organizationEmuDomainsMerged
        case organizationEmuTeamUpdated
        case organizationEmuUpdated
        case organizationMfaUpdated
        case organizationNameUpdate
        case organizationSlugUpdate
        case organizationSsoAdopted
        case organizationSsoDeleted
        case organizationSsoEnforced
        case organizationSsoNewTeamsUpdate
        case organizationTeamAdd
        case organizationTeamCreate
        case organizationTeamDelete
        case organizationTeamDsyncUpdate
        case organizationTeamSsoUpdate
        case organizationUpdateAccountFlowDismissed
        case organizationUpdateAccountFlowTriggered
        case ownerBlocked
        case ownerSoftBlocked
        case ownerSoftUnblocked
        case ownerUnblocked
        case pageIntegrityConfigUpdated
        case pageIntegrityHeaderApproved
        case pageIntegrityHeaderRejected
        case pageIntegrityInventoryCleared
        case pageIntegrityResourceApproved
        case pageIntegrityResourceDeleted
        case pageIntegrityResourceRejected
        case pageIntegrityScriptApprovalRuleCreated
        case pageIntegrityScriptApprovalRuleDeleted
        case passkeyCreated
        case passkeyDeleted
        case passkeyUpdated
        case passportAccessGranted
        case passwordProtectionDisabled
        case passwordProtectionEnabled
        case paymentMethodAdded
        case paymentMethodDefaultUpdated
        case paymentMethodRemoved
        case perimeterCreated
        case perimeterDeleted
        case perimeterRenamed
        case perimeterRolledBack
        case perimeterUpdated
        case plan
        case planCancelationScheduled
        case planCancelationUnscheduled
        case previewDeploymentSuffixDisabled
        case previewDeploymentSuffixEnabled
        case previewDeploymentSuffixUpdate
        case privatelinkEndpointCreated
        case privatelinkEndpointDeleted
        case privatelinkEndpointReconciled
        case privatelinkEndpointUpdated
        case productPaused
        case productResumed
        case productionBranchUpdated
        case projectAddAlias
        case projectAddRedirect
        case projectAffectedProjectsDeploymentsUpdated
        case projectAliasConfiguredChange
        case projectAnalyticsDisabled
        case projectAnalyticsEnabled
        case projectAutoAssignCustomProductionDomainsUpdated
        case projectAutomationBypass
        case projectAvatarDarkModeUpdate
        case projectAvatarUpdate
        case projectBuildCommandUpdated
        case projectBuildLogsAndSourceProtectionUpdated
        case projectBuildMachineArchitectureUpdated
        case projectBuildMachineUpdated
        case projectCardWidgetPreferenceUpdated
        case projectClientCertDelete
        case projectClientCertUpload
        case projectConnectConfigurations
        case projectConsolidatedGitCommitStatusUpdated
        case projectCreated
        case projectCronJobsToggled
        case projectCustomEnvironmentCreated
        case projectCustomEnvironmentDeleted
        case projectCustomEnvironmentSchedulesDefaultUpdated
        case projectCustomEnvironmentUpdated
        case projectCustomerSuccessCodeVisibilityUpdated
        case projectDelete
        case projectDeploymentPolicyUpdated
        case projectDeploymentRetentionUpdated
        case projectDirectoryListing
        case projectDomainDeleted
        case projectDomainMoved
        case projectDomainUnverified
        case projectDomainUpdated
        case projectDomainVerified
        case projectElasticConcurrencyUpdated
        case projectExpirationLocked
        case projectExpirationReached
        case projectExpirationRemoved
        case projectExpirationScheduled
        case projectExpirationUnlocked
        case projectExternalRewriteCachingUpdated
        case projectFrameworkUpdated
        case projectFunctionCpuMemory
        case projectFunctionFailover
        case projectFunctionMaxDuration
        case projectFunctionRegions
        case projectFunctionsBetaUpdated
        case projectFunctionsFluidDisabled
        case projectFunctionsFluidEnabled
        case projectGitCommitCommentsToggled
        case projectGitCommitStatusToggled
        case projectGitCreateDeploymentsToggled
        case projectGitCredentialAttestationCreated
        case projectGitCredentialAttestationDeleted
        case projectGitCredentialBoundCreated
        case projectGitCredentialBoundDeleted
        case projectGitCredentialBoundUpdated
        case projectGitCredentialGrantAttestationRevoked
        case projectGitCredentialGrantAttested
        case projectGitCredentialGrantCreated
        case projectGitCredentialGrantDeleted
        case projectGitCredentialGrantUpdated
        case projectGitCredentialTokenMinted
        case projectGitForkProtectionUpdated
        case projectGitLfsToggled
        case projectGitPrCommentsToggled
        case projectGitRepositoryConnected
        case projectGitRepositoryDisconnected
        case projectGitRepositoryDispatchEventsToggled
        case projectGitRequireVerifiedCommitsToggled
        case projectIgnoredBuildStepUpdated
        case projectInstallCommandUpdated
        case projectMemberAdded
        case projectMemberInvited
        case projectMemberRemoved
        case projectMemberRemovedBatch
        case projectMemberUpdated
        case projectMoveInSuccess
        case projectMoveOutFailed
        case projectMoveOutStarted
        case projectMoveOutSuccess
        case projectName
        case projectNodeVersionUpdated
        case projectOidcIssuerModeUpdated
        case projectOidcTokenCreated
        case projectOptionsAllowlist
        case projectOutputDirectoryUpdated
        case projectPassportUpdated
        case projectPasswordProtection
        case projectPaused
        case projectPerimetersUpdated
        case projectPreviewDeploymentSuffix
        case projectPreviewEnvironmentBranchTrackingUpdated
        case projectPrioritizeProductionBuildsUpdated
        case projectProgramEnrollmentChanged
        case projectProtectedSourcemapsUpdated
        case projectRemoveVercelRequestHeadersUpdated
        case projectRollbackDescriptionUpdated
        case projectRollingReleaseAborted
        case projectRollingReleaseApproved
        case projectRollingReleaseCompleted
        case projectRollingReleaseConfigured
        case projectRollingReleaseContinued
        case projectRollingReleaseDisabled
        case projectRollingReleaseEnabled
        case projectRollingReleasePaused
        case projectRollingReleaseStarted
        case projectRollingReleaseTimer
        case projectRootDirectoryUpdated
        case projectRoutesVersionPromoted
        case projectRoutesVersionRestored
        case projectSandboxConfigUpdated
        case projectSandboxUrlProtectionUpdated
        case projectSkewProtectionAllowedDomainsUpdated
        case projectSkewProtectionMaxAgeUpdated
        case projectSkewProtectionThresholdUpdated
        case projectSourceFilesOutsideRootDirectoryUpdated
        case projectSpeedInsightsDisabled
        case projectSpeedInsightsEnabled
        case projectSpeedInsightsFreeDataStarted
        case projectSsoProtection
        case projectStaticIpsUpdated
        case projectTransferRequestAccepted
        case projectTransferRequestCanceled
        case projectTransferRequestCreated
        case projectTransferRequestRejected
        case projectTransferRequestRejectedByDestination
        case projectTrustedIps
        case projectTrustedSources
        case projectUnpaused
        case projectWebAnalyticsDisabled
        case projectWebAnalyticsEnabled
        case protectedGitScopeAdded
        case protectedGitScopeRemoved
        case repositoryCiEnvVariableCreate
        case repositoryCiEnvVariableDelete
        case repositoryCiEnvVariableUpdate
        case runtimeCachePurgeAll
        case samlConnectionCreated
        case samlConnectionDeleted
        case samlIdpMaterialDeleted
        case samlIdpMaterialPendingSet
        case samlIdpMaterialSet
        case samlIdpMaterialSystemDeleted
        case samlIdpMaterialSystemSet
        case samlLoginProviderChanged
        case sandboxAiGatewayCredentialsConfigured
        case sandboxAliasAssigned
        case sandboxAliasDelete
        case sandboxDriveCreated
        case sandboxDriveDeleted
        case sandboxDriveSnapshotCreated
        case sandboxDriveSnapshotDeleted
        case sandboxExpiryNotificationLeadTimeUpdated
        case sandboxNpmCredentialsConfigured
        case sandboxProcessesUpdated
        case sandboxSignedCommitIdentityConfigured
        case sandboxSnapshotRegionsUpdated
        case scale
        case scaleAuto
        case scheduleCreated
        case scheduleDeleted
        case scheduleDisabled
        case scheduleEnabled
        case scheduleInvoked
        case schedulePayloadRead
        case scheduleUpdated
        case secondaryEmailAdded
        case secondaryEmailRemoved
        case secondaryEmailVerified
        case secretAdd
        case secretDelete
        case secretRename
        case securityListCreated
        case securityListDeleted
        case securityListUpdated
        case securityPlusUpdated
        case setBio
        case setName
        case setProfiles
        case setScale
        case sharedEnvVariableCreate
        case sharedEnvVariableDelete
        case sharedEnvVariableRead
        case sharedEnvVariableRepoLink
        case sharedEnvVariableRepoUnlink
        case sharedEnvVariableUpdate
        case showIpAddresses
        case signup
        case signupViaBitbucket
        case signupViaGithub
        case signupViaGitlab
        case speedInsightsSettingsUpdated
        case spendCreated
        case spendDeleted
        case spendUpdated
        case ssoLogin
        case startupTermsAccepted
        case storageAcceptTos
        case storageAccessTokenSet
        case storageAccessedDataBrowser
        case storageConnectProject
        case storageCreate
        case storageDelete
        case storageDisconnectProject
        case storageDisconnectProjects
        case storageInactiveStoreDeleted
        case storageResetCredentials
        case storageResourceReplCommand
        case storageSetLocked
        case storageTransferInSuccess
        case storageTransferOutSuccess
        case storageTransferRequestCreated
        case storageUpdate
        case storageUpdateProjectConnection
        case storageUpgradeProjectConnectionToOidc
        case storageViewSecret
        case strictConnectors
        case strictDeploymentProtectionSettings
        case strictPasswordProtectionSettings
        case strictShareableLinks
        case subscriptionCreated
        case subscriptionProductAdded
        case subscriptionProductRemoved
        case subscriptionUpdated
        case supportSessionCreated
        case team
        case teamAgentBillingMigrationDecisionChanged
        case teamAvatarUpdate
        case teamCollaborationSettingsUpdated
        case teamDataCacheUserDisabledUpdated
        case teamDefaultBuildMachineUpdated
        case teamDefaultPassportUpdated
        case teamDelete
        case teamDeploymentPolicyUpdated
        case teamDeploymentStorageHighRetentionOptIn
        case teamDeploymentStorageRetentionOptOut
        case teamDomainVerificationCreated
        case teamDomainVerificationDeleted
        case teamDomainVerificationVerified
        case teamEmailDomainUpdate
        case teamEmuUpdated
        case teamEndedTrial
        case teamFirewallConfigModified
        case teamFirewallConfigPromoted
        case teamGitRepositoryDispatchEventsToggled
        case teamGitRequireVerifiedCommitsToggled
        case teamInviteBulkDelete
        case teamInviteCodeReset
        case teamInviteLinkCreated
        case teamInviteLinkDeleted
        case teamIpBlockingRulesCreated
        case teamIpBlockingRulesRemoved
        case teamMemberAdd
        case teamMemberConfirmRequest
        case teamMemberDeclineRequest
        case teamMemberDelete
        case teamMemberEntitlementAdded
        case teamMemberEntitlementCanceled
        case teamMemberEntitlementReactivated
        case teamMemberEntitlementRemoved
        case teamMemberJoin
        case teamMemberLeave
        case teamMemberRequestAccess
        case teamMemberRoleUpdate
        case teamMemberSsoAuthorizationAttempt
        case teamMfaEnforcementUpdated
        case teamNameUpdate
        case teamPaidInvoice
        case teamProgramEnrollmentChanged
        case teamRemoteCachingPurge
        case teamRemoteCachingUpdate
        case teamRuntimeCacheUpdated
        case teamSamlEnforced
        case teamSamlRoles
        case teamSlugUpdate
        case teamTokensInvalidated
        case tracingConfigured
        case tracingDisabled
        case tracingPaused
        case tracingResumed
        case unlinkLoginConnection
        case updateAccountFlowDismissed
        case updateAccountFlowTriggered
        case userAutoBlockConfigured
        case userBlocked
        case userDelete
        case userDeleteRequested
        case userEmuAccountArchived
        case userEmuAccountDeleted
        case userEmuAccountRecovered
        case userEmuAccountUpdateOptedIn
        case userEmuAccountUpdateOptedOut
        case userEmuRecoveryEmailSent
        case userEmuRecoveryInitiated
        case userEmuToggled
        case userLandingPageUpdated
        case userMfaChallengeFailed
        case userMfaChallengeInitiated
        case userMfaChallengeVerified
        case userMfaChangeFailed
        case userMfaConfigurationUpdated
        case userMfaRecoveryCodeUsed
        case userMfaRecoveryCodesRegenerated
        case userMfaRemoved
        case userMfaSetupSkipped
        case userMfaTotpVerificationStarted
        case userMfaTotpVerified
        case userPhoneRemoved
        case userPhoneUpdated
        case userPrimaryEmailUpdated
        case userProviderEmailClaimEvaluated
        case userSudoModeRemoved
        case userTokenCreated
        case userTokenDeleted
        case userTokensDeleted
        case userUnblocked
        case username
        case v0ChatAiUsage
        case v0ChatCreated
        case v0ChatMessageSent
        case v0MigrationPaymentConfirmed
        case v0MigrationSubscriptionCompleted
        case v0SharedPoolCreditLimitDefaultUpdated
        case v0SharedPoolCreditLimitUpdated
        case vcrImageDeleted
        case vcrImagePulled
        case vcrImagePushed
        case vcrRepositoryCreated
        case vcrRepositoryDeleted
        case vcrRepositoryPermissionAdded
        case vcrRepositoryPermissionRemoved
        case vcrRepositoryPermissionsCleared
        case vcrRepositoryVisibilityChanged
        case vercelAgentElevatedPermissionsApproved
        case vercelAgentElevatedPermissionsClosed
        case vercelAgentElevatedPermissionsDenied
        case vercelAgentElevatedPermissionsRequested
        case vercelAgentSecurityFindingClosed
        case vercelAgentSecurityFindingCreated
        case vercelAgentSecurityFindingDismissed
        case vercelAgentSecurityFindingFixApplied
        case vercelAgentSecurityFindingReopened
        case vercelAgentSecurityFindingResolved
        case vercelAgentSecurityReviewPolicyDeleted
        case vercelAgentSecurityReviewPolicyUpdated
        case vercelAgentSessionCreated
        case vercelAgentTeamTrialCreditsApplied
        case vercelAppInstallationRequestDismissed
        case vercelAppInstallationRequested
        case vercelAppInstallationUpdated
        case vercelAppInstalled
        case vercelAppTokensRevoked
        case vercelAppUninstalled
        case vercelCiRepositoryGithubRunnersUpdated
        case vercelCiRepositorySettingsUpdated
        case vercelCiRunApproved
        case vercelCiRunCanceled
        case vercelCiTaskAnalysisCreated
        case vercelPostgresConnectionLimitChanged
        case vercelPostgresDatabaseCreated
        case vercelPostgresDatabaseDeleted
        case vercelPostgresDatabaseTokenCreated
        case vercelPostgresPoolTierChanged
        case vercelPostgresSqlQueryExecuted
        case vercelToolbar
        case vpcPeeringConnectionAccepted
        case vpcPeeringConnectionDeleted
        case vpcPeeringConnectionRejected
        case vpcPeeringConnectionUpdated
        case vulnerabilityBannerDismissed
        case webAnalyticsSummarySubscriptionUpdated
        case webAnalyticsTierUpdated
        case webhookCreated
        case webhookDeleted
        case webhookUpdated
        case workflowDeploymentKeyAccessed
        case workflowRunReenqueued
        case xaaUpdated
        case other(String)
    }
}
