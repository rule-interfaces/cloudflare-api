public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var peerReport: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport { get }
            var chat: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat { get }
            var livestreamSessions: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions { get }
            var participants: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants { get }
            var summary: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary { get }
            var transcript: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript { get }
            func get(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdSessionIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdSessionId
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.GetAccountIdAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/apps/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "sessions"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.GetAccountIdAppIdSessionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdSessionIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdSessionId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdSessionId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdAppIdQuery: Hashable, Sendable, Form.Coded {
        public var pageNo: Int64?
        public var perPage: Int64?
        public var sortBy: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortBy?
        public var sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortOrder?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var participants: String?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.Status?
        public var search: String?
        public var associatedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            pageNo: Int64? = nil,
            perPage: Int64? = nil,
            sortBy: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortBy? = nil,
            sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortOrder? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            participants: String? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.Status? = nil,
            search: String? = nil,
            associatedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.pageNo = pageNo
            self.perPage = perPage
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.startTime = startTime
            self.endTime = endTime
            self.participants = participants
            self.status = status
            self.search = search
            self.associatedId = associatedId
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdAppIdSessionIdQuery: Hashable, Sendable, Form.Coded {
        public var includeBreakoutRooms: Bool?

        public init(includeBreakoutRooms: Bool? = nil) {
            self.includeBreakoutRooms = includeBreakoutRooms
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdAppIdQuery: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery.Data?
        public var paging: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery.Paging?
        public var success: Bool?

        public init(
            data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery.Data? = nil,
            paging: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery.Paging? = nil,
            success: Bool? = nil
        ) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdAppIdSessionId: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitActiveSession?
        public var success: Bool?

        public init(data: Cloudflare.RealtimekitActiveSession? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minutesConsumed
        case createdAt
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live = "LIVE"
        case ended = "ENDED"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var sessions: [Cloudflare.RealtimekitActiveSession]?

        public init(sessions: [Cloudflare.RealtimekitActiveSession]? = nil) {
            self.sessions = sessions
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var endOffset: Double?
        public var startOffset: Double?
        public var totalCount: Double?

        public init(endOffset: Double? = nil, startOffset: Double? = nil, totalCount: Double? = nil) {
            self.endOffset = endOffset
            self.startOffset = startOffset
            self.totalCount = totalCount
        }
    }
}
