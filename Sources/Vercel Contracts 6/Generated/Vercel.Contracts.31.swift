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

extension VercelContracts6.V1.Integrations.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: VercelContracts6.V1.Integrations.Configuration.Products.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Configuration.Products.Reply.List
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.Configuration.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/configuration"
        \.id
        "products"
        HTTP.Query.form(VercelContracts6.V1.Integrations.Configuration.Products.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Configuration
        public var integration: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Integration
        public var products: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products]

        public init(
            configuration: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Configuration,
            integration: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Integration,
            products: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products]
        ) {
            self.configuration = configuration
            self.integration = integration
            self.products = products
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toggle
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items.TypeValue
        public var `default`: Double?
        public var description: String?
        @Named("exclusiveMaximum")
        public var exclusiveMaximum: Double?
        @Named("exclusiveMinimum")
        public var exclusiveMinimum: Double?
        public var maximum: Double?
        public var minimum: Double?

        public init(default: Double? = nil, description: String? = nil, exclusiveMaximum: Double? = nil, exclusiveMinimum: Double? = nil, maximum: Double? = nil, minimum: Double? = nil) {
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
            self.type = .number
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items.TypeValue,
            default: Double?,
            description: String?,
            exclusiveMaximum: Double?,
            exclusiveMinimum: Double?,
            maximum: Double?,
            minimum: Double?
        ) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slider
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case select
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radioButton = "radio-button"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items.TypeValue
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?

        public init(default: String? = nil, description: String? = nil, enum: [String]? = nil, maxLength: Double? = nil, minLength: Double? = nil, pattern: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.type = .string
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items.TypeValue,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?
        ) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiSelect = "multi-select"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) {
                    return .label(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden?

        public init(
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden? = nil
        ) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelRegion = "vercel-region"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum UiOptions: Hashable, Sendable, JSON.Coded {
        indirect case label(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Label)
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) {
                    return .label(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden?

        public init(
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden? = nil
        ) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items.TypeValue
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?

        public init(default: String? = nil, description: String? = nil, enum: [String]? = nil, maxLength: Double? = nil, minLength: Double? = nil, pattern: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.type = .string
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items.TypeValue,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?
        ) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiVercelRegion = "multi-vercel-region"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiOptions: Hashable, Sendable, JSON.Coded {
        indirect case label(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label)
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) {
                    return .label(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled?
        public var hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden?

        public init(
            value: String,
            description: String? = nil,
            disabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled? = nil,
            hidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden? = nil
        ) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCountry = "vercel-country"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum UiOptions: Hashable, Sendable, JSON.Coded {
        indirect case label(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Label)
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domain
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.GitProviders {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum GitProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitNamespace = "git-namespace"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("slider") {
                    return .slider(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("multi-select") {
                    return .multiSelect(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("multi-vercel-region") {
                    return .multiVercelRegion(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("select") {
                    return .select(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("radio-button") {
                    return .radioButton(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("vercel-region") {
                    return .vercelRegion(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("vercel-country") {
                    return .vercelCountry(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("input") {
                    return .input(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("number") && json["ui:control"] == .string("input") {
                    return .exclusiveMaximum(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("boolean") && json["ui:control"] == .string("toggle") {
                    return .toggle(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("domain") {
                    return .domain(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("git-namespace") {
                    return .gitNamespace(try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .input(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.coder.json(value)
                case .exclusiveMaximum(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.coder.json(value)
                case .toggle(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.coder.json(value)
                case .slider(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.coder.json(value)
                case .select(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.coder.json(value)
                case .radioButton(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.coder.json(value)
                case .multiSelect(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.coder.json(value)
                case .vercelRegion(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.coder.json(value)
                case .multiVercelRegion(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.coder.json(value)
                case .vercelCountry(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.coder.json(value)
                case .domain(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.coder.json(value)
                case .gitNamespace(let value): try VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiControl
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly?

        public init(
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .input
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiControl,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExclusiveMaximum: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiControl
        public var `default`: Double?
        public var description: String?
        @Named("exclusiveMaximum")
        public var exclusiveMaximum: Double?
        @Named("exclusiveMinimum")
        public var exclusiveMinimum: Double?
        public var maximum: Double?
        public var minimum: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly?

        public init(
            default: Double? = nil,
            description: String? = nil,
            exclusiveMaximum: Double? = nil,
            exclusiveMinimum: Double? = nil,
            maximum: Double? = nil,
            minimum: Double? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .number
            self.uiControl = .input
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiControl,
            default: Double?,
            description: String?,
            exclusiveMaximum: Double?,
            exclusiveMinimum: Double?,
            maximum: Double?,
            minimum: Double?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Toggle: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiControl
        public var `default`: Bool?
        public var description: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly?

        public init(
            default: Bool? = nil,
            description: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
            self.type = .boolean
            self.uiControl = .toggle
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiControl,
            default: Bool?,
            description: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slider: Hashable, Sendable, JSON.Coded {
        public var items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiControl
        @Named("ui:steps")
        public var uiSteps: [Double]
        public var `default`: [Double]?
        public var description: String?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly?

        public init(
            items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items,
            uiSteps: [Double],
            default: [Double]? = nil,
            description: String? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly? = nil
        ) {
            self.items = items
            self.uiSteps = uiSteps
            self.`default` = `default`
            self.description = description
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
            self.type = .array
            self.uiControl = .slider
        }

        private init(
            items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.Items,
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiControl,
            uiSteps: [Double],
            default: [Double]?,
            description: String?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider.UiReadOnly?
        ) {
            self.items = items
            self.type = type
            self.uiControl = uiControl
            self.uiSteps = uiSteps
            self.`default` = `default`
            self.description = description
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Select: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly?

        public init(
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .select
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiControl,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadioButton: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly?

        public init(
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .radioButton
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiControl,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiSelect: Hashable, Sendable, JSON.Coded {
        public var items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions]
        public var `default`: [String]?
        public var description: String?
        public var example: [String]?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly?

        public init(
            items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions],
            default: [String]? = nil,
            description: String? = nil,
            example: [String]? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly? = nil
        ) {
            self.items = items
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .array
            self.uiControl = .multiSelect
        }

        private init(
            items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.Items,
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiControl,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiOptions],
            default: [String]?,
            description: String?,
            example: [String]?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect.UiReadOnly?
        ) {
            self.items = items
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRegion: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly?

        public init(
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .vercelRegion
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiControl,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiVercelRegion: Hashable, Sendable, JSON.Coded {
        public var items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions]
        public var `default`: [String]?
        public var description: String?
        public var example: [String]?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly?

        public init(
            items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions],
            default: [String]? = nil,
            description: String? = nil,
            example: [String]? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly? = nil
        ) {
            self.items = items
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .array
            self.uiControl = .multiVercelRegion
        }

        private init(
            items: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.Items,
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiControl,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiOptions],
            default: [String]?,
            description: String?,
            example: [String]?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly?
        ) {
            self.items = items
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCountry: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly?

        public init(
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .vercelCountry
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiControl,
            uiOptions: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiControl
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly?

        public init(
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .domain
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiControl,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitNamespace: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiControl
        public var description: String?
        @Named("git:providers")
        public var gitProviders: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.GitProviders]?
        @Named("ui:description")
        public var uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly?

        public init(
            description: String? = nil,
            gitProviders: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.GitProviders]? = nil,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription? = nil,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled? = nil,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiFormattedValue? = nil,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly? = nil
        ) {
            self.description = description
            self.gitProviders = gitProviders
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .gitNamespace
        }

        private init(
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.TypeValue,
            uiControl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiControl,
            description: String?,
            gitProviders: [VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.GitProviders]?,
            uiDescription: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDescription?,
            uiDisabled: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiDisabled?,
            uiFormattedValue: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiFormattedValue?,
            uiHidden: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.description = description
            self.gitProviders = gitProviders
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case input(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Input)
        indirect case exclusiveMaximum(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.ExclusiveMaximum)
        indirect case toggle(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Toggle)
        indirect case slider(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Slider)
        indirect case select(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Select)
        indirect case radioButton(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.RadioButton)
        indirect case multiSelect(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiSelect)
        indirect case vercelRegion(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelRegion)
        indirect case multiVercelRegion(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.MultiVercelRegion)
        indirect case vercelCountry(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.VercelCountry)
        indirect case domain(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.Domain)
        indirect case gitNamespace(VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties.GitNamespace)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.PrimaryProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "checks": .checks
            case "experimentation": .experimentation
            case "logDrain": .logDrain
            case "messaging": .messaging
            case "observability": .observability
            case "other": .other
            case "storage": .storage
            case "traceDrain": .traceDrain
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .checks: "checks"
        case .experimentation: "experimentation"
        case .logDrain: "logDrain"
        case .messaging: "messaging"
        case .observability: "observability"
        case .other: "other"
        case .storage: "storage"
        case .traceDrain: "traceDrain"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Ai.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Ai {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Checks.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Checks {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Messaging.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Messaging {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Observability.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Observability {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Other.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Other {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repl: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("supportsReadOnlyMode")
        public var supportsReadOnlyMode: Bool
        @Named("welcomeMessage")
        public var welcomeMessage: String?

        public init(enabled: Bool, supportsReadOnlyMode: Bool, welcomeMessage: String? = nil) {
            self.enabled = enabled
            self.supportsReadOnlyMode = supportsReadOnlyMode
            self.welcomeMessage = welcomeMessage
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Video.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Video {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Workflow.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Workflow {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ai: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Ai.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Ai.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication.Status
        @Named("appUrlRegistrationSupport")
        public var appUrlRegistrationSupport: Bool?

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication.Status, appUrlRegistrationSupport: Bool? = nil) {
            self.status = status
            self.appUrlRegistrationSupport = appUrlRegistrationSupport
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Checks.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Checks.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experimentation: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation.Status
        @Named("edgeConfigSyncingSupport")
        public var edgeConfigSyncingSupport: Bool?

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation.Status, edgeConfigSyncingSupport: Bool? = nil) {
            self.status = status
            self.edgeConfigSyncingSupport = edgeConfigSyncingSupport
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogDrain: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Status
        public var endpoint: String
        public var format: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Format
        public var headers: [String: String]?

        public init(
            status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Status,
            endpoint: String,
            format: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Format,
            headers: [String: String]? = nil
        ) {
            self.status = status
            self.endpoint = endpoint
            self.format = format
            self.headers = headers
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messaging: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Messaging.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Messaging.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Observability.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Observability.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Other: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Other.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Other.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Storage: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Status
        public var repl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Repl?

        public init(
            status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Status,
            repl: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Repl? = nil
        ) {
            self.status = status
            self.repl = repl
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceDrain: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Status
        public var endpoint: String
        public var format: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Format
        public var headers: [String: String]?

        public init(
            status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Status,
            endpoint: String,
            format: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Format,
            headers: [String: String]? = nil
        ) {
            self.status = status
            self.endpoint = endpoint
            self.format = format
            self.headers = headers
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Video.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Video.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Workflow.Status

        public init(status: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Workflow.Status) {
            self.status = status
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchema: Hashable, Sendable, JSON.Coded {
        public var properties: [String: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties]
        public let type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.TypeValue
        public var required: [String]?
        @Named("ui:order")
        public var uiOrder: [String]?

        public init(properties: [String: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties], required: [String]? = nil, uiOrder: [String]? = nil) {
            self.properties = properties
            self.required = required
            self.uiOrder = uiOrder
            self.type = .object
        }

        private init(
            properties: [String: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.Properties],
            type: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema.TypeValue,
            required: [String]?,
            uiOrder: [String]?
        ) {
            self.properties = properties
            self.type = type
            self.required = required
            self.uiOrder = uiOrder
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products {
    public enum PrimaryProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case checks
        case experimentation
        case logDrain
        case messaging
        case observability
        case other
        case storage
        case traceDrain
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Protocols: Hashable, Sendable, JSON.Coded {
        public var ai: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Ai?
        public var authentication: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication?
        public var checks: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Checks?
        public var experimentation: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation?
        @Named("logDrain")
        public var logDrain: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain?
        public var messaging: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Messaging?
        public var observability: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Observability?
        public var other: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Other?
        public var storage: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage?
        @Named("traceDrain")
        public var traceDrain: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain?
        public var video: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Video?
        public var workflow: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Workflow?

        public init(
            ai: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Ai? = nil,
            authentication: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication? = nil,
            checks: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Checks? = nil,
            experimentation: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation? = nil,
            logDrain: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain? = nil,
            messaging: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Messaging? = nil,
            observability: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Observability? = nil,
            other: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Other? = nil,
            storage: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage? = nil,
            traceDrain: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain? = nil,
            video: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Video? = nil,
            workflow: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Workflow? = nil
        ) {
            self.ai = ai
            self.authentication = authentication
            self.checks = checks
            self.experimentation = experimentation
            self.logDrain = logDrain
            self.messaging = messaging
            self.observability = observability
            self.other = other
            self.storage = storage
            self.traceDrain = traceDrain
            self.video = video
            self.workflow = workflow
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String

        public init(id: String, name: String, slug: String) {
            self.id = id
            self.name = name
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Products.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Products: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("metadataSchema")
        public var metadataSchema: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema
        public var name: String
        public var protocols: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols
        public var slug: String
        @Named("primaryProtocol")
        public var primaryProtocol: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.PrimaryProtocol?

        public init(
            id: String,
            metadataSchema: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.MetadataSchema,
            name: String,
            protocols: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols,
            slug: String,
            primaryProtocol: VercelContracts6.V1.Integrations.Configuration.Products.Reply.List.Products.PrimaryProtocol? = nil
        ) {
            self.id = id
            self.metadataSchema = metadataSchema
            self.name = name
            self.protocols = protocols
            self.slug = slug
            self.primaryProtocol = primaryProtocol
        }
    }
}
