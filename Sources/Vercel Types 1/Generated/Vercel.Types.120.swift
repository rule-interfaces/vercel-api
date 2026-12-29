import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Items.TypeValue
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?

        public init(default: String? = nil, description: String? = nil, enum: [String]? = nil, maxLength: Double? = nil, minLength: Double? = nil, pattern: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.type = .string
        }

        private init(type: Vercel.Items.TypeValue, default: String?, description: String?, enum: [String]?, maxLength: Double?, minLength: Double?, pattern: String?) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
        }
    }
}

extension Vercel.Items.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
