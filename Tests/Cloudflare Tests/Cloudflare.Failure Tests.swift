import Cloudflare
import Cloudflare_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

@Suite(.hang)
struct `Cloudflare.Failure Tests` {
    @Test
    func `an error status is a refusal with Cloudflare's errors, and so is success false`() async {
        let missing = Wire.answering(.notFound, #"{"result":null,"success":false,"errors":[{"code":10005,"message":"Not Found"}],"messages":[]}"#)
        let refusing = Wire.answering(.ok, #"{"result":null,"success":false,"errors":[{"code":10000,"message":"Authentication error"}],"messages":[]}"#)
        await #expect(throws: Cloudflare.Failure.missing) { try await missing.account("a1").stream("v9").get() }
        await #expect(throws: Cloudflare.Failure.refused([.init(code: 10_000, message: "Authentication error")], .ok)) {
            try await refusing.account("a1").stream("v1").get()
        }
    }

    @Test
    func `an error keeps the address of its documentation and the errors behind it`() async {
        let refusing = Wire.answering(
            .badRequest,
            #"{"success":false,"errors":[{"code":1004,"message":"DNS Validation Error","documentation_url":"https://example.com/d","#
                + #""error_chain":[{"code":9005,"message":"Content for A record must be a valid IPv4 address."}]}]}"#
        )
        let inner = Cloudflare.Error(code: 9_005, message: "Content for A record must be a valid IPv4 address.")
        let outer = Cloudflare.Error(code: 1_004, documentationUrl: "https://example.com/d", errorChain: [inner], message: "DNS Validation Error")
        await #expect(throws: Cloudflare.Failure.refused([outer], .badRequest)) { try await refusing.zone("z1").dnsRecords.list() }
    }

    @Test
    func `the one error of a K2 stream is kept as the errors of the rest are`() async {
        let refusing = Wire.answering(.serviceUnavailable, #"{"success":false,"error":{"code":10211,"message":"K2 is temporarily unavailable","retryable":true}}"#)
        await #expect(throws: Cloudflare.Failure.refused([.init(code: 10_211, message: "K2 is temporarily unavailable")], .serviceUnavailable)) {
            try await refusing.produce.create(records: [])
        }
    }

    @Test
    func `no answer is unreachable, an answer that is no result is unreadable, and an empty error status is a refusal`() async {
        struct Offline: Swift.Error {}
        let offline = Cloudflare.Path(Cloudflare.API(sending: { _ in throw Offline() }))
        await #expect(throws: Cloudflare.Failure.unreachable) { try await offline.account("a1").stream("v1").get() }
        await #expect(throws: Cloudflare.Failure.unreadable) { try await Wire.answering(.ok, "<html>").account("a1").stream("v1").get() }
        await #expect(throws: Cloudflare.Failure.refused([], .internalServerError)) {
            try await Wire.answering(.internalServerError).account("a1").stream("v1").get()
        }
    }

    @Test
    func `a stored object that happens to say success false is given as it is stored`() async throws {
        let stored = #"{"success":false,"errors":[]}"#
        let object = try await Wire.answering(.ok, stored).account("a1").r2.bucket("b1").object("report.json").get()
        #expect(String(decoding: object.map(\.bitPattern), as: UTF8.self) == stored)
    }
}
