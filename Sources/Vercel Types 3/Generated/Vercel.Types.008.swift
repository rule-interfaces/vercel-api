import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output3: Hashable, Sendable, JSON.Coded {
        public var metrics: Vercel.Output3.Metrics?

        public init(metrics: Vercel.Output3.Metrics? = nil) {
            self.metrics = metrics
        }
    }
}

extension Vercel.Output3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        @Named("CLS")
        public var cls: Vercel.CLS
        @Named("FCP")
        public var fcp: Vercel.CLS
        @Named("LCP")
        public var lcp: Vercel.CLS
        @Named("TBT")
        public var tbt: Vercel.CLS
        @Named("virtualExperienceScore")
        public var virtualExperienceScore: Vercel.CLS?

        public init(cls: Vercel.CLS, fcp: Vercel.CLS, lcp: Vercel.CLS, tbt: Vercel.CLS, virtualExperienceScore: Vercel.CLS? = nil) {
            self.cls = cls
            self.fcp = fcp
            self.lcp = lcp
            self.tbt = tbt
            self.virtualExperienceScore = virtualExperienceScore
        }
    }
}
