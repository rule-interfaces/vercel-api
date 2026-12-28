import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriveFsCapabilities: Hashable, Sendable, JSON.Coded {
        @Named("maxFileSize")
        public var maxFileSize: Double
        public var writable: Bool

        public init(maxFileSize: Double, writable: Bool) {
            self.maxFileSize = maxFileSize
            self.writable = writable
        }
    }
}
