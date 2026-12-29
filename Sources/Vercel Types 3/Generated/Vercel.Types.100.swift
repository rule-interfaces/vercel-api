import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTokens: Hashable, Sendable, JSON.Coded {
        @Named("crossInstallation")
        public var crossInstallation: Bool
        @Named("isStaticCredential")
        public var isStaticCredential: Bool
        @Named("supportsRefinement")
        public var supportsRefinement: Bool
        @Named("manualCredentialInput")
        public var manualCredentialInput: Bool?
        public var scopes: [String]?
        @Named("supportedAuthorizationDetails")
        public var supportedAuthorizationDetails: [String]?
        @Named("supportsResources")
        public var supportsResources: Bool?

        public init(
            crossInstallation: Bool,
            isStaticCredential: Bool,
            supportsRefinement: Bool,
            manualCredentialInput: Bool? = nil,
            scopes: [String]? = nil,
            supportedAuthorizationDetails: [String]? = nil,
            supportsResources: Bool? = nil
        ) {
            self.crossInstallation = crossInstallation
            self.isStaticCredential = isStaticCredential
            self.supportsRefinement = supportsRefinement
            self.manualCredentialInput = manualCredentialInput
            self.scopes = scopes
            self.supportedAuthorizationDetails = supportedAuthorizationDetails
            self.supportsResources = supportsResources
        }
    }
}
