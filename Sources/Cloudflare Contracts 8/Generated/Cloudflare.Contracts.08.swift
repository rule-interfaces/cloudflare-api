public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveRecording: ActiveRecording.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, appId: String, meetingId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "recordings/active-recording"
        \.meetingId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitRecording
        public var success: Bool

        public init(data: Cloudflare.RealtimekitRecording, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Track: Track.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "recordings/track"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var layers: [String: Cloudflare.RealtimekitTrackConfigLayer]?
        public var userIds: [String]?

        public init(meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, layers: [String: Cloudflare.RealtimekitTrackConfigLayer]? = nil, userIds: [String]? = nil) {
            self.meetingId = meetingId
            self.layers = layers
            self.userIds = userIds
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var recording: Cloudflare.RealtimekitRecording

        public init(recording: Cloudflare.RealtimekitRecording) {
            self.recording = recording
        }
    }
}
