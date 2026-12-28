public import IETF_RFC_9110
public import Vercel_Types_1

extension Vercel {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, message: String?)
        case unreachable
        case unreadable
    }
}
