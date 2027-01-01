public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_8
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
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery
            func get(
                accountId: String,
                appId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                participantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdParticipantIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.GetAccountIdAppIdSessionIdQuery: HTTP.Operation {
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
        "participants"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.GetAccountIdAppIdSessionIdParticipantId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "participants"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdParticipantIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(
            HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId.coder),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdAppIdSessionIdQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var pageNo: Int64?
        public var perPage: Int64?
        public var sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortOrder?
        public var sortBy: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortBy?
        public var includePeerEvents: Bool?
        public var view: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.View?

        public init(
            search: String? = nil,
            pageNo: Int64? = nil,
            perPage: Int64? = nil,
            sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortOrder? = nil,
            sortBy: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortBy? = nil,
            includePeerEvents: Bool? = nil,
            view: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.View? = nil
        ) {
            self.search = search
            self.pageNo = pageNo
            self.perPage = perPage
            self.sortOrder = sortOrder
            self.sortBy = sortBy
            self.includePeerEvents = includePeerEvents
            self.view = view
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdAppIdSessionIdParticipantIdQuery: Hashable, Sendable, Form.Coded {
        public var includePeerEvents: Bool?

        public init(includePeerEvents: Bool? = nil) {
            self.includePeerEvents = includePeerEvents
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdAppIdSessionIdQuery: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdAppIdSessionIdParticipantId: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.View {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case joinedAt
        case duration
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case raw
        case consolidated
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var participants: [Cloudflare.RealtimekitParticipantsList]?

        public init(participants: [Cloudflare.RealtimekitParticipantsList]? = nil) {
            self.participants = participants
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var participant: Cloudflare.RealtimekitParticipantsList?

        public init(participant: Cloudflare.RealtimekitParticipantsList? = nil) {
            self.participant = participant
        }
    }
}
