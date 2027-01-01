public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_8
public import Coder
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var all: CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.All { get }
            func get(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhooksListSuccessResponse
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse
            func get(accountId: String, appId: String, webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse
            func replace(
                accountId: String,
                appId: String,
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse
            func update(
                accountId: String,
                appId: String,
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse
            func delete(accountId: String, appId: String, webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.GetAccountIdAppId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/apps/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhooksListSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhooksListSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhookSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhookSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.GetAccountIdAppIdWebhookId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/{}/webhooks/all")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhookSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhookSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhookSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhookSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhookSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhookSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhookSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhookSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create.Events]
        public var name: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var enabled: Bool?

        public init(events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create.Events], name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, enabled: Bool? = nil) {
            self.events = events
            self.name = name
            self.url = url
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace.Events]
        public var name: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var enabled: Bool?

        public init(events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace.Events], name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, enabled: Bool? = nil) {
            self.events = events
            self.name = name
            self.url = url
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update.Events]?
        public var name: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            enabled: Bool? = nil,
            events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update.Events]? = nil,
            name: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.enabled = enabled
            self.events = events
            self.name = name
            self.url = url
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "meeting.started": .meetingStarted
            case "meeting.ended": .meetingEnded
            case "meeting.participantJoined": .meetingParticipantJoined
            case "meeting.participantLeft": .meetingParticipantLeft
            case "meeting.chatSynced": .meetingChatSynced
            case "recording.statusUpdate": .recordingStatusUpdate
            case "livestreaming.statusUpdate": .livestreamingStatusUpdate
            case "meeting.transcript": .meetingTranscript
            case "meeting.summary": .meetingSummary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meetingStarted: "meeting.started"
        case .meetingEnded: "meeting.ended"
        case .meetingParticipantJoined: "meeting.participantJoined"
        case .meetingParticipantLeft: "meeting.participantLeft"
        case .meetingChatSynced: "meeting.chatSynced"
        case .recordingStatusUpdate: "recording.statusUpdate"
        case .livestreamingStatusUpdate: "livestreaming.statusUpdate"
        case .meetingTranscript: "meeting.transcript"
        case .meetingSummary: "meeting.summary"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meetingStarted
        case meetingEnded
        case meetingParticipantJoined
        case meetingParticipantLeft
        case meetingChatSynced
        case recordingStatusUpdate
        case livestreamingStatusUpdate
        case meetingTranscript
        case meetingSummary
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "meeting.started": .meetingStarted
            case "meeting.ended": .meetingEnded
            case "meeting.participantJoined": .meetingParticipantJoined
            case "meeting.participantLeft": .meetingParticipantLeft
            case "meeting.chatSynced": .meetingChatSynced
            case "recording.statusUpdate": .recordingStatusUpdate
            case "livestreaming.statusUpdate": .livestreamingStatusUpdate
            case "meeting.transcript": .meetingTranscript
            case "meeting.summary": .meetingSummary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meetingStarted: "meeting.started"
        case .meetingEnded: "meeting.ended"
        case .meetingParticipantJoined: "meeting.participantJoined"
        case .meetingParticipantLeft: "meeting.participantLeft"
        case .meetingChatSynced: "meeting.chatSynced"
        case .recordingStatusUpdate: "recording.statusUpdate"
        case .livestreamingStatusUpdate: "livestreaming.statusUpdate"
        case .meetingTranscript: "meeting.transcript"
        case .meetingSummary: "meeting.summary"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meetingStarted
        case meetingEnded
        case meetingParticipantJoined
        case meetingParticipantLeft
        case meetingChatSynced
        case recordingStatusUpdate
        case livestreamingStatusUpdate
        case meetingTranscript
        case meetingSummary
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "meeting.started": .meetingStarted
            case "meeting.ended": .meetingEnded
            case "meeting.participantJoined": .meetingParticipantJoined
            case "meeting.participantLeft": .meetingParticipantLeft
            case "recording.statusUpdate": .recordingStatusUpdate
            case "livestreaming.statusUpdate": .livestreamingStatusUpdate
            case "meeting.chatSynced": .meetingChatSynced
            case "meeting.transcript": .meetingTranscript
            case "meeting.summary": .meetingSummary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meetingStarted: "meeting.started"
        case .meetingEnded: "meeting.ended"
        case .meetingParticipantJoined: "meeting.participantJoined"
        case .meetingParticipantLeft: "meeting.participantLeft"
        case .recordingStatusUpdate: "recording.statusUpdate"
        case .livestreamingStatusUpdate: "livestreaming.statusUpdate"
        case .meetingChatSynced: "meeting.chatSynced"
        case .meetingTranscript: "meeting.transcript"
        case .meetingSummary: "meeting.summary"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meetingStarted
        case meetingEnded
        case meetingParticipantJoined
        case meetingParticipantLeft
        case recordingStatusUpdate
        case livestreamingStatusUpdate
        case meetingChatSynced
        case meetingTranscript
        case meetingSummary
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kit: Kit.Interface, Sendable {
        public protocol Interface {
            var apps: CloudflareContracts8.Accounts.Realtime.Kit.Apps { get }
            var analytics: CloudflareContracts8.Accounts.Realtime.Kit.Analytics { get }
            var livestreams: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams { get }
            var meetings: CloudflareContracts8.Accounts.Realtime.Kit.Meetings { get }
            var presets: CloudflareContracts8.Accounts.Realtime.Kit.Presets { get }
            var recordings: CloudflareContracts8.Accounts.Realtime.Kit.Recordings { get }
            var sessions: CloudflareContracts8.Accounts.Realtime.Kit.Sessions { get }
            var webhooks: CloudflareContracts8.Accounts.Realtime.Kit.Webhooks { get }
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit: HTTP.Interface {}
