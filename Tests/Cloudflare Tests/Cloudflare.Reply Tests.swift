import Cloudflare
import Standard_Library_Extensions_Test_Support
import Testing

@Suite(.hang)
struct `Cloudflare.Reply Tests` {
    @Test
    func `an answer of the API is read from its result, past the members the description does not hold`() async throws {
        let cloudflare = Wire.answering(
            .ok,
            #"{"result":{"uid":"v1","creator":null,"thumbnail":"https://example.com/t.jpg","thumbnailTimestampPct":0.5,"#
                + #""readyToStream":true,"status":{"state":"ready"},"meta":{"name":"e1.mp4","episode":1},"unheard":[1],"#
                + #""allowedOrigins":["example.com"],"publicDetails":{"title":"Episode 1","share_link":null,"#
                + #""channel_link":null,"logo":null},"size":1000,"duration":60.5},"#
                + #""success":true,"errors":[],"messages":[]}"#
        )
        let video = try #require(try await cloudflare.account("a1").stream("v1").get().result)
        #expect(video.uid == "v1" && video.readyToStream == true && video.size == 1_000 && video.duration == 60.5)
        #expect(video.meta == ["name": "e1.mp4", "episode": 1])
        #expect(video.publicDetails == .init(title: "Episode 1"))
    }

    @Test
    func `an image keeps the name of the uploaded file as Cloudflare reports it`() async throws {
        let cloudflare = Wire.answering(.ok, #"{"result":{"id":"i1","filename":"Shot 10:30/é?.png"},"success":true,"errors":[],"messages":[]}"#)
        let image = try await cloudflare.account("a1").images.image("i1").get().result
        #expect(image.filename == "Shot 10:30/é?.png")
    }

    @Test
    func `a deleted video is answered without a body`() async throws {
        try await Wire.answering(.ok).account("a1").stream("v1").delete()
    }

    @Test
    func `a streamed answer of a model gives its parts until the end the model marks`() async throws {
        let cloudflare = Wire.answering(.ok, "data: {\"id\":\"1\"}\n\ndata: {\"id\":\"2\"}\n\ndata: [DONE]\n\n")
        var parts: [JSON] = []
        for try await part in try await cloudflare.account("a1").ai.v1.chat.completions.createStream(messages: [], model: "m") {
            parts.append(part["id"])
        }
        #expect(parts == [.string("1"), .string("2")])
    }

    @Test
    func `the rows of a query are given one by one`() async throws {
        let cloudflare = Wire.answering(.ok, "{\"total\":1}\n{\"total\":2}\n")
        var rows = 0
        for try await row in try await cloudflare.account("a1").analyticsEngine.sql.createStream("SELECT 1") {
            rows += 1
            #expect(row["total"] != .null)
        }
        #expect(rows == 2)
    }
}
