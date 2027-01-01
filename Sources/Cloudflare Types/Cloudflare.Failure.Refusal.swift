import Byte
public import Cloudflare_Namespace
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Cloudflare.Failure {
    @frozen public struct Refusal: Sendable, Hashable {
        public let withinSuccess: Bool

        public init(withinSuccess: Bool = false) {
            self.withinSuccess = withinSuccess
        }
    }
}

extension Cloudflare.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Cloudflare.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Cloudflare.Failure {
        if input.status.isClientError || input.status.isServerError {
            let errors = Self.envelope(in: input.content ?? [])?.all ?? []
            input.content = nil
            return .refused(errors, input.status)
        }
        guard withinSuccess, let envelope = Self.envelope(in: input.content ?? []), envelope.success == false else { throw .mismatch }
        input.content = nil
        return .refused(envelope.all, input.status)
    }

    public func serialize(_ output: Cloudflare.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let errors, let status) = output else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Envelope.coder.serialize(Envelope(success: false, errors: errors, error: nil), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Cloudflare.Failure.Refusal {
    private static func envelope(in content: [Byte]) -> Envelope? {
        do throws(JSON.Error) {
            return try Envelope.coder.parse(content.span)
        } catch {
            return nil
        }
    }
}
