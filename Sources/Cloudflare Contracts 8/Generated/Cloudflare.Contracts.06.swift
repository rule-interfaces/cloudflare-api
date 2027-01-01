public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_8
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
    public struct Meetings: Meetings.Interface, Sendable {
        public protocol Interface {
            var activeLivestream: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream { get }
            var activeSession: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession { get }
            var livestream: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream { get }
            var participants: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants { get }
            func list(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.List
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create
            func get(
                accountId: String,
                appId: String,
                meetingId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get
            func replace(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace
            func update(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update
            func livestreams(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/apps/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestreams: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "livestreams"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageNo: Int64?
        public var perPage: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var search: String?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery.Status?

        public init(
            pageNo: Int64? = nil,
            perPage: Int64? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            search: String? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery.Status? = nil
        ) {
            self.pageNo = pageNo
            self.perPage = perPage
            self.startTime = startTime
            self.endTime = endTime
            self.search = search
            self.status = status
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var aiConfig: Cloudflare.RealtimekitAIConfig?
        public var enableSip: Bool?
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Int64?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?

        @inline(never)
        public init(
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil,
            enableSip: Bool? = nil,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Int64? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil
        ) {
            self.aiConfig = aiConfig
            self.enableSip = enableSip
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aiConfig: Cloudflare.RealtimekitAIConfig?
        public var enableSip: Bool?
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Int64?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?

        @inline(never)
        public init(
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil,
            enableSip: Bool? = nil,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Int64? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil
        ) {
            self.aiConfig = aiConfig
            self.enableSip = enableSip
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var aiConfig: Cloudflare.RealtimekitAIConfig?
        public var enableSip: Bool?
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Int64?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update.Status?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?

        @inline(never)
        public init(
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil,
            enableSip: Bool? = nil,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Int64? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update.Status? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil
        ) {
            self.aiConfig = aiConfig
            self.enableSip = enableSip
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.status = status
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Livestreams: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var videoConfig: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams.VideoConfig?

        public init(name: String? = nil, videoConfig: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams.VideoConfig? = nil) {
            self.name = name
            self.videoConfig = videoConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitMeeting]
        public var paging: Cloudflare.RealtimekitPagingInfo
        public var success: Bool

        public init(data: [Cloudflare.RealtimekitMeeting], paging: Cloudflare.RealtimekitPagingInfo, success: Bool) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Data?

        @inline(never)
        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Data?

        @inline(never)
        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Data?

        @inline(never)
        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Data?

        @inline(never)
        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Livestreams: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data
        public var success: Bool

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case inactive = "INACTIVE"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Double?
        public var sip: Cloudflare.RealtimekitMeetingSip?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Data.Status?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?
        public var aiConfig: Cloudflare.RealtimekitAIConfig?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Double? = nil,
            sip: Cloudflare.RealtimekitMeetingSip? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create.Data.Status? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil,
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.sip = sip
            self.status = status
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
            self.aiConfig = aiConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Double?
        public var sip: Cloudflare.RealtimekitMeetingSip?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Data.Status?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?
        public var aiConfig: Cloudflare.RealtimekitAIConfig?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Double? = nil,
            sip: Cloudflare.RealtimekitMeetingSip? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get.Data.Status? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil,
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.sip = sip
            self.status = status
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
            self.aiConfig = aiConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Double?
        public var sip: Cloudflare.RealtimekitMeetingSip?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Data.Status?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?
        public var aiConfig: Cloudflare.RealtimekitAIConfig?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Double? = nil,
            sip: Cloudflare.RealtimekitMeetingSip? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace.Data.Status? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil,
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.sip = sip
            self.status = status
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
            self.aiConfig = aiConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Double?
        public var sip: Cloudflare.RealtimekitMeetingSip?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Data.Status?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?
        public var aiConfig: Cloudflare.RealtimekitAIConfig?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Double? = nil,
            sip: Cloudflare.RealtimekitMeetingSip? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update.Data.Status? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil,
            aiConfig: Cloudflare.RealtimekitAIConfig? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.sip = sip
            self.status = status
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
            self.aiConfig = aiConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoConfig: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var width: Int64?

        public init(height: Int64? = nil, width: Int64? = nil) {
            self.height = height
            self.width = width
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIVE": .live
            case "IDLE": .idle
            case "ERRORED": .errored
            case "INVOKED": .invoked
            case "METRICS_READY": .metricsReady
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "LIVE"
        case .idle: "IDLE"
        case .errored: "ERRORED"
        case .invoked: "INVOKED"
        case .metricsReady: "METRICS_READY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case idle
        case errored
        case invoked
        case metricsReady
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "ingestServer": ingestServer as Any,
                "playbackUrl": playbackUrl as Any,
                "status": status as Any,
                "streamKey": "hidden",
                "meetingId": meetingId as Any,
                "name": name as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ingestServer: String
        public var playbackUrl: String
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data.Status
        public var streamKey: String
        public var meetingId: String?
        public var name: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ingestServer: String,
            playbackUrl: String,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams.Data.Status,
            streamKey: String,
            meetingId: String? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.ingestServer = ingestServer
            self.playbackUrl = playbackUrl
            self.status = status
            self.streamKey = streamKey
            self.meetingId = meetingId
            self.name = name
        }
    }
}
