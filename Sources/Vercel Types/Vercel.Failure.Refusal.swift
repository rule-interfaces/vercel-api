import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Vercel_Types_1

extension Vercel.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Vercel.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Vercel.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Vercel.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Vercel.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Vercel.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.error?.code, message: explanation?.error?.message)
    }

    public func serialize(_ output: Vercel.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let message) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || message != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Vercel.Failure.Explanation.coder.serialize(Vercel.Failure.Explanation(error: .init(code: code, message: message)), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Vercel.Failure.Refusal: Swift.Equatable {}
extension Vercel.Failure.Refusal: Swift.Hashable {}
