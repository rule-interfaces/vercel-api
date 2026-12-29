import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrImageDetail: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var id: String
        public var kind: Vercel.VcrImageDetail.Kind
        public var layers: [Vercel.VcrImageLayer]
        @Named("manifestDigest")
        public var manifestDigest: String
        @Named("repositoryId")
        public var repositoryId: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var tags: [String]
        public var arch: String?
        public var platform: String?
        @Named("pushedBy")
        public var pushedBy: String?
        public var status: Vercel.VcrImageDetail.Status?

        public init(
            createdAt: String,
            id: String,
            kind: Vercel.VcrImageDetail.Kind,
            layers: [Vercel.VcrImageLayer],
            manifestDigest: String,
            repositoryId: String,
            sizeInBytes: Double,
            tags: [String],
            arch: String? = nil,
            platform: String? = nil,
            pushedBy: String? = nil,
            status: Vercel.VcrImageDetail.Status? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.kind = kind
            self.layers = layers
            self.manifestDigest = manifestDigest
            self.repositoryId = repositoryId
            self.sizeInBytes = sizeInBytes
            self.tags = tags
            self.arch = arch
            self.platform = platform
            self.pushedBy = pushedBy
            self.status = status
        }
    }
}

extension Vercel.VcrImageDetail.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "artifact": .artifact
            case "attestation": .attestation
            case "index": .index
            case "manifest": .manifest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .artifact: "artifact"
        case .attestation: "attestation"
        case .index: "index"
        case .manifest: "manifest"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "errored": .errored
            case "preparing": .preparing
            case "ready": .ready
            case "unoptimized": .unoptimized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errored: "errored"
        case .preparing: "preparing"
        case .ready: "ready"
        case .unoptimized: "unoptimized"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageDetail {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case artifact
        case attestation
        case index
        case manifest
        case other(String)
    }
}

extension Vercel.VcrImageDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errored
        case preparing
        case ready
        case unoptimized
        case other(String)
    }
}
