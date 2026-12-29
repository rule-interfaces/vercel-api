import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        @Named("connectedAt")
        public var connectedAt: Double
        public var state: String
        public var type: String
        public var status: String
        @Named("lastReceivedWebhookEvent")
        public var lastReceivedWebhookEvent: Double?
        @Named("lastSyncedAt")
        public var lastSyncedAt: Double?
        @Named("syncState")
        public var syncState: Vercel.Connection.SyncState?

        public init(
            connectedAt: Double,
            state: String,
            type: String,
            status: String,
            lastReceivedWebhookEvent: Double? = nil,
            lastSyncedAt: Double? = nil,
            syncState: Vercel.Connection.SyncState? = nil
        ) {
            self.connectedAt = connectedAt
            self.state = state
            self.type = type
            self.status = status
            self.lastReceivedWebhookEvent = lastReceivedWebhookEvent
            self.lastSyncedAt = lastSyncedAt
            self.syncState = syncState
        }
    }
}

extension Vercel.Connection.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SETUP": .setup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .setup: "SETUP"
        case .other(let value): value
        }
    }
}

extension Vercel.Connection {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case setup
        case other(String)
    }
}
