import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchApprovePageIntegrityItemsReply: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var results: [Vercel.BatchApprovePageIntegrityItemsReply.Results]
        public var succeeded: Double

        public init(failed: Double, results: [Vercel.BatchApprovePageIntegrityItemsReply.Results], succeeded: Double) {
            self.failed = failed
            self.results = results
            self.succeeded = succeeded
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.ApprovalScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Kind {
    public var description: String { rawValue }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Kind {
    public var description: String { rawValue }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.Header {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.AllowlistScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.ApprovalScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("connectSrc") { return .connectSrc(try Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("script") { return .script(try Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("header") { return .header(try Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["error", "id"]) { return .error(try Vercel.BatchApprovePageIntegrityItemsReply.Results.Error.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.coder.json(value)
                case .header(let value): try Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.coder.json(value)
                case .connectSrc(let value): try Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.coder.json(value)
                case .error(let value): try Vercel.BatchApprovePageIntegrityItemsReply.Results.Error.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let kind: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var modifier: Vercel.Creator5
        public var status: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Status
        @Named("approvalScope")
        public var approvalScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.ApprovalScope?
        public var justification: String?

        public init(
            id: String,
            modifiedBy: String,
            modifier: Vercel.Creator5,
            status: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Status,
            approvalScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.ApprovalScope? = nil,
            justification: String? = nil
        ) {
            self.id = id
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.kind = .script
        }

        private init(
            id: String,
            kind: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Kind,
            modifiedBy: String,
            modifier: Vercel.Creator5,
            status: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.Status,
            approvalScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.Script.ApprovalScope?,
            justification: String?
        ) {
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var id: String
        public let kind: Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Kind
        public var status: Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Status
        public var justification: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: Vercel.Creator5?

        public init(
            hash: String,
            id: String,
            status: Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Status,
            justification: String? = nil,
            modifiedBy: String? = nil,
            modifier: Vercel.Creator5? = nil
        ) {
            self.hash = hash
            self.id = id
            self.status = status
            self.justification = justification
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.kind = .header
        }

        private init(
            hash: String,
            id: String,
            kind: Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Kind,
            status: Vercel.BatchApprovePageIntegrityItemsReply.Results.Header.Status,
            justification: String?,
            modifiedBy: String?,
            modifier: Vercel.Creator5?
        ) {
            self.hash = hash
            self.id = id
            self.kind = kind
            self.status = status
            self.justification = justification
            self.modifiedBy = modifiedBy
            self.modifier = modifier
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("allowlistScope")
        public var allowlistScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.AllowlistScope
        public var id: String
        public let kind: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var modifier: Vercel.Creator5
        public var status: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Status
        @Named("approvalScope")
        public var approvalScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.ApprovalScope?
        public var justification: String?

        public init(
            allowlistScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.AllowlistScope,
            id: String,
            modifiedBy: String,
            modifier: Vercel.Creator5,
            status: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Status,
            approvalScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.kind = .connectSrc
        }

        private init(
            allowlistScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.AllowlistScope,
            id: String,
            kind: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Kind,
            modifiedBy: String,
            modifier: Vercel.Creator5,
            status: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.Status,
            approvalScope: Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc.ApprovalScope?,
            justification: String?
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var error: Vercel.Error2
        public var id: String

        public init(error: Vercel.Error2, id: String) {
            self.error = error
            self.id = id
        }
    }
}

extension Vercel.BatchApprovePageIntegrityItemsReply {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case script(Vercel.BatchApprovePageIntegrityItemsReply.Results.Script)
        indirect case header(Vercel.BatchApprovePageIntegrityItemsReply.Results.Header)
        indirect case connectSrc(Vercel.BatchApprovePageIntegrityItemsReply.Results.ConnectSrc)
        indirect case error(Vercel.BatchApprovePageIntegrityItemsReply.Results.Error)
        case other(JSON)
    }
}
