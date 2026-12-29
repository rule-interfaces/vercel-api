import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}
