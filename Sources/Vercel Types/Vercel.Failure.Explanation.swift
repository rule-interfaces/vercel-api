import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: Vercel.Failure.Detail?

        public init(error: Vercel.Failure.Detail? = nil) {
            self.error = error
        }
    }
}
