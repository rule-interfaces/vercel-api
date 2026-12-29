public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V2.Sandboxes.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fs: Fs.Interface, Sendable {
        public protocol Interface {
            var read: VercelContracts5.V2.Sandboxes.Sessions.Fs.Read { get }
            var mkdir: VercelContracts5.V2.Sandboxes.Sessions.Fs.Mkdir { get }
            var write: VercelContracts5.V2.Sandboxes.Sessions.Fs.Write { get }
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs: HTTP.Interface {}
