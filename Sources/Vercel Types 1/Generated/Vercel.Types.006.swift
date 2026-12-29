import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CLS: Hashable, Sendable, JSON.Coded {
        public let source: Vercel.CLS.Source
        @Named("previousValue")
        public var previousValue: Double?
        public var value: Double?

        public init(previousValue: Double? = nil, value: Double? = nil) {
            self.previousValue = previousValue
            self.value = value
            self.source = .webVitals
        }

        private init(source: Vercel.CLS.Source, previousValue: Double?, value: Double?) {
            self.source = source
            self.previousValue = previousValue
            self.value = value
        }
    }
}

extension Vercel.CLS.Source {
    public var description: String { rawValue }
}

extension Vercel.CLS {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webVitals = "web-vitals"
    }
}
