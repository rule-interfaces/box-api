import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Box.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Box.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Box.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Box.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Box.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Box.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code ?? explanation?.error, reason: explanation?.message ?? explanation?.errorDescription)
    }

    public func serialize(_ output: Box.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Box.Failure.Explanation.coder.serialize(.init(code: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Box.Failure.Refusal: Swift.Equatable {}
extension Box.Failure.Refusal: Swift.Hashable {}
