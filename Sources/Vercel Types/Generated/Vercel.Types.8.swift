import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConnectorUpdateResult: Hashable, Sendable, JSON.Coded {
        public var connector: Vercel.ConnectConnector
        @Named("reconsentNeeded")
        public var reconsentNeeded: Vercel.ConnectReconsent?
        @Named("reinstallNeeded")
        public var reinstallNeeded: Bool?
        @Named("serviceSync")
        public var serviceSync: Vercel.ConnectServiceSync?
        @Named("uninstallNeeded")
        public var uninstallNeeded: Bool?

        @inline(never)
        public init(
            connector: Vercel.ConnectConnector,
            reconsentNeeded: Vercel.ConnectReconsent? = nil,
            reinstallNeeded: Bool? = nil,
            serviceSync: Vercel.ConnectServiceSync? = nil,
            uninstallNeeded: Bool? = nil
        ) {
            self.connector = connector
            self.reconsentNeeded = reconsentNeeded
            self.reinstallNeeded = reinstallNeeded
            self.serviceSync = serviceSync
            self.uninstallNeeded = uninstallNeeded
        }
    }
}
