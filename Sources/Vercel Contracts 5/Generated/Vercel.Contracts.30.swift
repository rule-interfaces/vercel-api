import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                name: String,
                _ query: VercelContracts5.V1.Drives.Fs.Batch.Request.CreateQuery,
                _ request: VercelContracts5.V1.Drives.Fs.Batch.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Batch.Reply.Create
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch: HTTP.Interface {}

extension VercelContracts5.V1.Drives.Fs.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "fs/batch"
        HTTP.Query.form(VercelContracts5.V1.Drives.Fs.Batch.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Drives.Fs.Batch.Request.Create.self)
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch {
    public enum Request {}
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ops: [VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops]
        @Named("ifRevision")
        public var ifRevision: String?
        public var flush: Bool?

        public init(ops: [VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops], ifRevision: String? = nil, flush: Bool? = nil) {
            self.ops = ops
            self.ifRevision = ifRevision
            self.flush = flush
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch {
    public enum Reply {}
}

extension VercelContracts5.V1.Drives.Fs.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var revision: String?

        public init(revision: String? = nil) {
            self.revision = revision
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write.Op {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case write
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm.Op {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rm
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename.Op {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rename
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir.Op {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mkdir
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("write") { return .write(try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write.coder.parse(json: json)) }
                if json.isObject && json["op"] == .string("rename") { return .rename(try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename.coder.parse(json: json)) }
                if json.isObject && json["op"] == .string("rm") { return .rm(try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm.coder.parse(json: json)) }
                if json.isObject && json["op"] == .string("mkdir") { return .mkdir(try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .write(let value): try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write.coder.json(value)
                case .rm(let value): try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm.coder.json(value)
                case .rename(let value): try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename.coder.json(value)
                case .mkdir(let value): try VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Write: Hashable, Sendable, JSON.Coded {
        public let op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write.Op
        public var path: String
        public var content: String
        public var mode: String?

        public init(path: String, content: String, mode: String? = nil) {
            self.path = path
            self.content = content
            self.mode = mode
            self.op = .write
        }

        private init(op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write.Op, path: String, content: String, mode: String?) {
            self.op = op
            self.path = path
            self.content = content
            self.mode = mode
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rm: Hashable, Sendable, JSON.Coded {
        public let op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm.Op
        public var path: String
        public var recursive: Bool?

        public init(path: String, recursive: Bool? = nil) {
            self.path = path
            self.recursive = recursive
            self.op = .rm
        }

        private init(op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm.Op, path: String, recursive: Bool?) {
            self.op = op
            self.path = path
            self.recursive = recursive
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public let op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename.Op
        public var from: String
        public var to: String

        public init(from: String, to: String) {
            self.from = from
            self.to = to
            self.op = .rename
        }

        private init(op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename.Op, from: String, to: String) {
            self.op = op
            self.from = from
            self.to = to
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mkdir: Hashable, Sendable, JSON.Coded {
        public let op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir.Op
        public var path: String
        public var parents: Bool?
        public var mode: String?

        public init(path: String, parents: Bool? = nil, mode: String? = nil) {
            self.path = path
            self.parents = parents
            self.mode = mode
            self.op = .mkdir
        }

        private init(op: VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir.Op, path: String, parents: Bool?, mode: String?) {
            self.op = op
            self.path = path
            self.parents = parents
            self.mode = mode
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Batch.Request.Create {
    public enum Ops: Hashable, Sendable, JSON.Coded {
        indirect case write(VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Write)
        indirect case rm(VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rm)
        indirect case rename(VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Rename)
        indirect case mkdir(VercelContracts5.V1.Drives.Fs.Batch.Request.Create.Ops.Mkdir)
        case other(JSON)
    }
}
