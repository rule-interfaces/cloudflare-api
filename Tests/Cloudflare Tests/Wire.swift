import Byte
import Cloudflare
import Synchronization

enum Wire {
    struct Asked: Equatable, Sendable {
        var method: HTTP.Method
        var reference: String
        var type: String?
        var body: String = ""
    }

    static func answering(_ status: HTTP.Status, _ body: String = "") -> Cloudflare.Path {
        Cloudflare.Path(
            Cloudflare.API(sending: { _ in
                var response = HTTP.Router.Response(status: status)
                response.content = body.isEmpty ? nil : [Byte](utf8: body)
                return response
            })
        )
    }

    static func asked(_ call: (Cloudflare.Path) async throws -> Void) async throws -> Asked {
        // SAFETY: held for one write by the answer and one read after it, and guards only the request it holds.
        let sent = Mutex<Asked?>(nil)
        let api = Cloudflare.API(sending: { request in
            let asked = Asked(
                method: request.method,
                reference: request.target.reference ?? "",
                type: request.headers[.contentType].first?.text,
                body: String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
            )
            sent.withLock { $0 = asked }
            return HTTP.Router.Response(status: .internalServerError)
        })
        do throws(any Swift.Error) {
            try await call(Cloudflare.Path(api))
        } catch is Cloudflare.Failure {}
        guard let asked = sent.withLock({ $0 }) else { throw Cloudflare.Failure.unreachable }
        return asked
    }
}
