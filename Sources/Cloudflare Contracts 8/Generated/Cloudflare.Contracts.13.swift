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
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Get
            func create(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Get: HTTP.Operation {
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
        "summary"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "summary"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitTranscriptSummary?
        public var success: Bool?

        public init(data: Cloudflare.RealtimekitTranscriptSummary? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: String?

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, status: String? = nil) {
            self.sessionId = sessionId
            self.status = status
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcript: Transcript.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Get: HTTP.Operation {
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
        "transcript"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery.Format?

        public init(format: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitTranscript?
        public var success: Bool?

        public init(data: Cloudflare.RealtimekitTranscript? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case srt = "SRT"
        case vtt = "VTT"
        case json = "JSON"
        case csv = "CSV"
    }
}
