public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, appId: String, meetingId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-livestream/stop"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.Errors10?
        public var success: Bool?

        public init(data: Cloudflare.Errors10? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveLivestream: ActiveLivestream.Interface, Sendable {
        public protocol Interface {
            var stop: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop { get }
            func get(accountId: String, appId: String, meetingId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-livestream"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitLivestream
        public var success: Bool

        public init(data: Cloudflare.RealtimekitLivestream, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kick: Kick.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-session/kick"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var participantIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(participantIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.participantIds = participantIds
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var participants: [Cloudflare.RealtimekitActionParticipant]?

        public init(action: String? = nil, participants: [Cloudflare.RealtimekitActionParticipant]? = nil) {
            self.action = action
            self.participants = participants
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KickAll: KickAll.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, appId: String, meetingId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-session/kick-all"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var kickedParticipantsCount: Double?

        public init(action: String? = nil, kickedParticipantsCount: Double? = nil) {
            self.action = action
            self.kickedParticipantsCount = kickedParticipantsCount
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mute: Mute.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-session/mute"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var participantIds: [String]

        public init(participantIds: [String]) {
            self.participantIds = participantIds
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var participants: [Cloudflare.RealtimekitActionParticipant]?

        public init(action: String? = nil, participants: [Cloudflare.RealtimekitActionParticipant]? = nil) {
            self.action = action
            self.participants = participants
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MuteAll: MuteAll.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-session/mute-all"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var allowUnmute: Bool?

        public init(allowUnmute: Bool? = nil) {
            self.allowUnmute = allowUnmute
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var mutedParticipantsCount: Double?

        public init(action: String? = nil, mutedParticipantsCount: Double? = nil) {
            self.action = action
            self.mutedParticipantsCount = mutedParticipantsCount
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poll: Poll.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-session/poll"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var options: [String]
        public var question: String
        public var anonymous: Bool?
        public var hideVotes: Bool?

        public init(options: [String], question: String, anonymous: Bool? = nil, hideVotes: Bool? = nil) {
            self.options = options
            self.question = question
            self.anonymous = anonymous
            self.hideVotes = hideVotes
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var poll: Cloudflare.RealtimekitPoll?

        public init(action: String? = nil, poll: Cloudflare.RealtimekitPoll? = nil) {
            self.action = action
            self.poll = poll
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveSession: ActiveSession.Interface, Sendable {
        public protocol Interface {
            var kick: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick { get }
            var kickAll: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll { get }
            var mute: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute { get }
            var muteAll: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll { get }
            var poll: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll { get }
            func get(accountId: String, appId: String, meetingId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "active-session"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitActiveSession?
        public var success: Bool?

        public init(data: Cloudflare.RealtimekitActiveSession? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Livestream: Livestream.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                meetingId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "livestream"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageNo: Int64?
        public var perPage: Int64?

        public init(pageNo: Int64? = nil, perPage: Int64? = nil) {
            self.pageNo = pageNo
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get.Data
        public var success: Bool

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.Data6
        public var paging: Cloudflare.RealtimekitPagingInfo

        public init(data: Cloudflare.Data6, paging: Cloudflare.RealtimekitPagingInfo) {
            self.data = data
            self.paging = paging
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                meetingId: String,
                participantId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create
            func delete(
                accountId: String,
                appId: String,
                meetingId: String,
                participantId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Delete
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        \.participantId
        "token"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        \.participantId
        "token"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create.Data
        public var success: Bool

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete.Data
        public var success: Bool

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiresOn": expiresOn as Any,
                "notBefore": notBefore as Any,
                "token": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String

        public init(expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, token: String) {
            self.expiresOn = expiresOn
            self.notBefore = notBefore
            self.token = token
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Delete: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
