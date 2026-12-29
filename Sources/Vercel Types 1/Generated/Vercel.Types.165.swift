public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var env: String
        public let format: Vercel.Bindings.Format
        public var service: String
        public var type: String?

        public init(env: String, service: String, type: String? = nil) {
            self.env = env
            self.service = service
            self.type = type
            self.format = .url
        }

        private init(env: String, format: Vercel.Bindings.Format, service: String, type: String?) {
            self.env = env
            self.format = format
            self.service = service
            self.type = type
        }
    }
}

extension Vercel.Bindings.Format {
    public var description: String { rawValue }
}

extension Vercel.Bindings {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
