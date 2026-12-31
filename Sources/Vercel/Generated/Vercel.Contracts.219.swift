public import Vercel_Calls_1
public import Vercel_Contracts_6
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V9 {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V9 {
    public func project(_ idOrName: String) -> Vercel.Path.V9.Project { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V9.Project {
    public func get(rollbackInfo: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Reply.Get {
        try await self.contract.v9.projects.get(idOrName: self.idOrName, VercelContracts6.V9.Projects.Request.GetQuery(rollbackInfo: rollbackInfo, teamId: teamId, slug: slug))
    }

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        autoExposeSystemEnvs: Bool? = nil,
        autoAssignCustomDomains: Bool? = nil,
        autoAssignCustomDomainsUpdatedBy: String? = nil,
        buildCommand: String? = nil,
        commandForIgnoringBuildStep: String? = nil,
        customerSupportCodeVisibility: Bool? = nil,
        devCommand: String? = nil,
        directoryListing: Bool? = nil,
        framework: VercelContracts6.V9.Projects.Request.Update.Framework? = nil,
        gitForkProtection: Bool? = nil,
        gitLfs: Bool? = nil,
        protectedSourcemaps: Bool? = nil,
        installCommand: String? = nil,
        name: String? = nil,
        nodeVersion: VercelContracts6.V9.Projects.Request.Update.NodeVersion? = nil,
        outputDirectory: String? = nil,
        previewDeploymentsDisabled: Bool? = nil,
        previewDeploymentSuffix: String? = nil,
        resourceConfig: VercelContracts6.V9.Projects.Request.Update.ResourceConfig? = nil,
        publicSource: Bool? = nil,
        rootDirectory: String? = nil,
        serverlessFunctionRegion: String? = nil,
        serverlessFunctionZeroConfigFailover: Bool? = nil,
        skewProtectionBoundaryAt: Int64? = nil,
        skewProtectionMaxAge: Int64? = nil,
        skewProtectionAllowedDomains: [String]? = nil,
        skipGitConnectDuringLink: Bool? = nil,
        sourceFilesOutsideRootDirectory: Bool? = nil,
        enablePreviewFeedback: Bool? = nil,
        enableProductionFeedback: Bool? = nil,
        enableAffectedProjectsDeployments: Bool? = nil,
        enableExternalRewriteCaching: Bool? = nil,
        staticIps: Vercel.RefreshTokens? = nil,
        tracing: VercelContracts6.V9.Projects.Request.Update.Tracing? = nil,
        gitComments: VercelContracts6.V9.Projects.Request.Update.GitComments? = nil,
        gitProviderOptions: VercelContracts6.V9.Projects.Request.Update.GitProviderOptions? = nil,
        oidcTokenConfig: Vercel.OidcTokenConfig2? = nil,
        passwordProtection: Vercel.PasswordProtection2? = nil,
        passport: Vercel.Passport2? = nil,
        sandbox: Vercel.Sandbox2? = nil,
        ssoProtection: Vercel.SsoProtection? = nil,
        trustedIps: VercelContracts6.V9.Projects.Request.Update.TrustedIps? = nil,
        trustedSources: VercelContracts6.V9.Projects.Request.Update.TrustedSources? = nil,
        deploymentPolicy: Vercel.DeploymentPolicy2? = nil,
        optionsAllowlist: VercelContracts6.V9.Projects.Request.Update.OptionsAllowlist? = nil,
        connectConfigurations: [VercelContracts6.V9.Projects.Request.Update.ConnectConfigurations]? = nil,
        dismissedToasts: [VercelContracts6.V9.Projects.Request.Update.DismissedToasts]? = nil
    ) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v9.projects.update(
            idOrName: self.idOrName,
            VercelContracts6.V9.Projects.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V9.Projects.Request.Update(
                autoExposeSystemEnvs: autoExposeSystemEnvs,
                autoAssignCustomDomains: autoAssignCustomDomains,
                autoAssignCustomDomainsUpdatedBy: autoAssignCustomDomainsUpdatedBy,
                buildCommand: buildCommand,
                commandForIgnoringBuildStep: commandForIgnoringBuildStep,
                customerSupportCodeVisibility: customerSupportCodeVisibility,
                devCommand: devCommand,
                directoryListing: directoryListing,
                framework: framework,
                gitForkProtection: gitForkProtection,
                gitLfs: gitLfs,
                protectedSourcemaps: protectedSourcemaps,
                installCommand: installCommand,
                name: name,
                nodeVersion: nodeVersion,
                outputDirectory: outputDirectory,
                previewDeploymentsDisabled: previewDeploymentsDisabled,
                previewDeploymentSuffix: previewDeploymentSuffix,
                resourceConfig: resourceConfig,
                publicSource: publicSource,
                rootDirectory: rootDirectory,
                serverlessFunctionRegion: serverlessFunctionRegion,
                serverlessFunctionZeroConfigFailover: serverlessFunctionZeroConfigFailover,
                skewProtectionBoundaryAt: skewProtectionBoundaryAt,
                skewProtectionMaxAge: skewProtectionMaxAge,
                skewProtectionAllowedDomains: skewProtectionAllowedDomains,
                skipGitConnectDuringLink: skipGitConnectDuringLink,
                sourceFilesOutsideRootDirectory: sourceFilesOutsideRootDirectory,
                enablePreviewFeedback: enablePreviewFeedback,
                enableProductionFeedback: enableProductionFeedback,
                enableAffectedProjectsDeployments: enableAffectedProjectsDeployments,
                enableExternalRewriteCaching: enableExternalRewriteCaching,
                staticIps: staticIps,
                tracing: tracing,
                gitComments: gitComments,
                gitProviderOptions: gitProviderOptions,
                oidcTokenConfig: oidcTokenConfig,
                passwordProtection: passwordProtection,
                passport: passport,
                sandbox: sandbox,
                ssoProtection: ssoProtection,
                trustedIps: trustedIps,
                trustedSources: trustedSources,
                deploymentPolicy: deploymentPolicy,
                optionsAllowlist: optionsAllowlist,
                connectConfigurations: connectConfigurations,
                dismissedToasts: dismissedToasts
            )
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v9.projects.delete(idOrName: self.idOrName, VercelContracts6.V9.Projects.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
