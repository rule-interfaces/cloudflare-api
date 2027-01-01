public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_14
public import Cloudflare_Types_4
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PeerReport: PeerReport.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                peerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "sessions/peer-report"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var filters: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery.Filters?
        public var includePeerEvents: Bool?

        public init(filters: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery.Filters? = nil, includePeerEvents: Bool? = nil) {
            self.filters = filters
            self.includePeerEvents = includePeerEvents
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get.Data?
        public var success: Bool?

        @inline(never)
        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery.Filters {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery {
    public enum Filters: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deviceInfo = "device_info"
        case ipInformation = "ip_information"
        case precallNetworkInformation = "precall_network_information"
        case events
        case qualityStats = "quality_stats"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var participant: Cloudflare.RealtimekitPeerParticipantDetails?

        @inline(never)
        public init(participant: Cloudflare.RealtimekitPeerParticipantDetails? = nil) {
            self.participant = participant
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/{}/sessions/peer-report/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "chat"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitChatMessage?
        public var success: Bool?

        public init(data: Cloudflare.RealtimekitChatMessage? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}
