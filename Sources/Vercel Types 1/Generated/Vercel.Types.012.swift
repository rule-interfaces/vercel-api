import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: Vercel.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: Vercel.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension Vercel.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}
