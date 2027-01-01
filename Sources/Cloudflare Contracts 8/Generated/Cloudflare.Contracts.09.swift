public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recordings: Recordings.Interface, Sendable {
        public protocol Interface {
            var activeRecording: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording { get }
            var track: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track { get }
            func list(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create
            func get(
                accountId: String,
                appId: String,
                recordingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get
            func replace(
                accountId: String,
                appId: String,
                recordingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/apps/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "recordings"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "recordings"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "recordings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "recordings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageNo: Int64?
        public var perPage: Int64?
        public var expired: Bool?
        public var search: String?
        public var sortBy: String?
        public var sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.SortOrder?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.Joined<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.Status>?

        public init(
            meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageNo: Int64? = nil,
            perPage: Int64? = nil,
            expired: Bool? = nil,
            search: String? = nil,
            sortBy: String? = nil,
            sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.SortOrder? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.Joined<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.Status>? = nil
        ) {
            self.meetingId = meetingId
            self.pageNo = pageNo
            self.perPage = perPage
            self.expired = expired
            self.search = search
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.startTime = startTime
            self.endTime = endTime
            self.status = status
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var allowMultipleRecordings: Bool?
        public var audioConfig: Cloudflare.RealtimekitAudioConfig?
        public var fileNamePrefix: String?
        public var interactiveConfig: Cloudflare.RealtimekitInteractiveConfig?
        public var maxSeconds: Int64?
        public var realtimekitBucketConfig: Cloudflare.RealtimekitRealtimekitBucketConfig?
        public var rtmpOutConfig: Cloudflare.RealtimekitLivestreamingConfig?
        public var storageConfig: Cloudflare.RealtimekitStorageConfig?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var videoConfig: Cloudflare.RealtimekitVideoConfig?

        public init(
            meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            allowMultipleRecordings: Bool? = nil,
            audioConfig: Cloudflare.RealtimekitAudioConfig? = nil,
            fileNamePrefix: String? = nil,
            interactiveConfig: Cloudflare.RealtimekitInteractiveConfig? = nil,
            maxSeconds: Int64? = nil,
            realtimekitBucketConfig: Cloudflare.RealtimekitRealtimekitBucketConfig? = nil,
            rtmpOutConfig: Cloudflare.RealtimekitLivestreamingConfig? = nil,
            storageConfig: Cloudflare.RealtimekitStorageConfig? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            videoConfig: Cloudflare.RealtimekitVideoConfig? = nil
        ) {
            self.meetingId = meetingId
            self.allowMultipleRecordings = allowMultipleRecordings
            self.audioConfig = audioConfig
            self.fileNamePrefix = fileNamePrefix
            self.interactiveConfig = interactiveConfig
            self.maxSeconds = maxSeconds
            self.realtimekitBucketConfig = realtimekitBucketConfig
            self.rtmpOutConfig = rtmpOutConfig
            self.storageConfig = storageConfig
            self.url = url
            self.videoConfig = videoConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace.Action

        public init(action: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace.Action) {
            self.action = action
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Data]
        public var paging: Cloudflare.RealtimekitPagingInfo
        public var success: Bool

        public init(data: [CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Data], paging: Cloudflare.RealtimekitPagingInfo, success: Bool) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoked = "INVOKED"
        case recording = "RECORDING"
        case uploading = "UPLOADING"
        case uploaded = "UPLOADED"
        case errored = "ERRORED"
        case paused = "PAUSED"
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOKED": .invoked
            case "RECORDING": .recording
            case "UPLOADING": .uploading
            case "UPLOADED": .uploaded
            case "ERRORED": .errored
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoked: "INVOKED"
        case .recording: "RECORDING"
        case .uploading: "UPLOADING"
        case .uploaded: "UPLOADED"
        case .errored: "ERRORED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case recording
        case uploading
        case uploaded
        case errored
        case paused
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var outputFileName: String
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Data.Status
        public var audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var recordingDuration: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var storageConfig: Cloudflare.RealtimekitStorageConfig?
        public var meeting: Cloudflare.RealtimekitMeeting?

        @inline(never)
        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputFileName: String,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List.Data.Status,
            audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            recordingDuration: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageConfig: Cloudflare.RealtimekitStorageConfig? = nil,
            meeting: Cloudflare.RealtimekitMeeting? = nil
        ) {
            self.id = id
            self.invokedTime = invokedTime
            self.outputFileName = outputFileName
            self.status = status
            self.audioDownloadUrl = audioDownloadUrl
            self.downloadUrl = downloadUrl
            self.downloadUrlExpiry = downloadUrlExpiry
            self.fileSize = fileSize
            self.recordingDuration = recordingDuration
            self.sessionId = sessionId
            self.startedTime = startedTime
            self.stoppedTime = stoppedTime
            self.storageConfig = storageConfig
            self.meeting = meeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOKED": .invoked
            case "RECORDING": .recording
            case "UPLOADING": .uploading
            case "UPLOADED": .uploaded
            case "ERRORED": .errored
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoked: "INVOKED"
        case .recording: "RECORDING"
        case .uploading: "UPLOADING"
        case .uploaded: "UPLOADED"
        case .errored: "ERRORED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case recording
        case uploading
        case uploaded
        case errored
        case paused
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var outputFileName: String
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Data.Status
        public var audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var recordingDuration: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startReason: Cloudflare.RealtimekitStartReason?
        public var stopReason: Cloudflare.RealtimekitStopReason?
        public var storageConfig: Cloudflare.RealtimekitStorageConfig?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputFileName: String,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create.Data.Status,
            audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            recordingDuration: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startReason: Cloudflare.RealtimekitStartReason? = nil,
            stopReason: Cloudflare.RealtimekitStopReason? = nil,
            storageConfig: Cloudflare.RealtimekitStorageConfig? = nil
        ) {
            self.id = id
            self.invokedTime = invokedTime
            self.outputFileName = outputFileName
            self.status = status
            self.audioDownloadUrl = audioDownloadUrl
            self.downloadUrl = downloadUrl
            self.downloadUrlExpiry = downloadUrlExpiry
            self.fileSize = fileSize
            self.recordingDuration = recordingDuration
            self.sessionId = sessionId
            self.startedTime = startedTime
            self.stoppedTime = stoppedTime
            self.startReason = startReason
            self.stopReason = stopReason
            self.storageConfig = storageConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOKED": .invoked
            case "RECORDING": .recording
            case "UPLOADING": .uploading
            case "UPLOADED": .uploaded
            case "ERRORED": .errored
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoked: "INVOKED"
        case .recording: "RECORDING"
        case .uploading: "UPLOADING"
        case .uploaded: "UPLOADED"
        case .errored: "ERRORED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case recording
        case uploading
        case uploaded
        case errored
        case paused
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var outputFileName: String
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Data.Status
        public var audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var recordingDuration: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startReason: Cloudflare.RealtimekitStartReason?
        public var stopReason: Cloudflare.RealtimekitStopReason?
        public var storageConfig: Cloudflare.RealtimekitStorageConfig?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputFileName: String,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get.Data.Status,
            audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            recordingDuration: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startReason: Cloudflare.RealtimekitStartReason? = nil,
            stopReason: Cloudflare.RealtimekitStopReason? = nil,
            storageConfig: Cloudflare.RealtimekitStorageConfig? = nil
        ) {
            self.id = id
            self.invokedTime = invokedTime
            self.outputFileName = outputFileName
            self.status = status
            self.audioDownloadUrl = audioDownloadUrl
            self.downloadUrl = downloadUrl
            self.downloadUrlExpiry = downloadUrlExpiry
            self.fileSize = fileSize
            self.recordingDuration = recordingDuration
            self.sessionId = sessionId
            self.startedTime = startedTime
            self.stoppedTime = stoppedTime
            self.startReason = startReason
            self.stopReason = stopReason
            self.storageConfig = storageConfig
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "pause": .pause
            case "resume": .resume
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .pause: "pause"
        case .resume: "resume"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case pause
        case resume
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOKED": .invoked
            case "RECORDING": .recording
            case "UPLOADING": .uploading
            case "UPLOADED": .uploaded
            case "ERRORED": .errored
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoked: "INVOKED"
        case .recording: "RECORDING"
        case .uploading: "UPLOADING"
        case .uploaded: "UPLOADED"
        case .errored: "ERRORED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case recording
        case uploading
        case uploaded
        case errored
        case paused
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var outputFileName: String
        public var status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Data.Status
        public var audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var recordingDuration: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startReason: Cloudflare.RealtimekitStartReason?
        public var stopReason: Cloudflare.RealtimekitStopReason?
        public var storageConfig: Cloudflare.RealtimekitStorageConfig?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputFileName: String,
            status: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace.Data.Status,
            audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            recordingDuration: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startReason: Cloudflare.RealtimekitStartReason? = nil,
            stopReason: Cloudflare.RealtimekitStopReason? = nil,
            storageConfig: Cloudflare.RealtimekitStorageConfig? = nil
        ) {
            self.id = id
            self.invokedTime = invokedTime
            self.outputFileName = outputFileName
            self.status = status
            self.audioDownloadUrl = audioDownloadUrl
            self.downloadUrl = downloadUrl
            self.downloadUrlExpiry = downloadUrlExpiry
            self.fileSize = fileSize
            self.recordingDuration = recordingDuration
            self.sessionId = sessionId
            self.startedTime = startedTime
            self.stoppedTime = stoppedTime
            self.startReason = startReason
            self.stopReason = stopReason
            self.storageConfig = storageConfig
        }
    }
}
