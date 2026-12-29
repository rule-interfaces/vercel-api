import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data4: Hashable, Sendable, JSON.Coded {
        @Named("attributeKey")
        public var attributeKey: String
        @Named("entityKind")
        public var entityKind: String
        public var label: String
        public var value: String

        public init(attributeKey: String, entityKind: String, label: String, value: String) {
            self.attributeKey = attributeKey
            self.entityKind = entityKind
            self.label = label
            self.value = value
        }
    }
}
