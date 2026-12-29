public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSessionSnapshotReply: Hashable, Sendable, JSON.Coded {
        public var snapshot: Vercel.Snapshot

        public init(snapshot: Vercel.Snapshot) {
            self.snapshot = snapshot
        }
    }
}
