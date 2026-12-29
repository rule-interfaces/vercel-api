public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.start = start
            self.end = end
        }
    }
}
