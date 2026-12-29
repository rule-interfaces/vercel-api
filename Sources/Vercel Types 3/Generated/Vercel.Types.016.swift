import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects3: Hashable, Sendable, JSON.Coded {
        public var label: String?
        @Named("customAllow")
        public var customAllow: [Vercel.Projects3.CustomAllow]?

        public init(label: String? = nil, customAllow: [Vercel.Projects3.CustomAllow]? = nil) {
            self.label = label
            self.customAllow = customAllow
        }
    }
}

extension Vercel.Projects3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var to: Vercel.To2
        public var from: Vercel.To2

        public init(to: Vercel.To2, from: Vercel.To2) {
            self.to = to
            self.from = from
        }
    }
}
