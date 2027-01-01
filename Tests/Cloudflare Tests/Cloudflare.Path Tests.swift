import Cloudflare
import Standard_Library_Extensions_Test_Support
import Testing

@Suite(.hang)
struct `Cloudflare.Path Tests` {
    static let json = "application/json"

    static func gets(_ reference: String, _ call: (Cloudflare.Path) async throws -> Void) async throws {
        let asked = try await Wire.asked(call)
        #expect(asked == .init(method: .get, reference: reference))
    }

    static func sends(_ method: HTTP.Method, _ reference: String, _ body: String, _ call: (Cloudflare.Path) async throws -> Void) async throws {
        let asked = try await Wire.asked(call)
        #expect(asked == .init(method: method, reference: reference, type: json, body: body))
    }

    @Test
    func `a copy posts the address of the video as JSON under the account`() async throws {
        try await Self.sends(.post, "/client/v4/accounts/a1/stream/copy", #"{"meta":{"name":"e1"},"url":"https://example.com/e1.mp4"}"#) {
            _ = try await $0.account("a1").stream.copy.create(meta: ["name": "e1"], url: .init(text: "https://example.com/e1.mp4"))
        }
    }

    @Test
    func `the details of a video are a get of its id`() async throws {
        try await Self.gets("/client/v4/accounts/a1/stream/v1") { _ = try await $0.account("a1").stream("v1").get() }
    }

    @Test
    func `an edit posts only what it changes, in Stream's own keys`() async throws {
        try await Self.sends(
            .post,
            "/client/v4/accounts/a1/stream/v1",
            #"{"allowedOrigins":["example.com"],"meta":{"episode":1},"#
                + #""publicDetails":{"share_link":"https://example.com/1","title":"Episode 1"},"thumbnailTimestampPct":0.25}"#
        ) {
            _ = try await $0.account("a1").stream("v1").update(
                allowedOrigins: ["example.com"],
                meta: ["episode": 1],
                publicDetails: .init(shareLink: "https://example.com/1", title: "Episode 1"),
                thumbnailTimestampPct: 0.25
            )
        }
    }

    @Test
    func `the list of videos asks newest first with asc false`() async throws {
        try await Self.gets("/client/v4/accounts/a1/stream?asc=false&limit=50") { _ = try await $0.account("a1").stream.list(asc: false, limit: 50) }
    }

    @Test
    func `a list asks a page and its size as whole numbers`() async throws {
        try await Self.gets("/client/v4/zones/z1/dns_records?page=2&per_page=100") { _ = try await $0.zone("z1").dnsRecords.list(page: 2, perPage: 100) }
    }

    @Test
    func `an upload from an address is form data with the url and the metadata as JSON`() async throws {
        let asked = try await Wire.asked {
            _ = try await $0.account("a1").images.v1.create(metadata: .init(["episode": "1"]), url: "https://example.com/logo.png")
        }
        #expect(asked.method == .post)
        #expect(asked.reference == "/client/v4/accounts/a1/images/v1")
        #expect(asked.type?.hasPrefix("multipart/form-data; boundary=") == true)
        #expect(asked.body.contains(#"name="metadata""#))
        #expect(asked.body.contains("\r\n\r\n" + #"{"episode":"1"}"# + "\r\n"))
        #expect(asked.body.contains(#"name="url""#))
        #expect(asked.body.contains("\r\n\r\nhttps://example.com/logo.png\r\n"))
    }

    @Test
    func `a number of days is sent as a whole number`() async throws {
        let asked = try await Wire.asked { _ = try await $0.account("a1").stream.liveInputs.create(deleteRecordingAfterDays: 45) }
        #expect(asked.body == #"{"deleteRecordingAfterDays":45}"#)
    }

    @Test
    func `a call for an account or a zone names which of the two`() async throws {
        try await Self.gets("/client/v4/zones/z1/rulesets") { _ = try await $0.scope("zones", "z1").rulesets.list() }
    }

    @Test
    func `an event of a connector is addressed by its two numbers with a dot between them`() async throws {
        try await Self.gets("/client/v4/accounts/a1/magic/connectors/c1/telemetry/events/17.3") {
            _ = try await $0.account("a1").magic.connector("c1").telemetry.event("17.3").get()
        }
    }

    @Test
    func `the assets of a Worker go as the form its caller wrote, under its own boundary`() async throws {
        let form = HTTP.Body.Media([Byte](utf8: "--b1--"), as: try HTTP.MediaType("multipart/form-data; boundary=b1"))
        let asked = try await Wire.asked { _ = try await $0.account("a1").workers.assets.upload.create(.init(base64: true), form) }
        #expect(asked == .init(method: .post, reference: "/client/v4/accounts/a1/workers/assets/upload?base64=true", type: "multipart/form-data; boundary=b1", body: "--b1--"))
    }

    @Test
    func `the name of a model and the path of a file keep their slashes, and the key of an object is encoded`() async throws {
        let model = try await Wire.asked { _ = try await $0.account("a1").ai.model("@cf/meta/llama-3.1-8b-instruct").run(.textClassification(.init(text: "a"))) }
        #expect(model.reference == "/client/v4/accounts/a1/ai/run/@cf/meta/llama-3.1-8b-instruct")
        try await Self.gets("/client/v4/accounts/a1/r2/buckets/b1/objects/a%2Fb.png") { _ = try await $0.account("a1").r2.bucket("b1").object("a/b.png").get() }
    }

    @Test
    func `a call to a K2 stream has no version before it, for a client whose origin is the stream`() async throws {
        #expect(try await Wire.asked { _ = try await $0.produce.create(records: []) }.reference == "/produce")
    }
}
