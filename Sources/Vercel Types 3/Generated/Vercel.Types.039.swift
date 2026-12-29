import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolSettings: Hashable, Sendable, JSON.Coded {
        public var authentication: Vercel.Authentication?
        public var experimentation: Vercel.ProtocolSettings.Experimentation?

        public init(authentication: Vercel.Authentication? = nil, experimentation: Vercel.ProtocolSettings.Experimentation? = nil) {
            self.authentication = authentication
            self.experimentation = experimentation
        }
    }
}

extension Vercel.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experimentation: Hashable, Sendable, JSON.Coded {
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigSyncingEnabled")
        public var edgeConfigSyncingEnabled: Bool?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("globalConfigId")
        public var globalConfigId: String?
        @Named("globalConfigSyncingEnabled")
        public var globalConfigSyncingEnabled: Bool?

        public init(edgeConfigId: String? = nil, edgeConfigSyncingEnabled: Bool? = nil, edgeConfigTokenId: String? = nil, globalConfigId: String? = nil, globalConfigSyncingEnabled: Bool? = nil) {
            self.edgeConfigId = edgeConfigId
            self.edgeConfigSyncingEnabled = edgeConfigSyncingEnabled
            self.edgeConfigTokenId = edgeConfigTokenId
            self.globalConfigId = globalConfigId
            self.globalConfigSyncingEnabled = globalConfigSyncingEnabled
        }
    }
}
