import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}
