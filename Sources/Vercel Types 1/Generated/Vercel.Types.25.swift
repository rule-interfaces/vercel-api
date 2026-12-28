import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileTree: Hashable, Sendable, JSON.Coded {
        public var mode: Double
        public var name: String
        public var type: Vercel.FileTree.TypeValue
        public var children: [Vercel.FileTree]?
        @Named("contentType")
        public var contentType: String?
        public var uid: String?

        public init(mode: Double, name: String, type: Vercel.FileTree.TypeValue, children: [Vercel.FileTree]? = nil, contentType: String? = nil, uid: String? = nil) {
            self.mode = mode
            self.name = name
            self.type = type
            self.children = children
            self.contentType = contentType
            self.uid = uid
        }
    }
}

extension Vercel.FileTree.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "directory": .directory
            case "file": .file
            case "invalid": .invalid
            case "lambda": .lambda
            case "middleware": .middleware
            case "symlink": .symlink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .directory: "directory"
        case .file: "file"
        case .invalid: "invalid"
        case .lambda: "lambda"
        case .middleware: "middleware"
        case .symlink: "symlink"
        case .other(let value): value
        }
    }
}

extension Vercel.FileTree {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case directory
        case file
        case invalid
        case lambda
        case middleware
        case symlink
        case other(String)
    }
}
