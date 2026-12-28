import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrTag: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("imageId")
        public var imageId: String
        public var kind: Vercel.VcrTag.Kind
        @Named("manifestDigest")
        public var manifestDigest: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var tag: String
        @Named("updatedAt")
        public var updatedAt: String
        public var arch: String?
        public var platform: String?
        @Named("pushedBy")
        public var pushedBy: String?
        public var status: Vercel.VcrTag.Status?

        public init(
            createdAt: String,
            imageId: String,
            kind: Vercel.VcrTag.Kind,
            manifestDigest: String,
            sizeInBytes: Double,
            tag: String,
            updatedAt: String,
            arch: String? = nil,
            platform: String? = nil,
            pushedBy: String? = nil,
            status: Vercel.VcrTag.Status? = nil
        ) {
            self.createdAt = createdAt
            self.imageId = imageId
            self.kind = kind
            self.manifestDigest = manifestDigest
            self.sizeInBytes = sizeInBytes
            self.tag = tag
            self.updatedAt = updatedAt
            self.arch = arch
            self.platform = platform
            self.pushedBy = pushedBy
            self.status = status
        }
    }
}

extension Vercel.VcrTag.Kind {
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

extension Vercel.VcrTag.Status {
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

extension Vercel.VcrTag {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case artifact
        case attestation
        case index
        case manifest
        case other(String)
    }
}

extension Vercel.VcrTag {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errored
        case preparing
        case ready
        case unoptimized
        case other(String)
    }
}
