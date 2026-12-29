import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelVercelCiInvocationReply: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        public var cancellation: Vercel.Cancellation

        public init(invocationId: String, attempt: Double, cancellation: Vercel.Cancellation) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.cancellation = cancellation
        }
    }
}
