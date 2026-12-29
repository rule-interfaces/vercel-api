import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake)
    public struct Next20: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("maximumOverdraft")
        public var maximumOverdraft: String?

        public init(enabled: Bool, maximumOverdraft: String? = nil) {
            self.enabled = enabled
            self.maximumOverdraft = maximumOverdraft
        }
    }
}
