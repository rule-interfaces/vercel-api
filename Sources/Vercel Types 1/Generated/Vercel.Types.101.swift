import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppTokens: Hashable, Sendable, JSON.Coded {
        @Named("crossInstallation")
        public var crossInstallation: Bool
        @Named("isStaticCredential")
        public var isStaticCredential: Bool
        @Named("supportsRefinement")
        public var supportsRefinement: Bool
        @Named("permissionsUrl")
        public var permissionsUrl: String?
        @Named("requiresReinstallation")
        public var requiresReinstallation: Bool?
        public var scopes: [String]?
        @Named("supportedAuthorizationDetails")
        public var supportedAuthorizationDetails: [String]?
        @Named("supportsResources")
        public var supportsResources: Bool?

        public init(
            crossInstallation: Bool,
            isStaticCredential: Bool,
            supportsRefinement: Bool,
            permissionsUrl: String? = nil,
            requiresReinstallation: Bool? = nil,
            scopes: [String]? = nil,
            supportedAuthorizationDetails: [String]? = nil,
            supportsResources: Bool? = nil
        ) {
            self.crossInstallation = crossInstallation
            self.isStaticCredential = isStaticCredential
            self.supportsRefinement = supportsRefinement
            self.permissionsUrl = permissionsUrl
            self.requiresReinstallation = requiresReinstallation
            self.scopes = scopes
            self.supportedAuthorizationDetails = supportedAuthorizationDetails
            self.supportsResources = supportsResources
        }
    }
}
