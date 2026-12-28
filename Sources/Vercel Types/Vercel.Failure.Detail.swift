import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Detail: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?

        public init(code: String? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
