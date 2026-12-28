import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriveFsStat: Hashable, Sendable, JSON.Coded {
        public var mode: Double
        public var mtime: Double
        public var path: String
        public var size: Double
        public var type: Vercel.DriveFsStat.TypeValue
        @Named("linkTarget")
        public var linkTarget: String?

        public init(mode: Double, mtime: Double, path: String, size: Double, type: Vercel.DriveFsStat.TypeValue, linkTarget: String? = nil) {
            self.mode = mode
            self.mtime = mtime
            self.path = path
            self.size = size
            self.type = type
            self.linkTarget = linkTarget
        }
    }
}

extension Vercel.DriveFsStat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dir": .dir
            case "file": .file
            case "other": .other
            case "symlink": .symlink
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dir: "dir"
        case .file: "file"
        case .other: "other"
        case .symlink: "symlink"
        case .otherValue(let value): value
        }
    }
}

extension Vercel.DriveFsStat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dir
        case file
        case other
        case symlink
        case otherValue(String)
    }
}
