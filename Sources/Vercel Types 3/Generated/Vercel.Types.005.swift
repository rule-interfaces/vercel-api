import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statistics: Hashable, Sendable, JSON.Coded {
        @Named("elapsedMs")
        public var elapsedMs: Double
        @Named("databaseElapsedMs")
        public var databaseElapsedMs: Double
        @Named("rowsRead")
        public var rowsRead: Double
        @Named("bytesRead")
        public var bytesRead: Double

        public init(elapsedMs: Double, databaseElapsedMs: Double, rowsRead: Double, bytesRead: Double) {
            self.elapsedMs = elapsedMs
            self.databaseElapsedMs = databaseElapsedMs
            self.rowsRead = rowsRead
            self.bytesRead = bytesRead
        }
    }
}
