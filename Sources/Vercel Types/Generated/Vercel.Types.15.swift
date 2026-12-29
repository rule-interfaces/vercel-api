public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSandboxesSessionsBySessionIdSnapshotV2Reply: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session
        public var snapshot: Vercel.Snapshot

        @inline(never)
        public init(session: Vercel.Session, snapshot: Vercel.Snapshot) {
            self.session = session
            self.snapshot = snapshot
        }
    }
}
