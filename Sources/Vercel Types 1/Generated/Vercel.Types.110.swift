public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base2: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Base.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}
