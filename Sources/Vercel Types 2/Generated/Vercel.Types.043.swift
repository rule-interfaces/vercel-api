import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options3: Hashable, Sendable, JSON.Coded {
        @Named("disableOverrides")
        public var disableOverrides: Bool?
        @Named("localProxyPort")
        public var localProxyPort: Double?

        public init(disableOverrides: Bool? = nil, localProxyPort: Double? = nil) {
            self.disableOverrides = disableOverrides
            self.localProxyPort = localProxyPort
        }
    }
}
