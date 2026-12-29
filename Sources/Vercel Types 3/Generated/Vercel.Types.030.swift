public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDriveV1Reply: Hashable, Sendable, JSON.Coded {
        public var drive: Vercel.Drive

        public init(drive: Vercel.Drive) {
            self.drive = drive
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDriveSnapshotReply: Hashable, Sendable, JSON.Coded {
        public var snapshot: Vercel.DriveSnapshot

        public init(snapshot: Vercel.DriveSnapshot) {
            self.snapshot = snapshot
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDrivesV1Reply: Hashable, Sendable, JSON.Coded {
        public var drives: [Vercel.Drive]
        public var pagination: Vercel.Pagination2

        public init(drives: [Vercel.Drive], pagination: Vercel.Pagination2) {
            self.drives = drives
            self.pagination = pagination
        }
    }
}
