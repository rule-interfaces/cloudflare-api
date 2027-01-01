import Cloudflare
import Standard_Library_Extensions_Test_Support
import Testing

@Suite(.hang)
struct `Cloudflare Integration Tests` {
    @Test
    func `the public import alone makes a call, names its arguments and reads its reply`() async throws {
        let cloudflare = Cloudflare.Path(
            Cloudflare.API(sending: { request in
                #expect(request.target.reference == "/client/v4/zones?name=example.com&page=2")
                var response = HTTP.Router.Response(status: .ok)
                response.content = [Byte](utf8: #"{"success":true,"errors":[],"messages":[],"result":[]}"#)
                return response
            })
        )
        let zones = try await cloudflare.zones.list(name: "example.com", page: 2)
        #expect(zones.result?.isEmpty == true)
    }

    @Test
    func `a client is one reference, however many calls it holds`() {
        #expect(MemoryLayout<Cloudflare.API>.size <= MemoryLayout<AnyObject>.size)
    }
}
