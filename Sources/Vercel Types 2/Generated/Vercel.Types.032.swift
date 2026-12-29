import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Microfrontends: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Microfrontends.Object)
        indirect case doNotInheritDefaultAppManagedRules(Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules)
        indirect case object2(Vercel.Microfrontends.Object2)
        case other(JSON)
    }
}

extension Vercel.Microfrontends.Object.Enabled {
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

extension Vercel.Microfrontends.Object.IsDefaultApp {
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

extension Vercel.Microfrontends.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Microfrontends.Object {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled {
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

extension Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Microfrontends.Object2.Enabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Vercel.Microfrontends.Object2 {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension Vercel.Microfrontends {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) && json["isDefaultApp"] == .bool(true) { return .object(try Vercel.Microfrontends.Object.coder.parse(json: json)) }
                if json.isObject && json["enabled"] == .bool(true) { return .doNotInheritDefaultAppManagedRules(try Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.parse(json: json)) }
                if json.isObject && json["enabled"] == .bool(false) { return .object2(try Vercel.Microfrontends.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Microfrontends.Object.coder.json(value)
                case .doNotInheritDefaultAppManagedRules(let value): try Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.json(value)
                case .object2(let value): try Vercel.Microfrontends.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: Vercel.Microfrontends.Object.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: Vercel.Microfrontends.Object.IsDefaultApp
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?

        public init(groupIds: [String], updatedAt: Double, defaultRoute: String? = nil, freeProjectForLegacyLimits: Bool? = nil) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.enabled = .`true`
            self.isDefaultApp = .`true`
        }

        private init(
            enabled: Vercel.Microfrontends.Object.Enabled,
            groupIds: [String],
            isDefaultApp: Vercel.Microfrontends.Object.IsDefaultApp,
            updatedAt: Double,
            defaultRoute: String?,
            freeProjectForLegacyLimits: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.isDefaultApp = isDefaultApp
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}

extension Vercel.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoNotInheritDefaultAppManagedRules: Hashable, Sendable, JSON.Coded {
        public let enabled: Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("doNotInheritDefaultAppManagedRules")
        public var doNotInheritDefaultAppManagedRules: Bool?
        @Named("doNotRouteWithMicrofrontendsRouting")
        public var doNotRouteWithMicrofrontendsRouting: Bool?
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?
        @Named("routeObservabilityToThisProject")
        public var routeObservabilityToThisProject: Bool?

        public init(
            groupIds: [String],
            updatedAt: Double,
            defaultRoute: String? = nil,
            doNotInheritDefaultAppManagedRules: Bool? = nil,
            doNotRouteWithMicrofrontendsRouting: Bool? = nil,
            freeProjectForLegacyLimits: Bool? = nil,
            inheritStandardProtectionAsAll: Bool? = nil,
            isDefaultApp: Bool? = nil,
            routeObservabilityToThisProject: Bool? = nil
        ) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
            self.isDefaultApp = isDefaultApp
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
            self.enabled = .`true`
        }

        private init(
            enabled: Vercel.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled,
            groupIds: [String],
            updatedAt: Double,
            defaultRoute: String?,
            doNotInheritDefaultAppManagedRules: Bool?,
            doNotRouteWithMicrofrontendsRouting: Bool?,
            freeProjectForLegacyLimits: Bool?,
            inheritStandardProtectionAsAll: Bool?,
            isDefaultApp: Bool?,
            routeObservabilityToThisProject: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
            self.isDefaultApp = isDefaultApp
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
        }
    }
}

extension Vercel.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public let enabled: Vercel.Microfrontends.Object2.Enabled
        @Named("groupIds")
        public var groupIds: [JSON]
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?

        public init(groupIds: [JSON], updatedAt: Double, freeProjectForLegacyLimits: Bool? = nil) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.enabled = .`false`
        }

        private init(enabled: Vercel.Microfrontends.Object2.Enabled, groupIds: [JSON], updatedAt: Double, freeProjectForLegacyLimits: Bool?) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}
