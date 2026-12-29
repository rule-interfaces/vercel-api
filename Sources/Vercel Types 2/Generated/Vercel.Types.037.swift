import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        @Named("accessGroup")
        public var accessGroup: [Vercel.Permissions.AccessGroup]?
        public var agent: [Vercel.Permissions.Agent]?
        @Named("aiGatewayApiKey")
        public var aiGatewayApiKey: [Vercel.Permissions.AiGatewayApiKey]?
        @Named("aiGatewayApiKeyBypassAll")
        public var aiGatewayApiKeyBypassAll: [Vercel.Permissions.AiGatewayApiKeyBypassAll]?
        @Named("aiGatewayApiKeyOwnedBySelf")
        public var aiGatewayApiKeyOwnedBySelf: [Vercel.Permissions.AiGatewayApiKeyOwnedBySelf]?
        @Named("aiGatewayApiKeySpendAttribution")
        public var aiGatewayApiKeySpendAttribution: [Vercel.Permissions.AiGatewayApiKeySpendAttribution]?
        @Named("aiGatewayApiKeyZdrExemption")
        public var aiGatewayApiKeyZdrExemption: [Vercel.Permissions.AiGatewayApiKeyZdrExemption]?
        @Named("aiGatewayBudget")
        public var aiGatewayBudget: [Vercel.Permissions.AiGatewayBudget]?
        @Named("aiGatewayBudgetOwnedBySelf")
        public var aiGatewayBudgetOwnedBySelf: [Vercel.Permissions.AiGatewayBudgetOwnedBySelf]?
        @Named("aiGatewayByokCredentials")
        public var aiGatewayByokCredentials: [Vercel.Permissions.AiGatewayByokCredentials]?
        @Named("aiGatewayCredits")
        public var aiGatewayCredits: [Vercel.Permissions.AiGatewayCredits]?
        @Named("aiGatewayGuardrails")
        public var aiGatewayGuardrails: [Vercel.Permissions.AiGatewayGuardrails]?
        @Named("aiGatewayInferenceHooks")
        public var aiGatewayInferenceHooks: [Vercel.Permissions.AiGatewayInferenceHooks]?
        @Named("aiGatewayPrivateModels")
        public var aiGatewayPrivateModels: [Vercel.Permissions.AiGatewayPrivateModels]?
        @Named("aiGatewayRules")
        public var aiGatewayRules: [Vercel.Permissions.AiGatewayRules]?
        @Named("aiGatewaySettings")
        public var aiGatewaySettings: [Vercel.Permissions.AiGatewaySettings]?
        @Named("aiGatewayTranscripts")
        public var aiGatewayTranscripts: [Vercel.Permissions.AiGatewayTranscripts]?
        @Named("aiGatewayTranscriptsSettings")
        public var aiGatewayTranscriptsSettings: [Vercel.Permissions.AiGatewayTranscriptsSettings]?
        @Named("aiGatewayUsage")
        public var aiGatewayUsage: [Vercel.Permissions.AiGatewayUsage]?
        @Named("aiGatewayVirtualModelConfigs")
        public var aiGatewayVirtualModelConfigs: [Vercel.Permissions.AiGatewayVirtualModelConfigs]?
        @Named("aiTranscriptsFromSelf")
        public var aiTranscriptsFromSelf: [Vercel.Permissions.AiTranscriptsFromSelf]?
        @Named("aiTranscriptsFromTeam")
        public var aiTranscriptsFromTeam: [Vercel.Permissions.AiTranscriptsFromTeam]?
        @Named("alertRules")
        public var alertRules: [Vercel.Permissions.AlertRules]?
        public var alerts: [Vercel.Permissions.Alerts]?
        @Named("aliasGlobal")
        public var aliasGlobal: [Vercel.Permissions.AliasGlobal]?
        @Named("aliasProject")
        public var aliasProject: [Vercel.Permissions.AliasProject]?
        @Named("aliasProtectionBypass")
        public var aliasProtectionBypass: [Vercel.Permissions.AliasProtectionBypass]?
        public var analytics: [Vercel.Permissions.Analytics]?
        @Named("analyticsSampling")
        public var analyticsSampling: [Vercel.Permissions.AnalyticsSampling]?
        @Named("analyticsUsage")
        public var analyticsUsage: [Vercel.Permissions.AnalyticsUsage]?
        @Named("apiKey")
        public var apiKey: [Vercel.Permissions.ApiKey]?
        @Named("apiKeyAiGateway")
        public var apiKeyAiGateway: [Vercel.Permissions.ApiKeyAiGateway]?
        @Named("apiKeyOwnedBySelf")
        public var apiKeyOwnedBySelf: [Vercel.Permissions.ApiKeyOwnedBySelf]?
        @Named("auditLog")
        public var auditLog: [Vercel.Permissions.AuditLog]?
        public var automation: [Vercel.Permissions.Automation]?
        @Named("billingAddress")
        public var billingAddress: [Vercel.Permissions.BillingAddress]?
        @Named("billingInformation")
        public var billingInformation: [Vercel.Permissions.BillingInformation]?
        @Named("billingInvoice")
        public var billingInvoice: [Vercel.Permissions.BillingInvoice]?
        @Named("billingInvoiceEmailRecipient")
        public var billingInvoiceEmailRecipient: [Vercel.Permissions.BillingInvoiceEmailRecipient]?
        @Named("billingInvoiceLanguage")
        public var billingInvoiceLanguage: [Vercel.Permissions.BillingInvoiceLanguage]?
        @Named("billingPlan")
        public var billingPlan: [Vercel.Permissions.BillingPlan]?
        @Named("billingPurchaseOrder")
        public var billingPurchaseOrder: [Vercel.Permissions.BillingPurchaseOrder]?
        @Named("billingRefund")
        public var billingRefund: [Vercel.Permissions.BillingRefund]?
        @Named("billingTaxId")
        public var billingTaxId: [Vercel.Permissions.BillingTaxId]?
        public var blob: [Vercel.Permissions.Blob]?
        @Named("blobStoreTokenSet")
        public var blobStoreTokenSet: [Vercel.Permissions.BlobStoreTokenSet]?
        public var budget: [Vercel.Permissions.Budget]?
        @Named("buildMachine")
        public var buildMachine: [Vercel.Permissions.BuildMachine]?
        @Named("buildMachineDefault")
        public var buildMachineDefault: [Vercel.Permissions.BuildMachineDefault]?
        @Named("bulkRedirects")
        public var bulkRedirects: [Vercel.Permissions.BulkRedirects]?
        @Named("cacheArtifact")
        public var cacheArtifact: [Vercel.Permissions.CacheArtifact]?
        @Named("cacheArtifactUsageEvent")
        public var cacheArtifactUsageEvent: [Vercel.Permissions.CacheArtifactUsageEvent]?
        @Named("ciInvocations")
        public var ciInvocations: [Vercel.Permissions.CiInvocations]?
        @Named("ciLogs")
        public var ciLogs: [Vercel.Permissions.CiLogs]?
        @Named("ciRepository")
        public var ciRepository: [Vercel.Permissions.CiRepository]?
        @Named("codeChecks")
        public var codeChecks: [Vercel.Permissions.CodeChecks]?
        @Named("codeOwners")
        public var codeOwners: [Vercel.Permissions.CodeOwners]?
        @Named("concurrentBuilds")
        public var concurrentBuilds: [Vercel.Permissions.ConcurrentBuilds]?
        public var connect: [Vercel.Permissions.Connect]?
        @Named("connectConfiguration")
        public var connectConfiguration: [Vercel.Permissions.ConnectConfiguration]?
        @Named("connectConfigurationLink")
        public var connectConfigurationLink: [Vercel.Permissions.ConnectConfigurationLink]?
        @Named("connectLogs")
        public var connectLogs: [Vercel.Permissions.ConnectLogs]?
        @Named("connexClient")
        public var connexClient: [Vercel.Permissions.ConnexClient]?
        @Named("connexClientAccess")
        public var connexClientAccess: [Vercel.Permissions.ConnexClientAccess]?
        @Named("connexClientProject")
        public var connexClientProject: [Vercel.Permissions.ConnexClientProject]?
        @Named("connexContact")
        public var connexContact: [Vercel.Permissions.ConnexContact]?
        @Named("connexInstallation")
        public var connexInstallation: [Vercel.Permissions.ConnexInstallation]?
        @Named("connexToken")
        public var connexToken: [Vercel.Permissions.ConnexToken]?
        @Named("cursorOriginInstallation")
        public var cursorOriginInstallation: [Vercel.Permissions.CursorOriginInstallation]?
        @Named("dataCacheBillingSettings")
        public var dataCacheBillingSettings: [Vercel.Permissions.DataCacheBillingSettings]?
        @Named("dataCacheNamespace")
        public var dataCacheNamespace: [Vercel.Permissions.DataCacheNamespace]?
        @Named("defaultDeploymentProtection")
        public var defaultDeploymentProtection: [Vercel.Permissions.DefaultDeploymentProtection]?
        public var deployment: [Vercel.Permissions.Deployment]?
        @Named("deploymentBuildLogs")
        public var deploymentBuildLogs: [Vercel.Permissions.DeploymentBuildLogs]?
        @Named("deploymentCheck")
        public var deploymentCheck: [Vercel.Permissions.DeploymentCheck]?
        @Named("deploymentCheckPreview")
        public var deploymentCheckPreview: [Vercel.Permissions.DeploymentCheckPreview]?
        @Named("deploymentCheckReRunFromProductionBranch")
        public var deploymentCheckReRunFromProductionBranch: [Vercel.Permissions.DeploymentCheckReRunFromProductionBranch]?
        @Named("deploymentPolicy")
        public var deploymentPolicy: [Vercel.Permissions.DeploymentPolicy]?
        @Named("deploymentPreview")
        public var deploymentPreview: [Vercel.Permissions.DeploymentPreview]?
        @Named("deploymentPrivate")
        public var deploymentPrivate: [Vercel.Permissions.DeploymentPrivate]?
        @Named("deploymentProductionGit")
        public var deploymentProductionGit: [Vercel.Permissions.DeploymentProductionGit]?
        @Named("deploymentPromote")
        public var deploymentPromote: [Vercel.Permissions.DeploymentPromote]?
        @Named("deploymentProtectionException")
        public var deploymentProtectionException: [Vercel.Permissions.DeploymentProtectionException]?
        @Named("deploymentRollback")
        public var deploymentRollback: [Vercel.Permissions.DeploymentRollback]?
        @Named("deploymentV0")
        public var deploymentV0: [Vercel.Permissions.DeploymentV0]?
        @Named("desktopDevice")
        public var desktopDevice: [Vercel.Permissions.DesktopDevice]?
        public var domain: [Vercel.Permissions.Domain]?
        @Named("domainAcceptDelegation")
        public var domainAcceptDelegation: [Vercel.Permissions.DomainAcceptDelegation]?
        @Named("domainAuthCodes")
        public var domainAuthCodes: [Vercel.Permissions.DomainAuthCodes]?
        @Named("domainCertificate")
        public var domainCertificate: [Vercel.Permissions.DomainCertificate]?
        @Named("domainCheckConfig")
        public var domainCheckConfig: [Vercel.Permissions.DomainCheckConfig]?
        @Named("domainMove")
        public var domainMove: [Vercel.Permissions.DomainMove]?
        @Named("domainPurchase")
        public var domainPurchase: [Vercel.Permissions.DomainPurchase]?
        @Named("domainRecord")
        public var domainRecord: [Vercel.Permissions.DomainRecord]?
        @Named("domainTransferIn")
        public var domainTransferIn: [Vercel.Permissions.DomainTransferIn]?
        public var drain: [Vercel.Permissions.Drain]?
        public var drive: [Vercel.Permissions.Drive]?
        @Named("edgeCacheNamespace")
        public var edgeCacheNamespace: [Vercel.Permissions.EdgeCacheNamespace]?
        @Named("edgeConfig")
        public var edgeConfig: [Vercel.Permissions.EdgeConfig]?
        @Named("edgeConfigItem")
        public var edgeConfigItem: [Vercel.Permissions.EdgeConfigItem]?
        @Named("edgeConfigSchema")
        public var edgeConfigSchema: [Vercel.Permissions.EdgeConfigSchema]?
        @Named("edgeConfigToken")
        public var edgeConfigToken: [Vercel.Permissions.EdgeConfigToken]?
        @Named("emaSetup")
        public var emaSetup: [Vercel.Permissions.EmaSetup]?
        @Named("endpointVerification")
        public var endpointVerification: [Vercel.Permissions.EndpointVerification]?
        public var environments: [Vercel.Permissions.Environments]?
        public var event: [Vercel.Permissions.Event]?
        @Named("fileUpload")
        public var fileUpload: [Vercel.Permissions.FileUpload]?
        @Named("flagsExplorerSubscription")
        public var flagsExplorerSubscription: [Vercel.Permissions.FlagsExplorerSubscription]?
        @Named("gitCredentialGrant")
        public var gitCredentialGrant: [Vercel.Permissions.GitCredentialGrant]?
        @Named("githubUsage")
        public var githubUsage: [Vercel.Permissions.GithubUsage]?
        @Named("gitRepository")
        public var gitRepository: [Vercel.Permissions.GitRepository]?
        @Named("imageOptimizationNewPrice")
        public var imageOptimizationNewPrice: [Vercel.Permissions.ImageOptimizationNewPrice]?
        public var integration: [Vercel.Permissions.Integration]?
        @Named("integrationAccount")
        public var integrationAccount: [Vercel.Permissions.IntegrationAccount]?
        @Named("integrationConfiguration")
        public var integrationConfiguration: [Vercel.Permissions.IntegrationConfiguration]?
        @Named("integrationConfigurationProjects")
        public var integrationConfigurationProjects: [Vercel.Permissions.IntegrationConfigurationProjects]?
        @Named("integrationConfigurationRole")
        public var integrationConfigurationRole: [Vercel.Permissions.IntegrationConfigurationRole]?
        @Named("integrationConfigurationTransfer")
        public var integrationConfigurationTransfer: [Vercel.Permissions.IntegrationConfigurationTransfer]?
        @Named("integrationDeploymentAction")
        public var integrationDeploymentAction: [Vercel.Permissions.IntegrationDeploymentAction]?
        @Named("integrationEvent")
        public var integrationEvent: [Vercel.Permissions.IntegrationEvent]?
        @Named("integrationLog")
        public var integrationLog: [Vercel.Permissions.IntegrationLog]?
        @Named("integrationPullRequest")
        public var integrationPullRequest: [Vercel.Permissions.IntegrationPullRequest]?
        @Named("integrationResource")
        public var integrationResource: [Vercel.Permissions.IntegrationResource]?
        @Named("integrationResourceData")
        public var integrationResourceData: [Vercel.Permissions.IntegrationResourceData]?
        @Named("integrationResourceReplCommand")
        public var integrationResourceReplCommand: [Vercel.Permissions.IntegrationResourceReplCommand]?
        @Named("integrationResourceSecrets")
        public var integrationResourceSecrets: [Vercel.Permissions.IntegrationResourceSecrets]?
        @Named("integrationSSOSession")
        public var integrationSsoSession: [Vercel.Permissions.IntegrationSSOSession]?
        @Named("integrationStoreTokenSet")
        public var integrationStoreTokenSet: [Vercel.Permissions.IntegrationStoreTokenSet]?
        @Named("integrationStrict")
        public var integrationStrict: [Vercel.Permissions.IntegrationStrict]?
        @Named("integrationVercelConfigurationOverride")
        public var integrationVercelConfigurationOverride: [Vercel.Permissions.IntegrationVercelConfigurationOverride]?
        @Named("ipBlocking")
        public var ipBlocking: [Vercel.Permissions.IpBlocking]?
        public var job: [Vercel.Permissions.Job]?
        @Named("jobGlobal")
        public var jobGlobal: [Vercel.Permissions.JobGlobal]?
        @Named("kmsIssuer")
        public var kmsIssuer: [Vercel.Permissions.KmsIssuer]?
        @Named("kmsProjectGrant")
        public var kmsProjectGrant: [Vercel.Permissions.KmsProjectGrant]?
        @Named("kmsSignature")
        public var kmsSignature: [Vercel.Permissions.KmsSignature]?
        @Named("logDrain")
        public var logDrain: [Vercel.Permissions.LogDrain]?
        public var logs: [Vercel.Permissions.Logs]?
        @Named("logsPreset")
        public var logsPreset: [Vercel.Permissions.LogsPreset]?
        @Named("marketplaceBillingData")
        public var marketplaceBillingData: [Vercel.Permissions.MarketplaceBillingData]?
        @Named("marketplaceExperimentationEdgeConfigData")
        public var marketplaceExperimentationEdgeConfigData: [Vercel.Permissions.MarketplaceExperimentationEdgeConfigData]?
        @Named("marketplaceExperimentationItem")
        public var marketplaceExperimentationItem: [Vercel.Permissions.MarketplaceExperimentationItem]?
        @Named("marketplaceFlexCommit")
        public var marketplaceFlexCommit: [Vercel.Permissions.MarketplaceFlexCommit]?
        @Named("marketplaceInstallationMember")
        public var marketplaceInstallationMember: [Vercel.Permissions.MarketplaceInstallationMember]?
        @Named("marketplaceInvoice")
        public var marketplaceInvoice: [Vercel.Permissions.MarketplaceInvoice]?
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Vercel.Permissions.MarketplaceSettings]?
        public var messageboard: [Vercel.Permissions.Messageboard]?
        @Named("messageboardChannel")
        public var messageboardChannel: [Vercel.Permissions.MessageboardChannel]?
        @Named("messageboardMessage")
        public var messageboardMessage: [Vercel.Permissions.MessageboardMessage]?
        @Named("messageboardModeration")
        public var messageboardModeration: [Vercel.Permissions.MessageboardModeration]?
        @Named("messageboardReaction")
        public var messageboardReaction: [Vercel.Permissions.MessageboardReaction]?
        @Named("messageboardTask")
        public var messageboardTask: [Vercel.Permissions.MessageboardTask]?
        @Named("Monitoring")
        public var monitoring: [Vercel.Permissions.Monitoring]?
        @Named("monitoringAlert")
        public var monitoringAlert: [Vercel.Permissions.MonitoringAlert]?
        @Named("monitoringChart")
        public var monitoringChart: [Vercel.Permissions.MonitoringChart]?
        @Named("monitoringQuery")
        public var monitoringQuery: [Vercel.Permissions.MonitoringQuery]?
        @Named("monitoringSettings")
        public var monitoringSettings: [Vercel.Permissions.MonitoringSettings]?
        @Named("notificationCustomerBudget")
        public var notificationCustomerBudget: [Vercel.Permissions.NotificationCustomerBudget]?
        @Named("notificationDeploymentFailed")
        public var notificationDeploymentFailed: [Vercel.Permissions.NotificationDeploymentFailed]?
        @Named("notificationDomainConfiguration")
        public var notificationDomainConfiguration: [Vercel.Permissions.NotificationDomainConfiguration]?
        @Named("notificationDomainExpire")
        public var notificationDomainExpire: [Vercel.Permissions.NotificationDomainExpire]?
        @Named("notificationDomainMoved")
        public var notificationDomainMoved: [Vercel.Permissions.NotificationDomainMoved]?
        @Named("notificationDomainPurchase")
        public var notificationDomainPurchase: [Vercel.Permissions.NotificationDomainPurchase]?
        @Named("notificationDomainRenewal")
        public var notificationDomainRenewal: [Vercel.Permissions.NotificationDomainRenewal]?
        @Named("notificationDomainTransfer")
        public var notificationDomainTransfer: [Vercel.Permissions.NotificationDomainTransfer]?
        @Named("notificationDomainUnverified")
        public var notificationDomainUnverified: [Vercel.Permissions.NotificationDomainUnverified]?
        @Named("NotificationMonitoringAlert")
        public var notificationMonitoringAlert: [Vercel.Permissions.NotificationMonitoringAlert]?
        @Named("notificationPaymentFailed")
        public var notificationPaymentFailed: [Vercel.Permissions.NotificationPaymentFailed]?
        @Named("notificationPreferences")
        public var notificationPreferences: [Vercel.Permissions.NotificationPreferences]?
        @Named("notificationStatementOfReasons")
        public var notificationStatementOfReasons: [Vercel.Permissions.NotificationStatementOfReasons]?
        @Named("notificationUsageAlert")
        public var notificationUsageAlert: [Vercel.Permissions.NotificationUsageAlert]?
        @Named("oauth2Application")
        public var oauth2Application: [Vercel.Permissions.Oauth2Application]?
        @Named("oauth2Connection")
        public var oauth2Connection: [Vercel.Permissions.Oauth2Connection]?
        @Named("observabilityConfiguration")
        public var observabilityConfiguration: [Vercel.Permissions.ObservabilityConfiguration]?
        @Named("observabilityData")
        public var observabilityData: [Vercel.Permissions.ObservabilityData]?
        @Named("observabilityFunnel")
        public var observabilityFunnel: [Vercel.Permissions.ObservabilityFunnel]?
        @Named("observabilityNotebook")
        public var observabilityNotebook: [Vercel.Permissions.ObservabilityNotebook]?
        @Named("oidcFederationPolicy")
        public var oidcFederationPolicy: [Vercel.Permissions.OidcFederationPolicy]?
        @Named("onDemandBuild")
        public var onDemandBuild: [Vercel.Permissions.OnDemandBuild]?
        @Named("onDemandConcurrency")
        public var onDemandConcurrency: [Vercel.Permissions.OnDemandConcurrency]?
        @Named("openTelemetryEndpoint")
        public var openTelemetryEndpoint: [Vercel.Permissions.OpenTelemetryEndpoint]?
        @Named("optionsAllowlist")
        public var optionsAllowlist: [Vercel.Permissions.OptionsAllowlist]?
        public var organization: [Vercel.Permissions.Organization]?
        @Named("organizationAdmin")
        public var organizationAdmin: [Vercel.Permissions.OrganizationAdmin]?
        @Named("organizationDomain")
        public var organizationDomain: [Vercel.Permissions.OrganizationDomain]?
        @Named("organizationMember")
        public var organizationMember: [Vercel.Permissions.OrganizationMember]?
        @Named("organizationTeam")
        public var organizationTeam: [Vercel.Permissions.OrganizationTeam]?
        @Named("ownEvent")
        public var ownEvent: [Vercel.Permissions.OwnEvent]?
        @Named("pageIntegrity")
        public var pageIntegrity: [Vercel.Permissions.PageIntegrity]?
        @Named("passwordProtection")
        public var passwordProtection: [Vercel.Permissions.PasswordProtection]?
        @Named("passwordProtectionInvoiceItem")
        public var passwordProtectionInvoiceItem: [Vercel.Permissions.PasswordProtectionInvoiceItem]?
        @Named("paymentMethod")
        public var paymentMethod: [Vercel.Permissions.PaymentMethod]?
        public var perimeter: [Vercel.Permissions.Perimeter]?
        @Named("perimeterLink")
        public var perimeterLink: [Vercel.Permissions.PerimeterLink]?
        public var permissions: [Vercel.Permissions.PermissionsValue]?
        public var postgres: [Vercel.Permissions.Postgres]?
        @Named("postgresDatabase")
        public var postgresDatabase: [Vercel.Permissions.PostgresDatabase]?
        @Named("postgresDatabasePreview")
        public var postgresDatabasePreview: [Vercel.Permissions.PostgresDatabasePreview]?
        @Named("postgresStoreTokenSet")
        public var postgresStoreTokenSet: [Vercel.Permissions.PostgresStoreTokenSet]?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: [Vercel.Permissions.PreviewDeploymentSuffix]?
        @Named("privateCloudAccount")
        public var privateCloudAccount: [Vercel.Permissions.PrivateCloudAccount]?
        @Named("privateLinkEndpoint")
        public var privateLinkEndpoint: [Vercel.Permissions.PrivateLinkEndpoint]?
        @Named("privateNpmUsage")
        public var privateNpmUsage: [Vercel.Permissions.PrivateNpmUsage]?
        @Named("productionAliasProtectionBypass")
        public var productionAliasProtectionBypass: [Vercel.Permissions.ProductionAliasProtectionBypass]?
        @Named("productionShareableLink")
        public var productionShareableLink: [Vercel.Permissions.ProductionShareableLink]?
        public var project: [Vercel.Permissions.Project]?
        @Named("projectAccessGroup")
        public var projectAccessGroup: [Vercel.Permissions.ProjectAccessGroup]?
        @Named("projectAnalyticsSampling")
        public var projectAnalyticsSampling: [Vercel.Permissions.ProjectAnalyticsSampling]?
        @Named("projectAnalyticsUsage")
        public var projectAnalyticsUsage: [Vercel.Permissions.ProjectAnalyticsUsage]?
        @Named("projectCheck")
        public var projectCheck: [Vercel.Permissions.ProjectCheck]?
        @Named("projectCheckRun")
        public var projectCheckRun: [Vercel.Permissions.ProjectCheckRun]?
        @Named("projectDeploymentExpiration")
        public var projectDeploymentExpiration: [Vercel.Permissions.ProjectDeploymentExpiration]?
        @Named("projectDeploymentHook")
        public var projectDeploymentHook: [Vercel.Permissions.ProjectDeploymentHook]?
        @Named("projectDeploymentProtectionStrict")
        public var projectDeploymentProtectionStrict: [Vercel.Permissions.ProjectDeploymentProtectionStrict]?
        @Named("projectDomain")
        public var projectDomain: [Vercel.Permissions.ProjectDomain]?
        @Named("projectDomainCheckConfig")
        public var projectDomainCheckConfig: [Vercel.Permissions.ProjectDomainCheckConfig]?
        @Named("projectDomainMove")
        public var projectDomainMove: [Vercel.Permissions.ProjectDomainMove]?
        @Named("projectDomainVerify")
        public var projectDomainVerify: [Vercel.Permissions.ProjectDomainVerify]?
        @Named("projectEnvVars")
        public var projectEnvVars: [Vercel.Permissions.ProjectEnvVars]?
        @Named("projectEnvVarsProduction")
        public var projectEnvVarsProduction: [Vercel.Permissions.ProjectEnvVarsProduction]?
        @Named("projectEnvVarsUnownedByIntegration")
        public var projectEnvVarsUnownedByIntegration: [Vercel.Permissions.ProjectEnvVarsUnownedByIntegration]?
        @Named("projectEvent")
        public var projectEvent: [Vercel.Permissions.ProjectEvent]?
        @Named("projectFlags")
        public var projectFlags: [Vercel.Permissions.ProjectFlags]?
        @Named("projectFlagsOverride")
        public var projectFlagsOverride: [Vercel.Permissions.ProjectFlagsOverride]?
        @Named("projectFlagsOverrideProduction")
        public var projectFlagsOverrideProduction: [Vercel.Permissions.ProjectFlagsOverrideProduction]?
        @Named("projectFlagsProduction")
        public var projectFlagsProduction: [Vercel.Permissions.ProjectFlagsProduction]?
        @Named("projectFlagsSdkKey")
        public var projectFlagsSdkKey: [Vercel.Permissions.ProjectFlagsSdkKey]?
        @Named("projectFromV0")
        public var projectFromV0: [Vercel.Permissions.ProjectFromV0]?
        @Named("projectId")
        public var projectId: [Vercel.Permissions.ProjectId]?
        @Named("projectIntegrationConfiguration")
        public var projectIntegrationConfiguration: [Vercel.Permissions.ProjectIntegrationConfiguration]?
        @Named("projectLink")
        public var projectLink: [Vercel.Permissions.ProjectLink]?
        @Named("projectMember")
        public var projectMember: [Vercel.Permissions.ProjectMember]?
        @Named("projectMonitoring")
        public var projectMonitoring: [Vercel.Permissions.ProjectMonitoring]?
        @Named("projectOIDCToken")
        public var projectOidcToken: [Vercel.Permissions.ProjectOIDCToken]?
        @Named("projectPermissions")
        public var projectPermissions: [Vercel.Permissions.ProjectPermissions]?
        @Named("projectProductionBranch")
        public var projectProductionBranch: [Vercel.Permissions.ProjectProductionBranch]?
        @Named("projectProtectionBypass")
        public var projectProtectionBypass: [Vercel.Permissions.ProjectProtectionBypass]?
        @Named("projectRollingRelease")
        public var projectRollingRelease: [Vercel.Permissions.ProjectRollingRelease]?
        @Named("projectRoutes")
        public var projectRoutes: [Vercel.Permissions.ProjectRoutes]?
        @Named("projectSetting")
        public var projectSetting: [Vercel.Permissions.ProjectSetting]?
        @Named("projectSupportCase")
        public var projectSupportCase: [Vercel.Permissions.ProjectSupportCase]?
        @Named("projectSupportCaseComment")
        public var projectSupportCaseComment: [Vercel.Permissions.ProjectSupportCaseComment]?
        @Named("projectTier")
        public var projectTier: [Vercel.Permissions.ProjectTier]?
        @Named("projectTransfer")
        public var projectTransfer: [Vercel.Permissions.ProjectTransfer]?
        @Named("projectTransferIn")
        public var projectTransferIn: [Vercel.Permissions.ProjectTransferIn]?
        @Named("projectTransferOut")
        public var projectTransferOut: [Vercel.Permissions.ProjectTransferOut]?
        @Named("projectTransferRequest")
        public var projectTransferRequest: [Vercel.Permissions.ProjectTransferRequest]?
        @Named("projectUsage")
        public var projectUsage: [Vercel.Permissions.ProjectUsage]?
        @Named("proTrialOnboarding")
        public var proTrialOnboarding: [Vercel.Permissions.ProTrialOnboarding]?
        @Named("rateLimit")
        public var rateLimit: [Vercel.Permissions.RateLimit]?
        public var redis: [Vercel.Permissions.Redis]?
        @Named("redisStoreTokenSet")
        public var redisStoreTokenSet: [Vercel.Permissions.RedisStoreTokenSet]?
        @Named("remoteCaching")
        public var remoteCaching: [Vercel.Permissions.RemoteCaching]?
        public var repository: [Vercel.Permissions.Repository]?
        @Named("samlConfig")
        public var samlConfig: [Vercel.Permissions.SamlConfig]?
        public var schedule: [Vercel.Permissions.Schedule]?
        @Named("schedulePayload")
        public var schedulePayload: [Vercel.Permissions.SchedulePayload]?
        @Named("schedulePayloadPreview")
        public var schedulePayloadPreview: [Vercel.Permissions.SchedulePayloadPreview]?
        @Named("schedulePreview")
        public var schedulePreview: [Vercel.Permissions.SchedulePreview]?
        @Named("seawallConfig")
        public var seawallConfig: [Vercel.Permissions.SeawallConfig]?
        public var secret: [Vercel.Permissions.Secret]?
        @Named("securityConfig")
        public var securityConfig: [Vercel.Permissions.SecurityConfig]?
        @Named("securityPlusConfiguration")
        public var securityPlusConfiguration: [Vercel.Permissions.SecurityPlusConfiguration]?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: [Vercel.Permissions.SensitiveEnvironmentVariablePolicy]?
        public var setting: [Vercel.Permissions.Setting]?
        @Named("shareableLink")
        public var shareableLink: [Vercel.Permissions.ShareableLink]?
        @Named("shareableLinkStrict")
        public var shareableLinkStrict: [Vercel.Permissions.ShareableLinkStrict]?
        @Named("sharedEnvVarConnection")
        public var sharedEnvVarConnection: [Vercel.Permissions.SharedEnvVarConnection]?
        @Named("sharedEnvVars")
        public var sharedEnvVars: [Vercel.Permissions.SharedEnvVars]?
        @Named("sharedEnvVarsProduction")
        public var sharedEnvVarsProduction: [Vercel.Permissions.SharedEnvVarsProduction]?
        @Named("skewProtection")
        public var skewProtection: [Vercel.Permissions.SkewProtection]?
        public var space: [Vercel.Permissions.Space]?
        @Named("spaceRun")
        public var spaceRun: [Vercel.Permissions.SpaceRun]?
        @Named("storeIsLocked")
        public var storeIsLocked: [Vercel.Permissions.StoreIsLocked]?
        @Named("storeTokenSetSensitive")
        public var storeTokenSetSensitive: [Vercel.Permissions.StoreTokenSetSensitive]?
        @Named("storeTransfer")
        public var storeTransfer: [Vercel.Permissions.StoreTransfer]?
        @Named("supportCase")
        public var supportCase: [Vercel.Permissions.SupportCase]?
        @Named("supportCaseComment")
        public var supportCaseComment: [Vercel.Permissions.SupportCaseComment]?
        public var team: [Vercel.Permissions.Team]?
        @Named("teamAccessRequest")
        public var teamAccessRequest: [Vercel.Permissions.TeamAccessRequest]?
        @Named("teamFellowMembership")
        public var teamFellowMembership: [Vercel.Permissions.TeamFellowMembership]?
        @Named("teamGitExclusivity")
        public var teamGitExclusivity: [Vercel.Permissions.TeamGitExclusivity]?
        @Named("teamInvite")
        public var teamInvite: [Vercel.Permissions.TeamInvite]?
        @Named("teamInviteCode")
        public var teamInviteCode: [Vercel.Permissions.TeamInviteCode]?
        @Named("teamInviteLink")
        public var teamInviteLink: [Vercel.Permissions.TeamInviteLink]?
        @Named("teamJoin")
        public var teamJoin: [Vercel.Permissions.TeamJoin]?
        @Named("teamMemberMfaStatus")
        public var teamMemberMfaStatus: [Vercel.Permissions.TeamMemberMfaStatus]?
        @Named("teamMicrofrontends")
        public var teamMicrofrontends: [Vercel.Permissions.TeamMicrofrontends]?
        @Named("teamOwnMembership")
        public var teamOwnMembership: [Vercel.Permissions.TeamOwnMembership]?
        @Named("teamOwnMembershipDisconnectSAML")
        public var teamOwnMembershipDisconnectSaml: [Vercel.Permissions.TeamOwnMembershipDisconnectSAML]?
        @Named("teamSudo")
        public var teamSudo: [Vercel.Permissions.TeamSudo]?
        @Named("teamTokenInvalidation")
        public var teamTokenInvalidation: [Vercel.Permissions.TeamTokenInvalidation]?
        public var token: [Vercel.Permissions.Token]?
        @Named("toolbarComment")
        public var toolbarComment: [Vercel.Permissions.ToolbarComment]?
        @Named("trustedIps")
        public var trustedIps: [Vercel.Permissions.TrustedIps]?
        @Named("trustedSources")
        public var trustedSources: [Vercel.Permissions.TrustedSources]?
        public var usage: [Vercel.Permissions.Usage]?
        @Named("usageCycle")
        public var usageCycle: [Vercel.Permissions.UsageCycle]?
        public var user: [Vercel.Permissions.User]?
        @Named("userConnection")
        public var userConnection: [Vercel.Permissions.UserConnection]?
        @Named("userMfaConfiguration")
        public var userMfaConfiguration: [Vercel.Permissions.UserMfaConfiguration]?
        @Named("userPreference")
        public var userPreference: [Vercel.Permissions.UserPreference]?
        @Named("userSudo")
        public var userSudo: [Vercel.Permissions.UserSudo]?
        @Named("v0Chat")
        public var v0Chat: [Vercel.Permissions.V0Chat]?
        @Named("vcrRepository")
        public var vcrRepository: [Vercel.Permissions.VcrRepository]?
        @Named("vercelAppInstallation")
        public var vercelAppInstallation: [Vercel.Permissions.VercelAppInstallation]?
        @Named("vercelAppInstallationRequest")
        public var vercelAppInstallationRequest: [Vercel.Permissions.VercelAppInstallationRequest]?
        @Named("vercelAuth")
        public var vercelAuth: [Vercel.Permissions.VercelAuth]?
        @Named("vercelRun")
        public var vercelRun: [Vercel.Permissions.VercelRun]?
        @Named("vpcPeeringConnection")
        public var vpcPeeringConnection: [Vercel.Permissions.VpcPeeringConnection]?
        @Named("webAnalytics")
        public var webAnalytics: [Vercel.Permissions.WebAnalytics]?
        @Named("webAnalyticsPlan")
        public var webAnalyticsPlan: [Vercel.Permissions.WebAnalyticsPlan]?
        @Named("webAuthn")
        public var webAuthn: [Vercel.Permissions.WebAuthn]?
        public var webhook: [Vercel.Permissions.Webhook]?
        @Named("webhook-event")
        public var webhookEvent: [Vercel.Permissions.WebhookEvent]?
        @Named("workflowRunData")
        public var workflowRunData: [Vercel.Permissions.WorkflowRunData]?

        @inline(never)
        public init(
            accessGroup: [Vercel.Permissions.AccessGroup]? = nil,
            agent: [Vercel.Permissions.Agent]? = nil,
            aiGatewayApiKey: [Vercel.Permissions.AiGatewayApiKey]? = nil,
            aiGatewayApiKeyBypassAll: [Vercel.Permissions.AiGatewayApiKeyBypassAll]? = nil,
            aiGatewayApiKeyOwnedBySelf: [Vercel.Permissions.AiGatewayApiKeyOwnedBySelf]? = nil,
            aiGatewayApiKeySpendAttribution: [Vercel.Permissions.AiGatewayApiKeySpendAttribution]? = nil,
            aiGatewayApiKeyZdrExemption: [Vercel.Permissions.AiGatewayApiKeyZdrExemption]? = nil,
            aiGatewayBudget: [Vercel.Permissions.AiGatewayBudget]? = nil,
            aiGatewayBudgetOwnedBySelf: [Vercel.Permissions.AiGatewayBudgetOwnedBySelf]? = nil,
            aiGatewayByokCredentials: [Vercel.Permissions.AiGatewayByokCredentials]? = nil,
            aiGatewayCredits: [Vercel.Permissions.AiGatewayCredits]? = nil,
            aiGatewayGuardrails: [Vercel.Permissions.AiGatewayGuardrails]? = nil,
            aiGatewayInferenceHooks: [Vercel.Permissions.AiGatewayInferenceHooks]? = nil,
            aiGatewayPrivateModels: [Vercel.Permissions.AiGatewayPrivateModels]? = nil,
            aiGatewayRules: [Vercel.Permissions.AiGatewayRules]? = nil,
            aiGatewaySettings: [Vercel.Permissions.AiGatewaySettings]? = nil,
            aiGatewayTranscripts: [Vercel.Permissions.AiGatewayTranscripts]? = nil,
            aiGatewayTranscriptsSettings: [Vercel.Permissions.AiGatewayTranscriptsSettings]? = nil,
            aiGatewayUsage: [Vercel.Permissions.AiGatewayUsage]? = nil,
            aiGatewayVirtualModelConfigs: [Vercel.Permissions.AiGatewayVirtualModelConfigs]? = nil,
            aiTranscriptsFromSelf: [Vercel.Permissions.AiTranscriptsFromSelf]? = nil,
            aiTranscriptsFromTeam: [Vercel.Permissions.AiTranscriptsFromTeam]? = nil,
            alertRules: [Vercel.Permissions.AlertRules]? = nil,
            alerts: [Vercel.Permissions.Alerts]? = nil,
            aliasGlobal: [Vercel.Permissions.AliasGlobal]? = nil,
            aliasProject: [Vercel.Permissions.AliasProject]? = nil,
            aliasProtectionBypass: [Vercel.Permissions.AliasProtectionBypass]? = nil,
            analytics: [Vercel.Permissions.Analytics]? = nil,
            analyticsSampling: [Vercel.Permissions.AnalyticsSampling]? = nil,
            analyticsUsage: [Vercel.Permissions.AnalyticsUsage]? = nil,
            apiKey: [Vercel.Permissions.ApiKey]? = nil,
            apiKeyAiGateway: [Vercel.Permissions.ApiKeyAiGateway]? = nil,
            apiKeyOwnedBySelf: [Vercel.Permissions.ApiKeyOwnedBySelf]? = nil,
            auditLog: [Vercel.Permissions.AuditLog]? = nil,
            automation: [Vercel.Permissions.Automation]? = nil,
            billingAddress: [Vercel.Permissions.BillingAddress]? = nil,
            billingInformation: [Vercel.Permissions.BillingInformation]? = nil,
            billingInvoice: [Vercel.Permissions.BillingInvoice]? = nil,
            billingInvoiceEmailRecipient: [Vercel.Permissions.BillingInvoiceEmailRecipient]? = nil,
            billingInvoiceLanguage: [Vercel.Permissions.BillingInvoiceLanguage]? = nil,
            billingPlan: [Vercel.Permissions.BillingPlan]? = nil,
            billingPurchaseOrder: [Vercel.Permissions.BillingPurchaseOrder]? = nil,
            billingRefund: [Vercel.Permissions.BillingRefund]? = nil,
            billingTaxId: [Vercel.Permissions.BillingTaxId]? = nil,
            blob: [Vercel.Permissions.Blob]? = nil,
            blobStoreTokenSet: [Vercel.Permissions.BlobStoreTokenSet]? = nil,
            budget: [Vercel.Permissions.Budget]? = nil,
            buildMachine: [Vercel.Permissions.BuildMachine]? = nil,
            buildMachineDefault: [Vercel.Permissions.BuildMachineDefault]? = nil,
            bulkRedirects: [Vercel.Permissions.BulkRedirects]? = nil,
            cacheArtifact: [Vercel.Permissions.CacheArtifact]? = nil,
            cacheArtifactUsageEvent: [Vercel.Permissions.CacheArtifactUsageEvent]? = nil,
            ciInvocations: [Vercel.Permissions.CiInvocations]? = nil,
            ciLogs: [Vercel.Permissions.CiLogs]? = nil,
            ciRepository: [Vercel.Permissions.CiRepository]? = nil,
            codeChecks: [Vercel.Permissions.CodeChecks]? = nil,
            codeOwners: [Vercel.Permissions.CodeOwners]? = nil,
            concurrentBuilds: [Vercel.Permissions.ConcurrentBuilds]? = nil,
            connect: [Vercel.Permissions.Connect]? = nil,
            connectConfiguration: [Vercel.Permissions.ConnectConfiguration]? = nil,
            connectConfigurationLink: [Vercel.Permissions.ConnectConfigurationLink]? = nil,
            connectLogs: [Vercel.Permissions.ConnectLogs]? = nil,
            connexClient: [Vercel.Permissions.ConnexClient]? = nil,
            connexClientAccess: [Vercel.Permissions.ConnexClientAccess]? = nil,
            connexClientProject: [Vercel.Permissions.ConnexClientProject]? = nil,
            connexContact: [Vercel.Permissions.ConnexContact]? = nil,
            connexInstallation: [Vercel.Permissions.ConnexInstallation]? = nil,
            connexToken: [Vercel.Permissions.ConnexToken]? = nil,
            cursorOriginInstallation: [Vercel.Permissions.CursorOriginInstallation]? = nil,
            dataCacheBillingSettings: [Vercel.Permissions.DataCacheBillingSettings]? = nil,
            dataCacheNamespace: [Vercel.Permissions.DataCacheNamespace]? = nil,
            defaultDeploymentProtection: [Vercel.Permissions.DefaultDeploymentProtection]? = nil,
            deployment: [Vercel.Permissions.Deployment]? = nil,
            deploymentBuildLogs: [Vercel.Permissions.DeploymentBuildLogs]? = nil,
            deploymentCheck: [Vercel.Permissions.DeploymentCheck]? = nil,
            deploymentCheckPreview: [Vercel.Permissions.DeploymentCheckPreview]? = nil,
            deploymentCheckReRunFromProductionBranch: [Vercel.Permissions.DeploymentCheckReRunFromProductionBranch]? = nil,
            deploymentPolicy: [Vercel.Permissions.DeploymentPolicy]? = nil,
            deploymentPreview: [Vercel.Permissions.DeploymentPreview]? = nil,
            deploymentPrivate: [Vercel.Permissions.DeploymentPrivate]? = nil,
            deploymentProductionGit: [Vercel.Permissions.DeploymentProductionGit]? = nil,
            deploymentPromote: [Vercel.Permissions.DeploymentPromote]? = nil,
            deploymentProtectionException: [Vercel.Permissions.DeploymentProtectionException]? = nil,
            deploymentRollback: [Vercel.Permissions.DeploymentRollback]? = nil,
            deploymentV0: [Vercel.Permissions.DeploymentV0]? = nil,
            desktopDevice: [Vercel.Permissions.DesktopDevice]? = nil,
            domain: [Vercel.Permissions.Domain]? = nil,
            domainAcceptDelegation: [Vercel.Permissions.DomainAcceptDelegation]? = nil,
            domainAuthCodes: [Vercel.Permissions.DomainAuthCodes]? = nil,
            domainCertificate: [Vercel.Permissions.DomainCertificate]? = nil,
            domainCheckConfig: [Vercel.Permissions.DomainCheckConfig]? = nil,
            domainMove: [Vercel.Permissions.DomainMove]? = nil,
            domainPurchase: [Vercel.Permissions.DomainPurchase]? = nil,
            domainRecord: [Vercel.Permissions.DomainRecord]? = nil,
            domainTransferIn: [Vercel.Permissions.DomainTransferIn]? = nil,
            drain: [Vercel.Permissions.Drain]? = nil,
            drive: [Vercel.Permissions.Drive]? = nil,
            edgeCacheNamespace: [Vercel.Permissions.EdgeCacheNamespace]? = nil,
            edgeConfig: [Vercel.Permissions.EdgeConfig]? = nil,
            edgeConfigItem: [Vercel.Permissions.EdgeConfigItem]? = nil,
            edgeConfigSchema: [Vercel.Permissions.EdgeConfigSchema]? = nil,
            edgeConfigToken: [Vercel.Permissions.EdgeConfigToken]? = nil,
            emaSetup: [Vercel.Permissions.EmaSetup]? = nil,
            endpointVerification: [Vercel.Permissions.EndpointVerification]? = nil,
            environments: [Vercel.Permissions.Environments]? = nil,
            event: [Vercel.Permissions.Event]? = nil,
            fileUpload: [Vercel.Permissions.FileUpload]? = nil,
            flagsExplorerSubscription: [Vercel.Permissions.FlagsExplorerSubscription]? = nil,
            gitCredentialGrant: [Vercel.Permissions.GitCredentialGrant]? = nil,
            githubUsage: [Vercel.Permissions.GithubUsage]? = nil,
            gitRepository: [Vercel.Permissions.GitRepository]? = nil,
            imageOptimizationNewPrice: [Vercel.Permissions.ImageOptimizationNewPrice]? = nil,
            integration: [Vercel.Permissions.Integration]? = nil,
            integrationAccount: [Vercel.Permissions.IntegrationAccount]? = nil,
            integrationConfiguration: [Vercel.Permissions.IntegrationConfiguration]? = nil,
            integrationConfigurationProjects: [Vercel.Permissions.IntegrationConfigurationProjects]? = nil,
            integrationConfigurationRole: [Vercel.Permissions.IntegrationConfigurationRole]? = nil,
            integrationConfigurationTransfer: [Vercel.Permissions.IntegrationConfigurationTransfer]? = nil,
            integrationDeploymentAction: [Vercel.Permissions.IntegrationDeploymentAction]? = nil,
            integrationEvent: [Vercel.Permissions.IntegrationEvent]? = nil,
            integrationLog: [Vercel.Permissions.IntegrationLog]? = nil,
            integrationPullRequest: [Vercel.Permissions.IntegrationPullRequest]? = nil,
            integrationResource: [Vercel.Permissions.IntegrationResource]? = nil,
            integrationResourceData: [Vercel.Permissions.IntegrationResourceData]? = nil,
            integrationResourceReplCommand: [Vercel.Permissions.IntegrationResourceReplCommand]? = nil,
            integrationResourceSecrets: [Vercel.Permissions.IntegrationResourceSecrets]? = nil,
            integrationSsoSession: [Vercel.Permissions.IntegrationSSOSession]? = nil,
            integrationStoreTokenSet: [Vercel.Permissions.IntegrationStoreTokenSet]? = nil,
            integrationStrict: [Vercel.Permissions.IntegrationStrict]? = nil,
            integrationVercelConfigurationOverride: [Vercel.Permissions.IntegrationVercelConfigurationOverride]? = nil,
            ipBlocking: [Vercel.Permissions.IpBlocking]? = nil,
            job: [Vercel.Permissions.Job]? = nil,
            jobGlobal: [Vercel.Permissions.JobGlobal]? = nil,
            kmsIssuer: [Vercel.Permissions.KmsIssuer]? = nil,
            kmsProjectGrant: [Vercel.Permissions.KmsProjectGrant]? = nil,
            kmsSignature: [Vercel.Permissions.KmsSignature]? = nil,
            logDrain: [Vercel.Permissions.LogDrain]? = nil,
            logs: [Vercel.Permissions.Logs]? = nil,
            logsPreset: [Vercel.Permissions.LogsPreset]? = nil,
            marketplaceBillingData: [Vercel.Permissions.MarketplaceBillingData]? = nil,
            marketplaceExperimentationEdgeConfigData: [Vercel.Permissions.MarketplaceExperimentationEdgeConfigData]? = nil,
            marketplaceExperimentationItem: [Vercel.Permissions.MarketplaceExperimentationItem]? = nil,
            marketplaceFlexCommit: [Vercel.Permissions.MarketplaceFlexCommit]? = nil,
            marketplaceInstallationMember: [Vercel.Permissions.MarketplaceInstallationMember]? = nil,
            marketplaceInvoice: [Vercel.Permissions.MarketplaceInvoice]? = nil,
            marketplaceSettings: [Vercel.Permissions.MarketplaceSettings]? = nil,
            messageboard: [Vercel.Permissions.Messageboard]? = nil,
            messageboardChannel: [Vercel.Permissions.MessageboardChannel]? = nil,
            messageboardMessage: [Vercel.Permissions.MessageboardMessage]? = nil,
            messageboardModeration: [Vercel.Permissions.MessageboardModeration]? = nil,
            messageboardReaction: [Vercel.Permissions.MessageboardReaction]? = nil,
            messageboardTask: [Vercel.Permissions.MessageboardTask]? = nil,
            monitoring: [Vercel.Permissions.Monitoring]? = nil,
            monitoringAlert: [Vercel.Permissions.MonitoringAlert]? = nil,
            monitoringChart: [Vercel.Permissions.MonitoringChart]? = nil,
            monitoringQuery: [Vercel.Permissions.MonitoringQuery]? = nil,
            monitoringSettings: [Vercel.Permissions.MonitoringSettings]? = nil,
            notificationCustomerBudget: [Vercel.Permissions.NotificationCustomerBudget]? = nil,
            notificationDeploymentFailed: [Vercel.Permissions.NotificationDeploymentFailed]? = nil,
            notificationDomainConfiguration: [Vercel.Permissions.NotificationDomainConfiguration]? = nil,
            notificationDomainExpire: [Vercel.Permissions.NotificationDomainExpire]? = nil,
            notificationDomainMoved: [Vercel.Permissions.NotificationDomainMoved]? = nil,
            notificationDomainPurchase: [Vercel.Permissions.NotificationDomainPurchase]? = nil,
            notificationDomainRenewal: [Vercel.Permissions.NotificationDomainRenewal]? = nil,
            notificationDomainTransfer: [Vercel.Permissions.NotificationDomainTransfer]? = nil,
            notificationDomainUnverified: [Vercel.Permissions.NotificationDomainUnverified]? = nil,
            notificationMonitoringAlert: [Vercel.Permissions.NotificationMonitoringAlert]? = nil,
            notificationPaymentFailed: [Vercel.Permissions.NotificationPaymentFailed]? = nil,
            notificationPreferences: [Vercel.Permissions.NotificationPreferences]? = nil,
            notificationStatementOfReasons: [Vercel.Permissions.NotificationStatementOfReasons]? = nil,
            notificationUsageAlert: [Vercel.Permissions.NotificationUsageAlert]? = nil,
            oauth2Application: [Vercel.Permissions.Oauth2Application]? = nil,
            oauth2Connection: [Vercel.Permissions.Oauth2Connection]? = nil,
            observabilityConfiguration: [Vercel.Permissions.ObservabilityConfiguration]? = nil,
            observabilityData: [Vercel.Permissions.ObservabilityData]? = nil,
            observabilityFunnel: [Vercel.Permissions.ObservabilityFunnel]? = nil,
            observabilityNotebook: [Vercel.Permissions.ObservabilityNotebook]? = nil,
            oidcFederationPolicy: [Vercel.Permissions.OidcFederationPolicy]? = nil,
            onDemandBuild: [Vercel.Permissions.OnDemandBuild]? = nil,
            onDemandConcurrency: [Vercel.Permissions.OnDemandConcurrency]? = nil,
            openTelemetryEndpoint: [Vercel.Permissions.OpenTelemetryEndpoint]? = nil,
            optionsAllowlist: [Vercel.Permissions.OptionsAllowlist]? = nil,
            organization: [Vercel.Permissions.Organization]? = nil,
            organizationAdmin: [Vercel.Permissions.OrganizationAdmin]? = nil,
            organizationDomain: [Vercel.Permissions.OrganizationDomain]? = nil,
            organizationMember: [Vercel.Permissions.OrganizationMember]? = nil,
            organizationTeam: [Vercel.Permissions.OrganizationTeam]? = nil,
            ownEvent: [Vercel.Permissions.OwnEvent]? = nil,
            pageIntegrity: [Vercel.Permissions.PageIntegrity]? = nil,
            passwordProtection: [Vercel.Permissions.PasswordProtection]? = nil,
            passwordProtectionInvoiceItem: [Vercel.Permissions.PasswordProtectionInvoiceItem]? = nil,
            paymentMethod: [Vercel.Permissions.PaymentMethod]? = nil,
            perimeter: [Vercel.Permissions.Perimeter]? = nil,
            perimeterLink: [Vercel.Permissions.PerimeterLink]? = nil,
            permissions: [Vercel.Permissions.PermissionsValue]? = nil,
            postgres: [Vercel.Permissions.Postgres]? = nil,
            postgresDatabase: [Vercel.Permissions.PostgresDatabase]? = nil,
            postgresDatabasePreview: [Vercel.Permissions.PostgresDatabasePreview]? = nil,
            postgresStoreTokenSet: [Vercel.Permissions.PostgresStoreTokenSet]? = nil,
            previewDeploymentSuffix: [Vercel.Permissions.PreviewDeploymentSuffix]? = nil,
            privateCloudAccount: [Vercel.Permissions.PrivateCloudAccount]? = nil,
            privateLinkEndpoint: [Vercel.Permissions.PrivateLinkEndpoint]? = nil,
            privateNpmUsage: [Vercel.Permissions.PrivateNpmUsage]? = nil,
            productionAliasProtectionBypass: [Vercel.Permissions.ProductionAliasProtectionBypass]? = nil,
            productionShareableLink: [Vercel.Permissions.ProductionShareableLink]? = nil,
            project: [Vercel.Permissions.Project]? = nil,
            projectAccessGroup: [Vercel.Permissions.ProjectAccessGroup]? = nil,
            projectAnalyticsSampling: [Vercel.Permissions.ProjectAnalyticsSampling]? = nil,
            projectAnalyticsUsage: [Vercel.Permissions.ProjectAnalyticsUsage]? = nil,
            projectCheck: [Vercel.Permissions.ProjectCheck]? = nil,
            projectCheckRun: [Vercel.Permissions.ProjectCheckRun]? = nil,
            projectDeploymentExpiration: [Vercel.Permissions.ProjectDeploymentExpiration]? = nil,
            projectDeploymentHook: [Vercel.Permissions.ProjectDeploymentHook]? = nil,
            projectDeploymentProtectionStrict: [Vercel.Permissions.ProjectDeploymentProtectionStrict]? = nil,
            projectDomain: [Vercel.Permissions.ProjectDomain]? = nil,
            projectDomainCheckConfig: [Vercel.Permissions.ProjectDomainCheckConfig]? = nil,
            projectDomainMove: [Vercel.Permissions.ProjectDomainMove]? = nil,
            projectDomainVerify: [Vercel.Permissions.ProjectDomainVerify]? = nil,
            projectEnvVars: [Vercel.Permissions.ProjectEnvVars]? = nil,
            projectEnvVarsProduction: [Vercel.Permissions.ProjectEnvVarsProduction]? = nil,
            projectEnvVarsUnownedByIntegration: [Vercel.Permissions.ProjectEnvVarsUnownedByIntegration]? = nil,
            projectEvent: [Vercel.Permissions.ProjectEvent]? = nil,
            projectFlags: [Vercel.Permissions.ProjectFlags]? = nil,
            projectFlagsOverride: [Vercel.Permissions.ProjectFlagsOverride]? = nil,
            projectFlagsOverrideProduction: [Vercel.Permissions.ProjectFlagsOverrideProduction]? = nil,
            projectFlagsProduction: [Vercel.Permissions.ProjectFlagsProduction]? = nil,
            projectFlagsSdkKey: [Vercel.Permissions.ProjectFlagsSdkKey]? = nil,
            projectFromV0: [Vercel.Permissions.ProjectFromV0]? = nil,
            projectId: [Vercel.Permissions.ProjectId]? = nil,
            projectIntegrationConfiguration: [Vercel.Permissions.ProjectIntegrationConfiguration]? = nil,
            projectLink: [Vercel.Permissions.ProjectLink]? = nil,
            projectMember: [Vercel.Permissions.ProjectMember]? = nil,
            projectMonitoring: [Vercel.Permissions.ProjectMonitoring]? = nil,
            projectOidcToken: [Vercel.Permissions.ProjectOIDCToken]? = nil,
            projectPermissions: [Vercel.Permissions.ProjectPermissions]? = nil,
            projectProductionBranch: [Vercel.Permissions.ProjectProductionBranch]? = nil,
            projectProtectionBypass: [Vercel.Permissions.ProjectProtectionBypass]? = nil,
            projectRollingRelease: [Vercel.Permissions.ProjectRollingRelease]? = nil,
            projectRoutes: [Vercel.Permissions.ProjectRoutes]? = nil,
            projectSetting: [Vercel.Permissions.ProjectSetting]? = nil,
            projectSupportCase: [Vercel.Permissions.ProjectSupportCase]? = nil,
            projectSupportCaseComment: [Vercel.Permissions.ProjectSupportCaseComment]? = nil,
            projectTier: [Vercel.Permissions.ProjectTier]? = nil,
            projectTransfer: [Vercel.Permissions.ProjectTransfer]? = nil,
            projectTransferIn: [Vercel.Permissions.ProjectTransferIn]? = nil,
            projectTransferOut: [Vercel.Permissions.ProjectTransferOut]? = nil,
            projectTransferRequest: [Vercel.Permissions.ProjectTransferRequest]? = nil,
            projectUsage: [Vercel.Permissions.ProjectUsage]? = nil,
            proTrialOnboarding: [Vercel.Permissions.ProTrialOnboarding]? = nil,
            rateLimit: [Vercel.Permissions.RateLimit]? = nil,
            redis: [Vercel.Permissions.Redis]? = nil,
            redisStoreTokenSet: [Vercel.Permissions.RedisStoreTokenSet]? = nil,
            remoteCaching: [Vercel.Permissions.RemoteCaching]? = nil,
            repository: [Vercel.Permissions.Repository]? = nil,
            samlConfig: [Vercel.Permissions.SamlConfig]? = nil,
            schedule: [Vercel.Permissions.Schedule]? = nil,
            schedulePayload: [Vercel.Permissions.SchedulePayload]? = nil,
            schedulePayloadPreview: [Vercel.Permissions.SchedulePayloadPreview]? = nil,
            schedulePreview: [Vercel.Permissions.SchedulePreview]? = nil,
            seawallConfig: [Vercel.Permissions.SeawallConfig]? = nil,
            secret: [Vercel.Permissions.Secret]? = nil,
            securityConfig: [Vercel.Permissions.SecurityConfig]? = nil,
            securityPlusConfiguration: [Vercel.Permissions.SecurityPlusConfiguration]? = nil,
            sensitiveEnvironmentVariablePolicy: [Vercel.Permissions.SensitiveEnvironmentVariablePolicy]? = nil,
            setting: [Vercel.Permissions.Setting]? = nil,
            shareableLink: [Vercel.Permissions.ShareableLink]? = nil,
            shareableLinkStrict: [Vercel.Permissions.ShareableLinkStrict]? = nil,
            sharedEnvVarConnection: [Vercel.Permissions.SharedEnvVarConnection]? = nil,
            sharedEnvVars: [Vercel.Permissions.SharedEnvVars]? = nil,
            sharedEnvVarsProduction: [Vercel.Permissions.SharedEnvVarsProduction]? = nil,
            skewProtection: [Vercel.Permissions.SkewProtection]? = nil,
            space: [Vercel.Permissions.Space]? = nil,
            spaceRun: [Vercel.Permissions.SpaceRun]? = nil,
            storeIsLocked: [Vercel.Permissions.StoreIsLocked]? = nil,
            storeTokenSetSensitive: [Vercel.Permissions.StoreTokenSetSensitive]? = nil,
            storeTransfer: [Vercel.Permissions.StoreTransfer]? = nil,
            supportCase: [Vercel.Permissions.SupportCase]? = nil,
            supportCaseComment: [Vercel.Permissions.SupportCaseComment]? = nil,
            team: [Vercel.Permissions.Team]? = nil,
            teamAccessRequest: [Vercel.Permissions.TeamAccessRequest]? = nil,
            teamFellowMembership: [Vercel.Permissions.TeamFellowMembership]? = nil,
            teamGitExclusivity: [Vercel.Permissions.TeamGitExclusivity]? = nil,
            teamInvite: [Vercel.Permissions.TeamInvite]? = nil,
            teamInviteCode: [Vercel.Permissions.TeamInviteCode]? = nil,
            teamInviteLink: [Vercel.Permissions.TeamInviteLink]? = nil,
            teamJoin: [Vercel.Permissions.TeamJoin]? = nil,
            teamMemberMfaStatus: [Vercel.Permissions.TeamMemberMfaStatus]? = nil,
            teamMicrofrontends: [Vercel.Permissions.TeamMicrofrontends]? = nil,
            teamOwnMembership: [Vercel.Permissions.TeamOwnMembership]? = nil,
            teamOwnMembershipDisconnectSaml: [Vercel.Permissions.TeamOwnMembershipDisconnectSAML]? = nil,
            teamSudo: [Vercel.Permissions.TeamSudo]? = nil,
            teamTokenInvalidation: [Vercel.Permissions.TeamTokenInvalidation]? = nil,
            token: [Vercel.Permissions.Token]? = nil,
            toolbarComment: [Vercel.Permissions.ToolbarComment]? = nil,
            trustedIps: [Vercel.Permissions.TrustedIps]? = nil,
            trustedSources: [Vercel.Permissions.TrustedSources]? = nil,
            usage: [Vercel.Permissions.Usage]? = nil,
            usageCycle: [Vercel.Permissions.UsageCycle]? = nil,
            user: [Vercel.Permissions.User]? = nil,
            userConnection: [Vercel.Permissions.UserConnection]? = nil,
            userMfaConfiguration: [Vercel.Permissions.UserMfaConfiguration]? = nil,
            userPreference: [Vercel.Permissions.UserPreference]? = nil,
            userSudo: [Vercel.Permissions.UserSudo]? = nil,
            v0Chat: [Vercel.Permissions.V0Chat]? = nil,
            vcrRepository: [Vercel.Permissions.VcrRepository]? = nil,
            vercelAppInstallation: [Vercel.Permissions.VercelAppInstallation]? = nil,
            vercelAppInstallationRequest: [Vercel.Permissions.VercelAppInstallationRequest]? = nil,
            vercelAuth: [Vercel.Permissions.VercelAuth]? = nil,
            vercelRun: [Vercel.Permissions.VercelRun]? = nil,
            vpcPeeringConnection: [Vercel.Permissions.VpcPeeringConnection]? = nil,
            webAnalytics: [Vercel.Permissions.WebAnalytics]? = nil,
            webAnalyticsPlan: [Vercel.Permissions.WebAnalyticsPlan]? = nil,
            webAuthn: [Vercel.Permissions.WebAuthn]? = nil,
            webhook: [Vercel.Permissions.Webhook]? = nil,
            webhookEvent: [Vercel.Permissions.WebhookEvent]? = nil,
            workflowRunData: [Vercel.Permissions.WorkflowRunData]? = nil
        ) {
            self.accessGroup = accessGroup
            self.agent = agent
            self.aiGatewayApiKey = aiGatewayApiKey
            self.aiGatewayApiKeyBypassAll = aiGatewayApiKeyBypassAll
            self.aiGatewayApiKeyOwnedBySelf = aiGatewayApiKeyOwnedBySelf
            self.aiGatewayApiKeySpendAttribution = aiGatewayApiKeySpendAttribution
            self.aiGatewayApiKeyZdrExemption = aiGatewayApiKeyZdrExemption
            self.aiGatewayBudget = aiGatewayBudget
            self.aiGatewayBudgetOwnedBySelf = aiGatewayBudgetOwnedBySelf
            self.aiGatewayByokCredentials = aiGatewayByokCredentials
            self.aiGatewayCredits = aiGatewayCredits
            self.aiGatewayGuardrails = aiGatewayGuardrails
            self.aiGatewayInferenceHooks = aiGatewayInferenceHooks
            self.aiGatewayPrivateModels = aiGatewayPrivateModels
            self.aiGatewayRules = aiGatewayRules
            self.aiGatewaySettings = aiGatewaySettings
            self.aiGatewayTranscripts = aiGatewayTranscripts
            self.aiGatewayTranscriptsSettings = aiGatewayTranscriptsSettings
            self.aiGatewayUsage = aiGatewayUsage
            self.aiGatewayVirtualModelConfigs = aiGatewayVirtualModelConfigs
            self.aiTranscriptsFromSelf = aiTranscriptsFromSelf
            self.aiTranscriptsFromTeam = aiTranscriptsFromTeam
            self.alertRules = alertRules
            self.alerts = alerts
            self.aliasGlobal = aliasGlobal
            self.aliasProject = aliasProject
            self.aliasProtectionBypass = aliasProtectionBypass
            self.analytics = analytics
            self.analyticsSampling = analyticsSampling
            self.analyticsUsage = analyticsUsage
            self.apiKey = apiKey
            self.apiKeyAiGateway = apiKeyAiGateway
            self.apiKeyOwnedBySelf = apiKeyOwnedBySelf
            self.auditLog = auditLog
            self.automation = automation
            self.billingAddress = billingAddress
            self.billingInformation = billingInformation
            self.billingInvoice = billingInvoice
            self.billingInvoiceEmailRecipient = billingInvoiceEmailRecipient
            self.billingInvoiceLanguage = billingInvoiceLanguage
            self.billingPlan = billingPlan
            self.billingPurchaseOrder = billingPurchaseOrder
            self.billingRefund = billingRefund
            self.billingTaxId = billingTaxId
            self.blob = blob
            self.blobStoreTokenSet = blobStoreTokenSet
            self.budget = budget
            self.buildMachine = buildMachine
            self.buildMachineDefault = buildMachineDefault
            self.bulkRedirects = bulkRedirects
            self.cacheArtifact = cacheArtifact
            self.cacheArtifactUsageEvent = cacheArtifactUsageEvent
            self.ciInvocations = ciInvocations
            self.ciLogs = ciLogs
            self.ciRepository = ciRepository
            self.codeChecks = codeChecks
            self.codeOwners = codeOwners
            self.concurrentBuilds = concurrentBuilds
            self.connect = connect
            self.connectConfiguration = connectConfiguration
            self.connectConfigurationLink = connectConfigurationLink
            self.connectLogs = connectLogs
            self.connexClient = connexClient
            self.connexClientAccess = connexClientAccess
            self.connexClientProject = connexClientProject
            self.connexContact = connexContact
            self.connexInstallation = connexInstallation
            self.connexToken = connexToken
            self.cursorOriginInstallation = cursorOriginInstallation
            self.dataCacheBillingSettings = dataCacheBillingSettings
            self.dataCacheNamespace = dataCacheNamespace
            self.defaultDeploymentProtection = defaultDeploymentProtection
            self.deployment = deployment
            self.deploymentBuildLogs = deploymentBuildLogs
            self.deploymentCheck = deploymentCheck
            self.deploymentCheckPreview = deploymentCheckPreview
            self.deploymentCheckReRunFromProductionBranch = deploymentCheckReRunFromProductionBranch
            self.deploymentPolicy = deploymentPolicy
            self.deploymentPreview = deploymentPreview
            self.deploymentPrivate = deploymentPrivate
            self.deploymentProductionGit = deploymentProductionGit
            self.deploymentPromote = deploymentPromote
            self.deploymentProtectionException = deploymentProtectionException
            self.deploymentRollback = deploymentRollback
            self.deploymentV0 = deploymentV0
            self.desktopDevice = desktopDevice
            self.domain = domain
            self.domainAcceptDelegation = domainAcceptDelegation
            self.domainAuthCodes = domainAuthCodes
            self.domainCertificate = domainCertificate
            self.domainCheckConfig = domainCheckConfig
            self.domainMove = domainMove
            self.domainPurchase = domainPurchase
            self.domainRecord = domainRecord
            self.domainTransferIn = domainTransferIn
            self.drain = drain
            self.drive = drive
            self.edgeCacheNamespace = edgeCacheNamespace
            self.edgeConfig = edgeConfig
            self.edgeConfigItem = edgeConfigItem
            self.edgeConfigSchema = edgeConfigSchema
            self.edgeConfigToken = edgeConfigToken
            self.emaSetup = emaSetup
            self.endpointVerification = endpointVerification
            self.environments = environments
            self.event = event
            self.fileUpload = fileUpload
            self.flagsExplorerSubscription = flagsExplorerSubscription
            self.gitCredentialGrant = gitCredentialGrant
            self.githubUsage = githubUsage
            self.gitRepository = gitRepository
            self.imageOptimizationNewPrice = imageOptimizationNewPrice
            self.integration = integration
            self.integrationAccount = integrationAccount
            self.integrationConfiguration = integrationConfiguration
            self.integrationConfigurationProjects = integrationConfigurationProjects
            self.integrationConfigurationRole = integrationConfigurationRole
            self.integrationConfigurationTransfer = integrationConfigurationTransfer
            self.integrationDeploymentAction = integrationDeploymentAction
            self.integrationEvent = integrationEvent
            self.integrationLog = integrationLog
            self.integrationPullRequest = integrationPullRequest
            self.integrationResource = integrationResource
            self.integrationResourceData = integrationResourceData
            self.integrationResourceReplCommand = integrationResourceReplCommand
            self.integrationResourceSecrets = integrationResourceSecrets
            self.integrationSsoSession = integrationSsoSession
            self.integrationStoreTokenSet = integrationStoreTokenSet
            self.integrationStrict = integrationStrict
            self.integrationVercelConfigurationOverride = integrationVercelConfigurationOverride
            self.ipBlocking = ipBlocking
            self.job = job
            self.jobGlobal = jobGlobal
            self.kmsIssuer = kmsIssuer
            self.kmsProjectGrant = kmsProjectGrant
            self.kmsSignature = kmsSignature
            self.logDrain = logDrain
            self.logs = logs
            self.logsPreset = logsPreset
            self.marketplaceBillingData = marketplaceBillingData
            self.marketplaceExperimentationEdgeConfigData = marketplaceExperimentationEdgeConfigData
            self.marketplaceExperimentationItem = marketplaceExperimentationItem
            self.marketplaceFlexCommit = marketplaceFlexCommit
            self.marketplaceInstallationMember = marketplaceInstallationMember
            self.marketplaceInvoice = marketplaceInvoice
            self.marketplaceSettings = marketplaceSettings
            self.messageboard = messageboard
            self.messageboardChannel = messageboardChannel
            self.messageboardMessage = messageboardMessage
            self.messageboardModeration = messageboardModeration
            self.messageboardReaction = messageboardReaction
            self.messageboardTask = messageboardTask
            self.monitoring = monitoring
            self.monitoringAlert = monitoringAlert
            self.monitoringChart = monitoringChart
            self.monitoringQuery = monitoringQuery
            self.monitoringSettings = monitoringSettings
            self.notificationCustomerBudget = notificationCustomerBudget
            self.notificationDeploymentFailed = notificationDeploymentFailed
            self.notificationDomainConfiguration = notificationDomainConfiguration
            self.notificationDomainExpire = notificationDomainExpire
            self.notificationDomainMoved = notificationDomainMoved
            self.notificationDomainPurchase = notificationDomainPurchase
            self.notificationDomainRenewal = notificationDomainRenewal
            self.notificationDomainTransfer = notificationDomainTransfer
            self.notificationDomainUnverified = notificationDomainUnverified
            self.notificationMonitoringAlert = notificationMonitoringAlert
            self.notificationPaymentFailed = notificationPaymentFailed
            self.notificationPreferences = notificationPreferences
            self.notificationStatementOfReasons = notificationStatementOfReasons
            self.notificationUsageAlert = notificationUsageAlert
            self.oauth2Application = oauth2Application
            self.oauth2Connection = oauth2Connection
            self.observabilityConfiguration = observabilityConfiguration
            self.observabilityData = observabilityData
            self.observabilityFunnel = observabilityFunnel
            self.observabilityNotebook = observabilityNotebook
            self.oidcFederationPolicy = oidcFederationPolicy
            self.onDemandBuild = onDemandBuild
            self.onDemandConcurrency = onDemandConcurrency
            self.openTelemetryEndpoint = openTelemetryEndpoint
            self.optionsAllowlist = optionsAllowlist
            self.organization = organization
            self.organizationAdmin = organizationAdmin
            self.organizationDomain = organizationDomain
            self.organizationMember = organizationMember
            self.organizationTeam = organizationTeam
            self.ownEvent = ownEvent
            self.pageIntegrity = pageIntegrity
            self.passwordProtection = passwordProtection
            self.passwordProtectionInvoiceItem = passwordProtectionInvoiceItem
            self.paymentMethod = paymentMethod
            self.perimeter = perimeter
            self.perimeterLink = perimeterLink
            self.permissions = permissions
            self.postgres = postgres
            self.postgresDatabase = postgresDatabase
            self.postgresDatabasePreview = postgresDatabasePreview
            self.postgresStoreTokenSet = postgresStoreTokenSet
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.privateCloudAccount = privateCloudAccount
            self.privateLinkEndpoint = privateLinkEndpoint
            self.privateNpmUsage = privateNpmUsage
            self.productionAliasProtectionBypass = productionAliasProtectionBypass
            self.productionShareableLink = productionShareableLink
            self.project = project
            self.projectAccessGroup = projectAccessGroup
            self.projectAnalyticsSampling = projectAnalyticsSampling
            self.projectAnalyticsUsage = projectAnalyticsUsage
            self.projectCheck = projectCheck
            self.projectCheckRun = projectCheckRun
            self.projectDeploymentExpiration = projectDeploymentExpiration
            self.projectDeploymentHook = projectDeploymentHook
            self.projectDeploymentProtectionStrict = projectDeploymentProtectionStrict
            self.projectDomain = projectDomain
            self.projectDomainCheckConfig = projectDomainCheckConfig
            self.projectDomainMove = projectDomainMove
            self.projectDomainVerify = projectDomainVerify
            self.projectEnvVars = projectEnvVars
            self.projectEnvVarsProduction = projectEnvVarsProduction
            self.projectEnvVarsUnownedByIntegration = projectEnvVarsUnownedByIntegration
            self.projectEvent = projectEvent
            self.projectFlags = projectFlags
            self.projectFlagsOverride = projectFlagsOverride
            self.projectFlagsOverrideProduction = projectFlagsOverrideProduction
            self.projectFlagsProduction = projectFlagsProduction
            self.projectFlagsSdkKey = projectFlagsSdkKey
            self.projectFromV0 = projectFromV0
            self.projectId = projectId
            self.projectIntegrationConfiguration = projectIntegrationConfiguration
            self.projectLink = projectLink
            self.projectMember = projectMember
            self.projectMonitoring = projectMonitoring
            self.projectOidcToken = projectOidcToken
            self.projectPermissions = projectPermissions
            self.projectProductionBranch = projectProductionBranch
            self.projectProtectionBypass = projectProtectionBypass
            self.projectRollingRelease = projectRollingRelease
            self.projectRoutes = projectRoutes
            self.projectSetting = projectSetting
            self.projectSupportCase = projectSupportCase
            self.projectSupportCaseComment = projectSupportCaseComment
            self.projectTier = projectTier
            self.projectTransfer = projectTransfer
            self.projectTransferIn = projectTransferIn
            self.projectTransferOut = projectTransferOut
            self.projectTransferRequest = projectTransferRequest
            self.projectUsage = projectUsage
            self.proTrialOnboarding = proTrialOnboarding
            self.rateLimit = rateLimit
            self.redis = redis
            self.redisStoreTokenSet = redisStoreTokenSet
            self.remoteCaching = remoteCaching
            self.repository = repository
            self.samlConfig = samlConfig
            self.schedule = schedule
            self.schedulePayload = schedulePayload
            self.schedulePayloadPreview = schedulePayloadPreview
            self.schedulePreview = schedulePreview
            self.seawallConfig = seawallConfig
            self.secret = secret
            self.securityConfig = securityConfig
            self.securityPlusConfiguration = securityPlusConfiguration
            self.sensitiveEnvironmentVariablePolicy = sensitiveEnvironmentVariablePolicy
            self.setting = setting
            self.shareableLink = shareableLink
            self.shareableLinkStrict = shareableLinkStrict
            self.sharedEnvVarConnection = sharedEnvVarConnection
            self.sharedEnvVars = sharedEnvVars
            self.sharedEnvVarsProduction = sharedEnvVarsProduction
            self.skewProtection = skewProtection
            self.space = space
            self.spaceRun = spaceRun
            self.storeIsLocked = storeIsLocked
            self.storeTokenSetSensitive = storeTokenSetSensitive
            self.storeTransfer = storeTransfer
            self.supportCase = supportCase
            self.supportCaseComment = supportCaseComment
            self.team = team
            self.teamAccessRequest = teamAccessRequest
            self.teamFellowMembership = teamFellowMembership
            self.teamGitExclusivity = teamGitExclusivity
            self.teamInvite = teamInvite
            self.teamInviteCode = teamInviteCode
            self.teamInviteLink = teamInviteLink
            self.teamJoin = teamJoin
            self.teamMemberMfaStatus = teamMemberMfaStatus
            self.teamMicrofrontends = teamMicrofrontends
            self.teamOwnMembership = teamOwnMembership
            self.teamOwnMembershipDisconnectSaml = teamOwnMembershipDisconnectSaml
            self.teamSudo = teamSudo
            self.teamTokenInvalidation = teamTokenInvalidation
            self.token = token
            self.toolbarComment = toolbarComment
            self.trustedIps = trustedIps
            self.trustedSources = trustedSources
            self.usage = usage
            self.usageCycle = usageCycle
            self.user = user
            self.userConnection = userConnection
            self.userMfaConfiguration = userMfaConfiguration
            self.userPreference = userPreference
            self.userSudo = userSudo
            self.v0Chat = v0Chat
            self.vcrRepository = vcrRepository
            self.vercelAppInstallation = vercelAppInstallation
            self.vercelAppInstallationRequest = vercelAppInstallationRequest
            self.vercelAuth = vercelAuth
            self.vercelRun = vercelRun
            self.vpcPeeringConnection = vpcPeeringConnection
            self.webAnalytics = webAnalytics
            self.webAnalyticsPlan = webAnalyticsPlan
            self.webAuthn = webAuthn
            self.webhook = webhook
            self.webhookEvent = webhookEvent
            self.workflowRunData = workflowRunData
        }
    }
}

