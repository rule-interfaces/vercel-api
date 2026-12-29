import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Microfrontends2: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Microfrontends2.Object)
        indirect case mfeConfigUploadState(Vercel.Microfrontends2.MfeConfigUploadState)
        case other(JSON)
    }
}

extension Vercel.Microfrontends2.MfeConfigUploadState.IsDefaultApp {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.Microfrontends2.MfeConfigUploadState.MfeConfigUploadStateValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_config": .noConfig
            case "success": .success
            case "waiting_on_build": .waitingOnBuild
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noConfig: "no_config"
        case .success: "success"
        case .waitingOnBuild: "waiting_on_build"
        case .other(let value): value
        }
    }
}

extension Vercel.Microfrontends2.MfeConfigUploadState {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Microfrontends2.MfeConfigUploadState {
    public enum MfeConfigUploadStateValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noConfig
        case success
        case waitingOnBuild
        case other(String)
    }
}

extension Vercel.Microfrontends2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["isDefaultApp"] == .bool(true) { return .mfeConfigUploadState(try Vercel.Microfrontends2.MfeConfigUploadState.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["defaultAppProjectName", "groupIds"]) { return .object(try Vercel.Microfrontends2.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Microfrontends2.Object.coder.json(value)
                case .mfeConfigUploadState(let value): try Vercel.Microfrontends2.MfeConfigUploadState.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Microfrontends2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("defaultAppProjectName")
        public var defaultAppProjectName: String
        @Named("groupIds")
        public var groupIds: [String]
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?

        public init(defaultAppProjectName: String, groupIds: [String], defaultRoute: String? = nil, isDefaultApp: Bool? = nil) {
            self.defaultAppProjectName = defaultAppProjectName
            self.groupIds = groupIds
            self.defaultRoute = defaultRoute
            self.isDefaultApp = isDefaultApp
        }
    }
}

extension Vercel.Microfrontends2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfeConfigUploadState: Hashable, Sendable, JSON.Coded {
        @Named("defaultAppProjectName")
        public var defaultAppProjectName: String
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: Vercel.Microfrontends2.MfeConfigUploadState.IsDefaultApp
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("mfeConfigUploadState")
        public var mfeConfigUploadState: Vercel.Microfrontends2.MfeConfigUploadState.MfeConfigUploadStateValue?

        public init(
            defaultAppProjectName: String,
            groupIds: [String],
            defaultRoute: String? = nil,
            mfeConfigUploadState: Vercel.Microfrontends2.MfeConfigUploadState.MfeConfigUploadStateValue? = nil
        ) {
            self.defaultAppProjectName = defaultAppProjectName
            self.groupIds = groupIds
            self.defaultRoute = defaultRoute
            self.mfeConfigUploadState = mfeConfigUploadState
            self.isDefaultApp = .`true`
        }

        private init(
            defaultAppProjectName: String,
            groupIds: [String],
            isDefaultApp: Vercel.Microfrontends2.MfeConfigUploadState.IsDefaultApp,
            defaultRoute: String?,
            mfeConfigUploadState: Vercel.Microfrontends2.MfeConfigUploadState.MfeConfigUploadStateValue?
        ) {
            self.defaultAppProjectName = defaultAppProjectName
            self.groupIds = groupIds
            self.isDefaultApp = isDefaultApp
            self.defaultRoute = defaultRoute
            self.mfeConfigUploadState = mfeConfigUploadState
        }
    }
}
