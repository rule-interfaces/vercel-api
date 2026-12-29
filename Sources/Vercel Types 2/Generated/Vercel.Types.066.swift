public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var snapshot: String?
        public var mode: Vercel.Mounts.Mode?

        public init(drive: String, snapshot: String? = nil, mode: Vercel.Mounts.Mode? = nil) {
            self.drive = drive
            self.snapshot = snapshot
            self.mode = mode
        }
    }
}

extension Vercel.Mounts.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "snapshot": .snapshot
            case "read-write": .readWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .snapshot: "snapshot"
        case .readWrite: "read-write"
        case .other(let value): value
        }
    }
}

extension Vercel.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case readWrite
        case other(String)
    }
}
