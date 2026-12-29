import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchema: Hashable, Sendable, JSON.Coded {
        public var properties: [String: Vercel.MetadataSchema.Properties]
        public let type: Vercel.MetadataSchema.TypeValue
        public var required: [String]?
        @Named("ui:order")
        public var uiOrder: [String]?

        public init(properties: [String: Vercel.MetadataSchema.Properties], required: [String]? = nil, uiOrder: [String]? = nil) {
            self.properties = properties
            self.required = required
            self.uiOrder = uiOrder
            self.type = .object
        }

        private init(properties: [String: Vercel.MetadataSchema.Properties], type: Vercel.MetadataSchema.TypeValue, required: [String]?, uiOrder: [String]?) {
            self.properties = properties
            self.type = type
            self.required = required
            self.uiOrder = uiOrder
        }
    }
}

extension Vercel.MetadataSchema.Properties.Input.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Input.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Input {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.Input {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension Vercel.MetadataSchema.Properties.ExclusiveMaximum.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.ExclusiveMaximum.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.ExclusiveMaximum {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension Vercel.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension Vercel.MetadataSchema.Properties.Toggle.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Toggle.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Toggle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}

extension Vercel.MetadataSchema.Properties.Toggle {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toggle
    }
}

extension Vercel.MetadataSchema.Properties.Slider.Items.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Slider.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension Vercel.MetadataSchema.Properties.Slider.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Slider.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Slider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.Slider.Items.TypeValue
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
            type: Vercel.MetadataSchema.Properties.Slider.Items.TypeValue,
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

extension Vercel.MetadataSchema.Properties.Slider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension Vercel.MetadataSchema.Properties.Slider {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slider
    }
}

extension Vercel.MetadataSchema.Properties.Select.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Select.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Select {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.Select {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case select
    }
}

extension Vercel.MetadataSchema.Properties.RadioButton.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.RadioButton.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.RadioButton {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.RadioButton {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radioButton = "radio-button"
    }
}

extension Vercel.MetadataSchema.Properties.MultiSelect.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.MultiSelect.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.MultiSelect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension Vercel.MetadataSchema.Properties.MultiSelect {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiSelect = "multi-select"
    }
}

extension Vercel.MetadataSchema.Properties.VercelRegion.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.VercelRegion.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.VercelRegion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.VercelRegion {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelRegion = "vercel-region"
    }
}

extension Vercel.MetadataSchema.Properties.MultiVercelRegion.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.MultiVercelRegion.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.MultiVercelRegion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension Vercel.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiVercelRegion = "multi-vercel-region"
    }
}

extension Vercel.MetadataSchema.Properties.VercelCountry.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.VercelCountry.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.VercelCountry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.VercelCountry {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCountry = "vercel-country"
    }
}

extension Vercel.MetadataSchema.Properties.Domain.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Domain.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.Domain {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.Domain {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domain
    }
}

