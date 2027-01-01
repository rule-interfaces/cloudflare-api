public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create
            func get(accountId: String, appId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Get
            func update(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit/apps"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit/apps"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "realtime/kit/apps"
        \.appId
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageNo: Int64?
        public var perPage: Int64?
        public var search: String?
        public var sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery.SortOrder?

        public init(pageNo: Int64? = nil, perPage: Int64? = nil, search: String? = nil, sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery.SortOrder? = nil) {
            self.pageNo = pageNo
            self.perPage = perPage
            self.search = search
            self.sortOrder = sortOrder
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.Data4]?
        public var paging: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List.Paging?
        public var success: Bool?

        public init(data: [Cloudflare.Data4]? = nil, paging: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List.Paging? = nil, success: Bool? = nil) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.Data5?
        public var success: Bool?

        public init(data: Cloudflare.Data5? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.Data5
        public let success: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update.Success

        public init(data: Cloudflare.Data5) {
            self.data = data
            self.success = .`true`
        }

        private init(data: Cloudflare.Data5, success: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update.Success) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var endOffset: Double?
        public var startOffset: Double?
        public var totalCount: Int64?

        public init(endOffset: Double? = nil, startOffset: Double? = nil, totalCount: Int64? = nil) {
            self.endOffset = endOffset
            self.startOffset = startOffset
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var app: Cloudflare.Data4?

        public init(app: Cloudflare.Data4? = nil) {
            self.app = app
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Daywise: Daywise.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "analytics/daywise"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?

        public init(startDate: String? = nil, endDate: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.RecordingStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DayStats: Hashable, Sendable, JSON.Coded {
        public var day: String?
        public var totalRecordingMinutes: Int64?
        public var totalRecordings: Int64?

        public init(day: String? = nil, totalRecordingMinutes: Int64? = nil, totalRecordings: Int64? = nil) {
            self.day = day
            self.totalRecordingMinutes = totalRecordingMinutes
            self.totalRecordings = totalRecordings
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.SessionStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DayStats: Hashable, Sendable, JSON.Coded {
        public var day: String?
        public var totalSessionMinutes: Double?
        public var totalSessions: Int64?

        public init(day: String? = nil, totalSessionMinutes: Double? = nil, totalSessions: Int64? = nil) {
            self.day = day
            self.totalSessionMinutes = totalSessionMinutes
            self.totalSessions = totalSessions
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordingStats: Hashable, Sendable, JSON.Coded {
        public var dayStats: [CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.RecordingStats.DayStats]?
        public var recordingCount: Int64?
        public var recordingMinutesConsumed: Double?

        public init(
            dayStats: [CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.RecordingStats.DayStats]? = nil,
            recordingCount: Int64? = nil,
            recordingMinutesConsumed: Double? = nil
        ) {
            self.dayStats = dayStats
            self.recordingCount = recordingCount
            self.recordingMinutesConsumed = recordingMinutesConsumed
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionStats: Hashable, Sendable, JSON.Coded {
        public var dayStats: [CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.SessionStats.DayStats]?
        public var sessionsCount: Int64?
        public var sessionsMinutesConsumed: Double?

        public init(
            dayStats: [CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.SessionStats.DayStats]? = nil,
            sessionsCount: Int64? = nil,
            sessionsMinutesConsumed: Double? = nil
        ) {
            self.dayStats = dayStats
            self.sessionsCount = sessionsCount
            self.sessionsMinutesConsumed = sessionsMinutesConsumed
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var recordingStats: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.RecordingStats?
        public var sessionStats: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.SessionStats?

        public init(
            recordingStats: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.RecordingStats? = nil,
            sessionStats: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get.Data.SessionStats? = nil
        ) {
            self.recordingStats = recordingStats
            self.sessionStats = sessionStats
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Daywise: Daywise.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "analytics/livestreams/daywise"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64?
        public var endTime: Int64?
        public var filters: String?

        public init(startTime: Int64? = nil, endTime: Int64? = nil, filters: String? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.filters = filters
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get.Data]?
        public var success: Bool?

        public init(data: [CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get.Data]? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var date: String?
        public var totalIngestSeconds: Double?
        public var totalViewerSeconds: Double?

        public init(count: Int64? = nil, date: String? = nil, totalIngestSeconds: Double? = nil, totalViewerSeconds: Double? = nil) {
            self.count = count
            self.date = date
            self.totalIngestSeconds = totalIngestSeconds
            self.totalViewerSeconds = totalViewerSeconds
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overall: Overall.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "analytics/livestreams/overall"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64?
        public var endTime: Int64?
        public var filters: String?

        public init(startTime: Int64? = nil, endTime: Int64? = nil, filters: String? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.filters = filters
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get.Data?
        public var success: Bool?

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get.Data? = nil, success: Bool? = nil) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var totalIngestSeconds: Double?
        public var totalViewerSeconds: Double?

        public init(count: Int64? = nil, totalIngestSeconds: Double? = nil, totalViewerSeconds: Double? = nil) {
            self.count = count
            self.totalIngestSeconds = totalIngestSeconds
            self.totalViewerSeconds = totalViewerSeconds
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Livestreams: Livestreams.Interface, Sendable {
        public protocol Interface {
            var daywise: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise { get }
            var overall: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall { get }
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var daywise: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise { get }
            var livestreams: CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams { get }
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Analytics: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, appId: String, livestreamSessionId: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "livestreams/sessions"
        \.livestreamSessionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitLivestreamSession
        public var success: Bool

        public init(data: Cloudflare.RealtimekitLivestreamSession, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveLivestreamSession: ActiveLivestreamSession.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                livestreamId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/{}/livestreams/sessions/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "livestreams"
        \.livestreamId
        "active-livestream-session"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get.Data
        public var success: Bool

        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var livestream: Cloudflare.RealtimekitLivestream
        public var session: Cloudflare.RealtimekitLivestreamSession

        public init(livestream: Cloudflare.RealtimekitLivestream, session: Cloudflare.RealtimekitLivestreamSession) {
            self.livestream = livestream
            self.session = session
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Livestreams: Livestreams.Interface, Sendable {
        public protocol Interface {
            var sessions: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions { get }
            var activeLivestreamSession: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession { get }
            func list(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.List
            func get(
                accountId: String,
                appId: String,
                livestreamId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.Get
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/apps/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "livestreams"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "livestreams"
        \.livestreamId
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var excludeMeetings: Bool?
        public var perPage: Int64?
        public var pageNo: Int64?
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.Status?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.SortOrder?

        public init(
            excludeMeetings: Bool? = nil,
            perPage: Int64? = nil,
            pageNo: Int64? = nil,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.Status? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.SortOrder? = nil
        ) {
            self.excludeMeetings = excludeMeetings
            self.perPage = perPage
            self.pageNo = pageNo
            self.status = status
            self.startTime = startTime
            self.endTime = endTime
            self.sortOrder = sortOrder
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request {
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

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitLivestream]
        public var paging: Cloudflare.RealtimekitPagingInfo
        public var success: Bool

        public init(data: [Cloudflare.RealtimekitLivestream], paging: Cloudflare.RealtimekitPagingInfo, success: Bool) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.Data6
        public var paging: Cloudflare.RealtimekitPagingInfo
        public var success: Bool

        public init(data: Cloudflare.Data6, paging: Cloudflare.RealtimekitPagingInfo, success: Bool) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live = "LIVE"
        case idle = "IDLE"
        case errored = "ERRORED"
        case invoked = "INVOKED"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case dsc = "DSC"
    }
}
