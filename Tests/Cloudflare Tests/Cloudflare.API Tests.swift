import Cloudflare
import Cloudflare_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

@Suite(.hang)
struct `Cloudflare.API Tests` {
    static let account = "a1"
    static let api = Cloudflare.API.holding([.invented("v1"), .invented("v2")], images: [.invented("i1"), .invented("i2"), .invented("i3")], account: account)

    @Test
    func `the served fake answers each call as the implementation does`() async throws {
        let cloudflare = Cloudflare.Path(Cloudflare.API(sending: Cloudflare.API.served(Self.api))).account(Self.account)
        #expect(try await cloudflare.stream("v1").get().result == .invented("v1"))
        #expect(try await cloudflare.stream.list(asc: false).result?.map(\.uid) == ["v2", "v1"])
        let edited = try await cloudflare.stream("v1").update(meta: ["episode": 1]).result
        #expect(edited?.meta == ["episode": 1])
        #expect(edited?.publicDetails == Cloudflare.StreamVideos.invented("v1").publicDetails)
        #expect(try await cloudflare.stream.copy.create(url: .init(text: "https://example.com/e3.mp4")).result?.uid == "v3")
        let images = Cloudflare.API(sending: Cloudflare.API.served(Self.api)).accounts.images.v1
        #expect(try await images.list(accountId: Self.account, .init(page: 2, perPage: 2)).result.images == [.invented("i3")])
        let image = try await cloudflare.images.v1.create(metadata: .init(["episode": "1"]), url: "https://example.com/logo.png").result
        #expect(image.filename == "logo.png" && image.meta == ["episode": "1"])
        await #expect(throws: Cloudflare.Failure.missing) { try await cloudflare.stream("v9").get() }
        let other = Cloudflare.Path(Cloudflare.API(sending: Cloudflare.API.served(Self.api))).account("a2")
        await #expect(throws: Cloudflare.Failure.unknown) { try await other.stream("v1").get() }
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async {
        let accounts = Interface.Path<Cloudflare.API, Cloudflare.API>.root.appending(Cloudflare.API.Structure.accounts.self)
        let stream = accounts.appending(Cloudflare.API.Accounts.Structure.stream.self)
        #expect(await Cloudflare.API.Laws.answers(Cloudflare.API.Accounts.Stream.Get.self, .init(accountId: "a1", identifier: "v1"), at: stream, as: Self.api))
        #expect(await Cloudflare.API.Laws.answers(Cloudflare.API.Accounts.Stream.Get.self, .init(accountId: "a1", identifier: "v9"), at: stream, as: Self.api))
        #expect(await Cloudflare.API.Laws.answers(Cloudflare.API.Accounts.Stream.List.self, .init(accountId: "a1", .init()), at: stream, as: Self.api))
    }

    @Test
    func `a call on the root is recorded as the root's call`() async {
        let accounts = Interface.Path<Cloudflare.API, Cloudflare.API>.root.appending(Cloudflare.API.Structure.accounts.self)
        let stream = accounts.appending(Cloudflare.API.Accounts.Structure.stream.self)
        #expect(await Cloudflare.API.Laws.recorded(Cloudflare.API.Accounts.Stream.Get.self, .init(accountId: "a1", identifier: "v1"), at: stream, as: Self.api))
    }

    @Test
    func `every request is read back as the call it was made from`() throws {
        #expect(try Cloudflare.API.Laws.reads(.accounts(.stream(.get(accountId: "a1", identifier: "v1")))))
        #expect(try Cloudflare.API.Laws.reads(.accounts(.stream(.list(accountId: "a1", .init(asc: false, limit: 50))))))
        #expect(try Cloudflare.API.Laws.reads(.accounts(.stream(.copy(.create(accountId: "a1", .init(), .init(name: "e1")))))))
        #expect(try Cloudflare.API.Laws.reads(.accounts(.images(.v1(.create(accountId: "a1", .init(id: "logo", url: "https://example.com/logo.png")))))))
    }
}
