import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum ProjectAccess: Hashable, Sendable, JSON.Coded {
        indirect case all(Vercel.ProjectAccess.All)
        indirect case some(Vercel.ProjectAccess.Some)
        case other(JSON)
    }
}

extension Vercel.ProjectAccess.All.Access {
    public var description: String { rawValue }
}

extension Vercel.ProjectAccess.All.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension Vercel.ProjectAccess.All {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension Vercel.ProjectAccess.All {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension Vercel.ProjectAccess.Some.Access {
    public var description: String { rawValue }
}

extension Vercel.ProjectAccess.Some.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension Vercel.ProjectAccess.Some {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case some
    }
}

extension Vercel.ProjectAccess.Some {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension Vercel.ProjectAccess {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["access"] == .string("some") { return .some(try Vercel.ProjectAccess.Some.coder.parse(json: json)) }
                if json.isObject && json["access"] == .string("all") { return .all(try Vercel.ProjectAccess.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try Vercel.ProjectAccess.All.coder.json(value)
                case .some(let value): try Vercel.ProjectAccess.Some.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let access: Vercel.ProjectAccess.All.Access
        @Named("managedBy")
        public var managedBy: Vercel.ProjectAccess.All.ManagedBy

        public init(managedBy: Vercel.ProjectAccess.All.ManagedBy) {
            self.managedBy = managedBy
            self.access = .all
        }

        private init(access: Vercel.ProjectAccess.All.Access, managedBy: Vercel.ProjectAccess.All.ManagedBy) {
            self.access = access
            self.managedBy = managedBy
        }
    }
}

extension Vercel.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Some: Hashable, Sendable, JSON.Coded {
        public let access: Vercel.ProjectAccess.Some.Access
        @Named("projectIds")
        public var projectIds: [String]
        @Named("managedBy")
        public var managedBy: Vercel.ProjectAccess.Some.ManagedBy

        public init(projectIds: [String], managedBy: Vercel.ProjectAccess.Some.ManagedBy) {
            self.projectIds = projectIds
            self.managedBy = managedBy
            self.access = .some
        }

        private init(access: Vercel.ProjectAccess.Some.Access, projectIds: [String], managedBy: Vercel.ProjectAccess.Some.ManagedBy) {
            self.access = access
            self.projectIds = projectIds
            self.managedBy = managedBy
        }
    }
}
