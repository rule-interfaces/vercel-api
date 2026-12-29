public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}
