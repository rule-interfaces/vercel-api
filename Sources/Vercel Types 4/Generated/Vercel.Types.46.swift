public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: Vercel.UiDisabled?
        public var hidden: Vercel.UiDisabled?

        public init(label: String, value: String, description: String? = nil, disabled: Vercel.UiDisabled? = nil, hidden: Vercel.UiDisabled? = nil) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}
