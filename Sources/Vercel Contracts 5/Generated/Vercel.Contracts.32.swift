public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V1.Drives {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fs: Fs.Interface, Sendable {
        public protocol Interface {
            var capabilities: VercelContracts5.V1.Drives.Fs.Capabilities { get }
            var stat: VercelContracts5.V1.Drives.Fs.Stat { get }
            var list: VercelContracts5.V1.Drives.Fs.List { get }
            var read: VercelContracts5.V1.Drives.Fs.Read { get }
            var flush: VercelContracts5.V1.Drives.Fs.Flush { get }
            var write: VercelContracts5.V1.Drives.Fs.Write { get }
            var `import`: VercelContracts5.V1.Drives.Fs.Import { get }
            var rm: VercelContracts5.V1.Drives.Fs.Rm { get }
            var rename: VercelContracts5.V1.Drives.Fs.Rename { get }
            var batch: VercelContracts5.V1.Drives.Fs.Batch { get }
            var export: VercelContracts5.V1.Drives.Fs.Export { get }
        }
    }
}

extension VercelContracts5.V1.Drives.Fs: HTTP.Interface {}