extension Vercel.Permissions.AccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Agent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayApiKeyBypassAll {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayApiKeySpendAttribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayApiKeyZdrExemption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayBudgetOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayByokCredentials {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayCredits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayGuardrails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayInferenceHooks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayPrivateModels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewaySettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayTranscripts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayTranscriptsSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiGatewayVirtualModelConfigs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiTranscriptsFromSelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AiTranscriptsFromTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AlertRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Alerts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AliasGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AliasProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Analytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ApiKeyAiGateway {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.AuditLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Automation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingAddress {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingInformation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingInvoiceEmailRecipient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingInvoiceLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingPurchaseOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingRefund {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BillingTaxId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Blob {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BlobStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Budget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BuildMachine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BuildMachineDefault {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.BulkRedirects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CacheArtifact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CacheArtifactUsageEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CiInvocations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CiLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CiRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CodeChecks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CodeOwners {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConcurrentBuilds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Connect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnectConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnectConfigurationLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnectLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnexClient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnexClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnexClientProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnexContact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnexInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ConnexToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.CursorOriginInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DataCacheBillingSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DataCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DefaultDeploymentProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Deployment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentBuildLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentCheckPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentCheckReRunFromProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentPrivate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentProductionGit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentPromote {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentProtectionException {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentRollback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DeploymentV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DesktopDevice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Domain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainAcceptDelegation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainAuthCodes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainCertificate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainRecord {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.DomainTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Drain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Drive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EdgeCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EdgeConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EdgeConfigItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EdgeConfigSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EdgeConfigToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EmaSetup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.EndpointVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.FileUpload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.FlagsExplorerSubscription {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.GitCredentialGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.GithubUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.GitRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ImageOptimizationNewPrice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Integration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationConfigurationProjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationConfigurationRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationConfigurationTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationDeploymentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationPullRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationResource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationResourceData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationResourceReplCommand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationResourceSecrets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationSSOSession {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IntegrationVercelConfigurationOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.IpBlocking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Job {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.JobGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.KmsIssuer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.KmsProjectGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.KmsSignature {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.LogDrain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Logs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.LogsPreset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceBillingData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceExperimentationEdgeConfigData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceExperimentationItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceFlexCommit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceInstallationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MarketplaceSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Messageboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MessageboardChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MessageboardMessage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MessageboardModeration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MessageboardReaction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MessageboardTask {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Monitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MonitoringChart {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MonitoringQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.MonitoringSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationCustomerBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDeploymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainExpire {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainMoved {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainRenewal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationDomainUnverified {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationMonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationPaymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationPreferences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationStatementOfReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.NotificationUsageAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Oauth2Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Oauth2Connection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ObservabilityConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ObservabilityData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ObservabilityFunnel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ObservabilityNotebook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OidcFederationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OnDemandBuild {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OnDemandConcurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OpenTelemetryEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OptionsAllowlist {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Organization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OrganizationAdmin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OrganizationDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OrganizationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OrganizationTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.OwnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PageIntegrity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PasswordProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PasswordProtectionInvoiceItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Perimeter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PerimeterLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PermissionsValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Postgres {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PostgresDatabase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PostgresDatabasePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PostgresStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PreviewDeploymentSuffix {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PrivateCloudAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PrivateLinkEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.PrivateNpmUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProductionAliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProductionShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Project {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectAccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectAnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectAnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectCheckRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDeploymentExpiration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDeploymentHook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDeploymentProtectionStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectDomainVerify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectEnvVarsUnownedByIntegration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectFlags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectFlagsOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectFlagsOverrideProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectFlagsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectFlagsSdkKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectFromV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectIntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectMonitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectOIDCToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectRollingRelease {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectRoutes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectSupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectSupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectTransferOut {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectTransferRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProjectUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ProTrialOnboarding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.RateLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Redis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.RedisStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.RemoteCaching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Repository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SamlConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SchedulePayload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SchedulePayloadPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SchedulePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SeawallConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Secret {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SecurityConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SecurityPlusConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SensitiveEnvironmentVariablePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ShareableLinkStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SharedEnvVarConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SharedEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SharedEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SkewProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Space {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SpaceRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.StoreIsLocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.StoreTokenSetSensitive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.StoreTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.SupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Team {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamAccessRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamFellowMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamGitExclusivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamInvite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamInviteCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamInviteLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamJoin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamMemberMfaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamMicrofrontends {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamOwnMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamOwnMembershipDisconnectSAML {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TeamTokenInvalidation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Token {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.ToolbarComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TrustedIps {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.TrustedSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.UsageCycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.User {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.UserConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.UserMfaConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.UserPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.UserSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.V0Chat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.VcrRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.VercelAppInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.VercelAppInstallationRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.VercelAuth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.VercelRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.VpcPeeringConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.WebAnalytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.WebAnalyticsPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.WebAuthn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.Webhook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.WebhookEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions.WorkflowRunData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.Permissions {
    public enum AccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Agent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayApiKeyBypassAll: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayApiKeySpendAttribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayApiKeyZdrExemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayBudgetOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayByokCredentials: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayCredits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayGuardrails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayInferenceHooks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayPrivateModels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewaySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayTranscripts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayTranscriptsSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiGatewayVirtualModelConfigs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiTranscriptsFromSelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AiTranscriptsFromTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AlertRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Alerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AliasGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AliasProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Analytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ApiKeyAiGateway: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum AuditLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Automation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingAddress: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingInformation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingInvoiceEmailRecipient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingInvoiceLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingPurchaseOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingRefund: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BillingTaxId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Blob: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BlobStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Budget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BuildMachine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BuildMachineDefault: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum BulkRedirects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CacheArtifact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CacheArtifactUsageEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CiInvocations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CiLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CiRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CodeChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CodeOwners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConcurrentBuilds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Connect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnectConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnectConfigurationLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnectLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnexClient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnexClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnexClientProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnexContact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnexInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ConnexToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum CursorOriginInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DataCacheBillingSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DataCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DefaultDeploymentProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Deployment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentBuildLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentCheckPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentCheckReRunFromProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentPrivate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentProductionGit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentPromote: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentProtectionException: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentRollback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DeploymentV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DesktopDevice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Domain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainAcceptDelegation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainAuthCodes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainCertificate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainRecord: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum DomainTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Drain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Drive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EdgeCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EdgeConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EdgeConfigItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EdgeConfigSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EdgeConfigToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EmaSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum EndpointVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum FileUpload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum FlagsExplorerSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum GitCredentialGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum GithubUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum GitRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ImageOptimizationNewPrice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Integration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationConfigurationProjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationConfigurationRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationConfigurationTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationDeploymentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationPullRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationResourceData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationResourceReplCommand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationResourceSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationSSOSession: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IntegrationVercelConfigurationOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum IpBlocking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Job: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum JobGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum KmsIssuer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum KmsProjectGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum KmsSignature: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum LogDrain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Logs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum LogsPreset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceBillingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceExperimentationEdgeConfigData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceExperimentationItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceFlexCommit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceInstallationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MarketplaceSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Messageboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MessageboardChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MessageboardMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MessageboardModeration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MessageboardReaction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MessageboardTask: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Monitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MonitoringChart: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MonitoringQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum MonitoringSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationCustomerBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDeploymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainExpire: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainMoved: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainRenewal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationDomainUnverified: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationMonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationPaymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationPreferences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationStatementOfReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum NotificationUsageAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Oauth2Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Oauth2Connection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ObservabilityConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ObservabilityData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ObservabilityFunnel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ObservabilityNotebook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OidcFederationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OnDemandBuild: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OnDemandConcurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OpenTelemetryEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OptionsAllowlist: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Organization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OrganizationAdmin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OrganizationDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OrganizationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OrganizationTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum OwnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PageIntegrity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PasswordProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PasswordProtectionInvoiceItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Perimeter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PerimeterLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PermissionsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Postgres: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PostgresDatabase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PostgresDatabasePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PostgresStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PreviewDeploymentSuffix: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PrivateCloudAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PrivateLinkEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum PrivateNpmUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProductionAliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProductionShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Project: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectAccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectAnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectAnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectCheckRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDeploymentExpiration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDeploymentHook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDeploymentProtectionStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectDomainVerify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectEnvVarsUnownedByIntegration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectFlags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectFlagsOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectFlagsOverrideProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectFlagsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectFlagsSdkKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectFromV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectIntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectMonitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectOIDCToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectRollingRelease: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectRoutes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectSupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectSupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectTransferOut: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectTransferRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProjectUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ProTrialOnboarding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum RateLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Redis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum RedisStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum RemoteCaching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Repository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SamlConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SchedulePayload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SchedulePayloadPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SchedulePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SeawallConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Secret: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SecurityConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SecurityPlusConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SensitiveEnvironmentVariablePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ShareableLinkStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SharedEnvVarConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SharedEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SharedEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SkewProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SpaceRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum StoreIsLocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum StoreTokenSetSensitive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum StoreTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum SupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Team: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamAccessRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamFellowMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamGitExclusivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamInvite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamInviteCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamInviteLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamMemberMfaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamMicrofrontends: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamOwnMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamOwnMembershipDisconnectSAML: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TeamTokenInvalidation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Token: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum ToolbarComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum TrustedSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum UsageCycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum User: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum UserConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum UserMfaConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum UserPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum UserSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum V0Chat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum VcrRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum VercelAppInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum VercelAppInstallationRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum VercelAuth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum VercelRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum VpcPeeringConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum WebAnalytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum WebAnalyticsPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum WebAuthn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum Webhook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum WebhookEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension Vercel.Permissions {
    public enum WorkflowRunData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}
