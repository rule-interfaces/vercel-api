public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts3.V1.Drives {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fs: Fs.Interface, Sendable {
        public protocol Interface {
            var capabilities: VercelContracts3.V1.Drives.Fs.Capabilities { get }
            var stat: VercelContracts3.V1.Drives.Fs.Stat { get }
            var list: VercelContracts3.V1.Drives.Fs.List { get }
            var read: VercelContracts3.V1.Drives.Fs.Read { get }
            var flush: VercelContracts3.V1.Drives.Fs.Flush { get }
            var write: VercelContracts3.V1.Drives.Fs.Write { get }
            var `import`: VercelContracts3.V1.Drives.Fs.Import { get }
            var rm: VercelContracts3.V1.Drives.Fs.Rm { get }
            var rename: VercelContracts3.V1.Drives.Fs.Rename { get }
            var batch: VercelContracts3.V1.Drives.Fs.Batch { get }
            var export: VercelContracts3.V1.Drives.Fs.Export { get }
        }
    }
}

extension VercelContracts3.V1.Drives.Fs: HTTP.Interface {}