extension Vercel.MetadataSchema.Properties.GitNamespace.GitProviders {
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

extension Vercel.MetadataSchema.Properties.GitNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.GitNamespace.UiControl {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema.Properties.GitNamespace {
    public enum GitProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension Vercel.MetadataSchema.Properties.GitNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Vercel.MetadataSchema.Properties.GitNamespace {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitNamespace = "git-namespace"
    }
}

extension Vercel.MetadataSchema.Properties {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("slider") { return .slider(try Vercel.MetadataSchema.Properties.Slider.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("multi-select") {
                    return .multiSelect(try Vercel.MetadataSchema.Properties.MultiSelect.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("multi-vercel-region") {
                    return .multiVercelRegion(try Vercel.MetadataSchema.Properties.MultiVercelRegion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("select") {
                    return .select(try Vercel.MetadataSchema.Properties.Select.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("radio-button") {
                    return .radioButton(try Vercel.MetadataSchema.Properties.RadioButton.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("vercel-region") {
                    return .vercelRegion(try Vercel.MetadataSchema.Properties.VercelRegion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("vercel-country") {
                    return .vercelCountry(try Vercel.MetadataSchema.Properties.VercelCountry.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("input") { return .input(try Vercel.MetadataSchema.Properties.Input.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") && json["ui:control"] == .string("input") {
                    return .exclusiveMaximum(try Vercel.MetadataSchema.Properties.ExclusiveMaximum.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("boolean") && json["ui:control"] == .string("toggle") {
                    return .toggle(try Vercel.MetadataSchema.Properties.Toggle.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("domain") {
                    return .domain(try Vercel.MetadataSchema.Properties.Domain.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("git-namespace") {
                    return .gitNamespace(try Vercel.MetadataSchema.Properties.GitNamespace.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .input(let value): try Vercel.MetadataSchema.Properties.Input.coder.json(value)
                case .exclusiveMaximum(let value): try Vercel.MetadataSchema.Properties.ExclusiveMaximum.coder.json(value)
                case .toggle(let value): try Vercel.MetadataSchema.Properties.Toggle.coder.json(value)
                case .slider(let value): try Vercel.MetadataSchema.Properties.Slider.coder.json(value)
                case .select(let value): try Vercel.MetadataSchema.Properties.Select.coder.json(value)
                case .radioButton(let value): try Vercel.MetadataSchema.Properties.RadioButton.coder.json(value)
                case .multiSelect(let value): try Vercel.MetadataSchema.Properties.MultiSelect.coder.json(value)
                case .vercelRegion(let value): try Vercel.MetadataSchema.Properties.VercelRegion.coder.json(value)
                case .multiVercelRegion(let value): try Vercel.MetadataSchema.Properties.MultiVercelRegion.coder.json(value)
                case .vercelCountry(let value): try Vercel.MetadataSchema.Properties.VercelCountry.coder.json(value)
                case .domain(let value): try Vercel.MetadataSchema.Properties.Domain.coder.json(value)
                case .gitNamespace(let value): try Vercel.MetadataSchema.Properties.GitNamespace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.Input.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.Input.UiControl
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.Input.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.Input.UiControl,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExclusiveMaximum: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.ExclusiveMaximum.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.ExclusiveMaximum.UiControl
        public var `default`: Double?
        public var description: String?
        @Named("exclusiveMaximum")
        public var exclusiveMaximum: Double?
        @Named("exclusiveMinimum")
        public var exclusiveMinimum: Double?
        public var maximum: Double?
        public var minimum: Double?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            default: Double? = nil,
            description: String? = nil,
            exclusiveMaximum: Double? = nil,
            exclusiveMinimum: Double? = nil,
            maximum: Double? = nil,
            minimum: Double? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.ExclusiveMaximum.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.ExclusiveMaximum.UiControl,
            default: Double?,
            description: String?,
            exclusiveMaximum: Double?,
            exclusiveMinimum: Double?,
            maximum: Double?,
            minimum: Double?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Toggle: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.Toggle.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.Toggle.UiControl
        public var `default`: Bool?
        public var description: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            default: Bool? = nil,
            description: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.Toggle.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.Toggle.UiControl,
            default: Bool?,
            description: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slider: Hashable, Sendable, JSON.Coded {
        public var items: Vercel.MetadataSchema.Properties.Slider.Items
        public let type: Vercel.MetadataSchema.Properties.Slider.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.Slider.UiControl
        @Named("ui:steps")
        public var uiSteps: [Double]
        public var `default`: [Double]?
        public var description: String?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            items: Vercel.MetadataSchema.Properties.Slider.Items,
            uiSteps: [Double],
            default: [Double]? = nil,
            description: String? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            items: Vercel.MetadataSchema.Properties.Slider.Items,
            type: Vercel.MetadataSchema.Properties.Slider.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.Slider.UiControl,
            uiSteps: [Double],
            default: [Double]?,
            description: String?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Select: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.Select.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.Select.UiControl
        @Named("ui:options")
        public var uiOptions: [Vercel.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            uiOptions: [Vercel.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.Select.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.Select.UiControl,
            uiOptions: [Vercel.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadioButton: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.RadioButton.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.RadioButton.UiControl
        @Named("ui:options")
        public var uiOptions: [Vercel.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            uiOptions: [Vercel.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.RadioButton.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.RadioButton.UiControl,
            uiOptions: [Vercel.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiSelect: Hashable, Sendable, JSON.Coded {
        public var items: Vercel.Items
        public let type: Vercel.MetadataSchema.Properties.MultiSelect.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.MultiSelect.UiControl
        @Named("ui:options")
        public var uiOptions: [Vercel.UiOptions]
        public var `default`: [String]?
        public var description: String?
        public var example: [String]?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            items: Vercel.Items,
            uiOptions: [Vercel.UiOptions],
            default: [String]? = nil,
            description: String? = nil,
            example: [String]? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            items: Vercel.Items,
            type: Vercel.MetadataSchema.Properties.MultiSelect.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.MultiSelect.UiControl,
            uiOptions: [Vercel.UiOptions],
            default: [String]?,
            description: String?,
            example: [String]?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRegion: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.VercelRegion.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.VercelRegion.UiControl
        @Named("ui:options")
        public var uiOptions: [Vercel.UiOptions2]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            uiOptions: [Vercel.UiOptions2],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.VercelRegion.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.VercelRegion.UiControl,
            uiOptions: [Vercel.UiOptions2],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiVercelRegion: Hashable, Sendable, JSON.Coded {
        public var items: Vercel.Items
        public let type: Vercel.MetadataSchema.Properties.MultiVercelRegion.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.MultiVercelRegion.UiControl
        @Named("ui:options")
        public var uiOptions: [Vercel.UiOptions2]
        public var `default`: [String]?
        public var description: String?
        public var example: [String]?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            items: Vercel.Items,
            uiOptions: [Vercel.UiOptions2],
            default: [String]? = nil,
            description: String? = nil,
            example: [String]? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            items: Vercel.Items,
            type: Vercel.MetadataSchema.Properties.MultiVercelRegion.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.MultiVercelRegion.UiControl,
            uiOptions: [Vercel.UiOptions2],
            default: [String]?,
            description: String?,
            example: [String]?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCountry: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.VercelCountry.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.VercelCountry.UiControl
        @Named("ui:options")
        public var uiOptions: [Vercel.UiOptions2]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            uiOptions: [Vercel.UiOptions2],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.VercelCountry.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.VercelCountry.UiControl,
            uiOptions: [Vercel.UiOptions2],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.Domain.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.Domain.UiControl
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.Domain.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.Domain.UiControl,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitNamespace: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.MetadataSchema.Properties.GitNamespace.TypeValue
        @Named("ui:control")
        public let uiControl: Vercel.MetadataSchema.Properties.GitNamespace.UiControl
        public var description: String?
        @Named("git:providers")
        public var gitProviders: [Vercel.MetadataSchema.Properties.GitNamespace.GitProviders]?
        @Named("ui:description")
        public var uiDescription: Vercel.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: Vercel.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: Vercel.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: Vercel.UiDisabled?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: Vercel.UiDisabled?

        public init(
            description: String? = nil,
            gitProviders: [Vercel.MetadataSchema.Properties.GitNamespace.GitProviders]? = nil,
            uiDescription: Vercel.UiDescription? = nil,
            uiDisabled: Vercel.UiDisabled? = nil,
            uiFormattedValue: Vercel.UiFormattedValue? = nil,
            uiHidden: Vercel.UiDisabled? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: Vercel.UiDisabled? = nil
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
            type: Vercel.MetadataSchema.Properties.GitNamespace.TypeValue,
            uiControl: Vercel.MetadataSchema.Properties.GitNamespace.UiControl,
            description: String?,
            gitProviders: [Vercel.MetadataSchema.Properties.GitNamespace.GitProviders]?,
            uiDescription: Vercel.UiDescription?,
            uiDisabled: Vercel.UiDisabled?,
            uiFormattedValue: Vercel.UiFormattedValue?,
            uiHidden: Vercel.UiDisabled?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: Vercel.UiDisabled?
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

extension Vercel.MetadataSchema.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.MetadataSchema {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case input(Vercel.MetadataSchema.Properties.Input)
        indirect case exclusiveMaximum(Vercel.MetadataSchema.Properties.ExclusiveMaximum)
        indirect case toggle(Vercel.MetadataSchema.Properties.Toggle)
        indirect case slider(Vercel.MetadataSchema.Properties.Slider)
        indirect case select(Vercel.MetadataSchema.Properties.Select)
        indirect case radioButton(Vercel.MetadataSchema.Properties.RadioButton)
        indirect case multiSelect(Vercel.MetadataSchema.Properties.MultiSelect)
        indirect case vercelRegion(Vercel.MetadataSchema.Properties.VercelRegion)
        indirect case multiVercelRegion(Vercel.MetadataSchema.Properties.MultiVercelRegion)
        indirect case vercelCountry(Vercel.MetadataSchema.Properties.VercelCountry)
        indirect case domain(Vercel.MetadataSchema.Properties.Domain)
        indirect case gitNamespace(Vercel.MetadataSchema.Properties.GitNamespace)
        case other(JSON)
    }
}

extension Vercel.MetadataSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}
