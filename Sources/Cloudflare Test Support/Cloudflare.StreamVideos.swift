public import Cloudflare

extension Cloudflare.StreamVideos {
    public static func invented(_ uid: String) -> Self {
        Self(
            allowedOrigins: ["example.com"],
            duration: 60.5,
            meta: ["name": .string("\(uid).mp4")],
            publicDetails: .init(title: "Episode \(uid)"),
            readyToStream: true,
            size: 1_000,
            uid: uid
        )
    }
}
