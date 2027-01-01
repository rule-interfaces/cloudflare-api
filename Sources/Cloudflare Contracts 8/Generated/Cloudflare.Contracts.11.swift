public import Cloudflare_Namespace
public import Cloudflare_Types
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
    public struct LivestreamSessions: LivestreamSessions.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Get: HTTP.Operation {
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
        "livestream-sessions"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var pageNo: Int64?

        public init(perPage: Int64? = nil, pageNo: Int64? = nil) {
            self.perPage = perPage
            self.pageNo = pageNo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get.Data
        public var success: Bool

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitLivestreamSession]
        public var paging: Cloudflare.RealtimekitPagingInfo

        public init(data: [Cloudflare.RealtimekitLivestreamSession], paging: Cloudflare.RealtimekitPagingInfo) {
            self.data = data
            self.paging = paging
        }
    }
}
