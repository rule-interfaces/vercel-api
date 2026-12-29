import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        public var at: Double
        public var direction: Vercel.BuildMachineElasticTransition.Direction
        @Named("algorithmVersion")
        public var algorithmVersion: String

        public init(at: Double, direction: Vercel.BuildMachineElasticTransition.Direction, algorithmVersion: String) {
            self.at = at
            self.direction = direction
            self.algorithmVersion = algorithmVersion
        }
    }
}

extension Vercel.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upgrade": .upgrade
            case "downgrade": .downgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upgrade: "upgrade"
        case .downgrade: "downgrade"
        case .other(let value): value
        }
    }
}

extension Vercel.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upgrade
        case downgrade
        case other(String)
    }
}
