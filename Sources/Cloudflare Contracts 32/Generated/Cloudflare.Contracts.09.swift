public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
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

extension CloudflareContracts32.Radar.Cves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Epss: Epss.Interface, Sendable {
        public protocol Interface {
            func get(cveId: String, _ query: CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Epss.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Epss: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.Epss.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/cves/capecs/{}", "client/v4/radar/cves/cwes/{}", "client/v4/radar/cves/summary/{}", "client/v4/radar/cves/timeseries_groups/{}")
        "client/v4/radar/cves"
        \.cveId
        "epss"
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Epss.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.Epss {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.Epss.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var format: CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery.Format?

        public init(
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            format: CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery.Format? = nil
        ) {
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Epss {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.Epss.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Events.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODEL": .model
            case "SHIFT": .shift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .model: "MODEL"
        case .shift: "SHIFT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Events {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case model
        case shift
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var type: CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Events.TypeValue
        public var changed: Double?
        public var model: String?

        public init(date: String, type: CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Events.TypeValue, changed: Double? = nil, model: String? = nil) {
            self.date = date
            self.type = type
            self.changed = changed
            self.model = model
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Scores: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var percentile: Double?
        public var score: Double?

        public init(date: String, percentile: Double? = nil, score: Double? = nil) {
            self.date = date
            self.percentile = percentile
            self.score = score
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Epss.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("cveId")
        public var cveId: String
        public var events: [CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Events]
        public var scores: [CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Scores]
        public var until: String?

        public init(
            cveId: String,
            events: [CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Events],
            scores: [CloudflareContracts32.Radar.Cves.Epss.Reply.Get.Result.Scores],
            until: String? = nil
        ) {
            self.cveId = cveId
            self.events = events
            self.scores = scores
            self.until = until
        }
    }
}

extension CloudflareContracts32.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cves: Cves.Interface, Sendable {
        public protocol Interface {
            var capecs: CloudflareContracts32.Radar.Cves.Capecs { get }
            var cwes: CloudflareContracts32.Radar.Cves.Cwes { get }
            var summary: CloudflareContracts32.Radar.Cves.Summary { get }
            var timeseries: CloudflareContracts32.Radar.Cves.Timeseries { get }
            var timeseriesGroups: CloudflareContracts32.Radar.Cves.TimeseriesGroups { get }
            var epss: CloudflareContracts32.Radar.Cves.Epss { get }
            func get(_ query: CloudflareContracts32.Radar.Cves.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Reply.GetQuery
            func get(cveId: String, _ query: CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Reply.GetCveId
        }
    }
}

extension CloudflareContracts32.Radar.Cves: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/cves"
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.GetCveId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/cves/timeseries")
        "client/v4/radar/cves"
        \.cveId
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Reply.GetCveId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Reply.GetCveId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var severity: [CloudflareContracts32.Radar.Cves.Request.GetQuery.Severity]?
        public var state: [CloudflareContracts32.Radar.Cves.Request.GetQuery.State]?
        public var kev: Bool?
        public var assigner: [String]?
        @Named("cvssSource")
        public var cvssSource: [String]?
        @Named("scoreMin")
        public var scoreMin: Double?
        @Named("scoreMax")
        public var scoreMax: Double?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortBy")
        public var sortBy: CloudflareContracts32.Radar.Cves.Request.GetQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: CloudflareContracts32.Radar.Cves.Request.GetQuery.SortOrder?
        public var limit: Int64?
        public var offset: Int64?
        public var format: CloudflareContracts32.Radar.Cves.Request.GetQuery.Format?

        public init(
            query: String? = nil,
            severity: [CloudflareContracts32.Radar.Cves.Request.GetQuery.Severity]? = nil,
            state: [CloudflareContracts32.Radar.Cves.Request.GetQuery.State]? = nil,
            kev: Bool? = nil,
            assigner: [String]? = nil,
            cvssSource: [String]? = nil,
            scoreMin: Double? = nil,
            scoreMax: Double? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortBy: CloudflareContracts32.Radar.Cves.Request.GetQuery.SortBy? = nil,
            sortOrder: CloudflareContracts32.Radar.Cves.Request.GetQuery.SortOrder? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            format: CloudflareContracts32.Radar.Cves.Request.GetQuery.Format? = nil
        ) {
            self.query = query
            self.severity = severity
            self.state = state
            self.kev = kev
            self.assigner = assigner
            self.cvssSource = cvssSource
            self.scoreMin = scoreMin
            self.scoreMax = scoreMax
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.limit = limit
            self.offset = offset
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCveIdQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery.Format?

        public init(format: CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCveId: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical = "CRITICAL"
        case high = "HIGH"
        case medium = "MEDIUM"
        case low = "LOW"
        case none = "NONE"
        case unscored = "UNSCORED"
    }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published = "PUBLISHED"
        case rejected = "REJECTED"
    }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published = "PUBLISHED"
        case score = "SCORE"
    }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts32.Radar.Cves.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.CvssVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "4.0": ._40
            case "3.1": ._31
            case "3.0": ._30
            case "2.0": ._20
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._40: "4.0"
        case ._31: "3.1"
        case ._30: "3.0"
        case ._20: "2.0"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "CRITICAL": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .critical: "CRITICAL"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PUBLISHED": .published
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "PUBLISHED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves {
    public enum CvssVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _40
        case _31
        case _30
        case _20
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kev: Hashable, Sendable, JSON.Coded {
        @Named("dateAdded")
        public var dateAdded: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(dateAdded: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.dateAdded = dateAdded
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case rejected
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cves: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var published: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.State
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("cvssVersion")
        public var cvssVersion: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.CvssVersion?
        @Named("fixAvailable")
        public var fixAvailable: Bool?
        public var kev: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.Kev?
        public var score: Double?
        public var severity: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.Severity?
        public var title: String?

        public init(
            description: String,
            id: String,
            published: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.State,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cvssVersion: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.CvssVersion? = nil,
            fixAvailable: Bool? = nil,
            kev: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.Kev? = nil,
            score: Double? = nil,
            severity: CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves.Severity? = nil,
            title: String? = nil
        ) {
            self.description = description
            self.id = id
            self.published = published
            self.state = state
            self.updated = updated
            self.cvssVersion = cvssVersion
            self.fixAvailable = fixAvailable
            self.kev = kev
            self.score = score
            self.severity = severity
            self.title = title
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cves: [CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves]
        @Named("totalCount")
        public var totalCount: Int64

        public init(cves: [CloudflareContracts32.Radar.Cves.Reply.GetQuery.Result.Cves], totalCount: Int64) {
            self.cves = cves
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected.Versions.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "affected": .affected
            case "unaffected": .unaffected
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .affected: "affected"
        case .unaffected: "unaffected"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected.Versions {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affected
        case unaffected
        case unknown
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected.Versions.Status
        public var version: String
        @Named("lessThan")
        public var lessThan: String?
        @Named("lessThanOrEqual")
        public var lessThanOrEqual: String?

        public init(status: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected.Versions.Status, version: String, lessThan: String? = nil, lessThanOrEqual: String? = nil) {
            self.status = status
            self.version = version
            self.lessThan = lessThan
            self.lessThanOrEqual = lessThanOrEqual
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "CRITICAL": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .critical: "CRITICAL"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIMARY": .primary
            case "SECONDARY": .secondary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "PRIMARY"
        case .secondary: "SECONDARY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "4.0": ._40
            case "3.1": ._31
            case "3.0": ._30
            case "2.0": ._20
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._40: "4.0"
        case ._31: "3.1"
        case ._30: "3.0"
        case ._20: "2.0"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case secondary
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _40
        case _31
        case _30
        case _20
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.CvssVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "4.0": ._40
            case "3.1": ._31
            case "3.0": ._30
            case "2.0": ._20
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._40: "4.0"
        case ._31: "3.1"
        case ._30: "3.0"
        case ._20: "2.0"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "CRITICAL": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .critical: "CRITICAL"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cvelist: Hashable, Sendable, JSON.Coded {
        @Named("dateUpdated")
        public var dateUpdated: String

        public init(dateUpdated: String) {
            self.dateUpdated = dateUpdated
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nvd: Hashable, Sendable, JSON.Coded {
        @Named("lastModified")
        public var lastModified: String
        public var status: String

        public init(lastModified: String, status: String) {
            self.lastModified = lastModified
            self.status = status
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc.Exploitation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "POC": .poc
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .poc: "POC"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc.TechnicalImpact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PARTIAL": .partial
            case "TOTAL": .total
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .partial: "PARTIAL"
        case .total: "TOTAL"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc {
    public enum Exploitation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case poc
        case active
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc {
    public enum TechnicalImpact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case partial
        case total
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PUBLISHED": .published
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "PUBLISHED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Weaknesses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackPatterns: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var likelihood: String?
        public var name: String?
        public var severity: String?

        public init(id: String, likelihood: String? = nil, name: String? = nil, severity: String? = nil) {
            self.id = id
            self.likelihood = likelihood
            self.name = name
            self.severity = severity
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affected: Hashable, Sendable, JSON.Coded {
        public var product: String
        public var versions: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected.Versions]
        @Named("collectionURL")
        public var collectionUrl: String?
        public var vendor: String?

        public init(product: String, versions: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected.Versions], collectionUrl: String? = nil, vendor: String? = nil) {
            self.product = product
            self.versions = versions
            self.collectionUrl = collectionUrl
            self.vendor = vendor
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cpes: Hashable, Sendable, JSON.Coded {
        public var criteria: String
        @Named("versionEndExcluding")
        public var versionEndExcluding: String?
        @Named("versionEndIncluding")
        public var versionEndIncluding: String?
        @Named("versionStartExcluding")
        public var versionStartExcluding: String?
        @Named("versionStartIncluding")
        public var versionStartIncluding: String?

        public init(criteria: String, versionEndExcluding: String? = nil, versionEndIncluding: String? = nil, versionStartExcluding: String? = nil, versionStartIncluding: String? = nil) {
            self.criteria = criteria
            self.versionEndExcluding = versionEndExcluding
            self.versionEndIncluding = versionEndIncluding
            self.versionStartExcluding = versionStartExcluding
            self.versionStartIncluding = versionStartIncluding
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cvss: Hashable, Sendable, JSON.Coded {
        public var score: Double
        public var severity: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.Severity
        public var source: Cloudflare.AttackTechniques
        public var type: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.TypeValue
        public var vector: String
        public var version: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.Version

        public init(
            score: Double,
            severity: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.Severity,
            source: Cloudflare.AttackTechniques,
            type: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.TypeValue,
            vector: String,
            version: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss.Version
        ) {
            self.score = score
            self.severity = severity
            self.source = source
            self.type = type
            self.vector = vector
            self.version = version
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    public enum CvssVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _40
        case _31
        case _30
        case _20
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Epss: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var percentile: Double
        public var score: Double

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, percentile: Double, score: Double) {
            self.date = date
            self.percentile = percentile
            self.score = score
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kev: Hashable, Sendable, JSON.Coded {
        @Named("dateAdded")
        public var dateAdded: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var name: String
        @Named("dueDate")
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("forensicTriage")
        public var forensicTriage: Bool?
        public var ransomware: Bool?
        @Named("requiredAction")
        public var requiredAction: String?

        public init(
            dateAdded: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            name: String,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            forensicTriage: Bool? = nil,
            ransomware: Bool? = nil,
            requiredAction: String? = nil
        ) {
            self.dateAdded = dateAdded
            self.name = name
            self.dueDate = dueDate
            self.forensicTriage = forensicTriage
            self.ransomware = ransomware
            self.requiredAction = requiredAction
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var tags: [String]?

        public init(url: String, tags: [String]? = nil) {
            self.url = url
            self.tags = tags
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var cvelist: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources.Cvelist?
        public var nvd: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources.Nvd?

        public init(cvelist: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources.Cvelist? = nil, nvd: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources.Nvd? = nil) {
            self.cvelist = cvelist
            self.nvd = nvd
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssvc: Hashable, Sendable, JSON.Coded {
        public var automatable: Bool
        public var exploitation: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc.Exploitation
        @Named("technicalImpact")
        public var technicalImpact: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc.TechnicalImpact
        public var assessed: String?

        public init(
            automatable: Bool,
            exploitation: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc.Exploitation,
            technicalImpact: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc.TechnicalImpact,
            assessed: String? = nil
        ) {
            self.automatable = automatable
            self.exploitation = exploitation
            self.technicalImpact = technicalImpact
            self.assessed = assessed
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case rejected
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weaknesses: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var abstraction: String?
        @Named("affectedResources")
        public var affectedResources: [String]?
        @Named("alternateTerms")
        public var alternateTerms: [Cloudflare.AlternateTerms]?
        @Named("attackPatterns")
        public var attackPatterns: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Weaknesses.AttackPatterns]?
        public var consequences: [Cloudflare.Consequences]?
        public var description: String?
        @Named("detectionMethods")
        public var detectionMethods: [Cloudflare.DetectionMethods]?
        @Named("extendedDescription")
        public var extendedDescription: String?
        @Named("functionalAreas")
        public var functionalAreas: [String]?
        public var introduction: [Cloudflare.Introduction]?
        @Named("likelihoodOfExploit")
        public var likelihoodOfExploit: String?
        @Named("mappingUsage")
        public var mappingUsage: String?
        public var mitigations: [Cloudflare.Mitigations]?
        public var modified: String?
        public var name: String?
        @Named("observedExamples")
        public var observedExamples: [Cloudflare.ObservedExamples]?
        public var ordinalities: [Cloudflare.Ordinalities]?
        public var parents: [Cloudflare.AttackTechniques]?
        public var platforms: Cloudflare.Platforms?
        @Named("relatedWeaknesses")
        public var relatedWeaknesses: [Cloudflare.RelatedWeaknesses]?
        public var submitted: String?
        @Named("taxonomyMappings")
        public var taxonomyMappings: [Cloudflare.TaxonomyMappings]?

        public init(
            id: String,
            abstraction: String? = nil,
            affectedResources: [String]? = nil,
            alternateTerms: [Cloudflare.AlternateTerms]? = nil,
            attackPatterns: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Weaknesses.AttackPatterns]? = nil,
            consequences: [Cloudflare.Consequences]? = nil,
            description: String? = nil,
            detectionMethods: [Cloudflare.DetectionMethods]? = nil,
            extendedDescription: String? = nil,
            functionalAreas: [String]? = nil,
            introduction: [Cloudflare.Introduction]? = nil,
            likelihoodOfExploit: String? = nil,
            mappingUsage: String? = nil,
            mitigations: [Cloudflare.Mitigations]? = nil,
            modified: String? = nil,
            name: String? = nil,
            observedExamples: [Cloudflare.ObservedExamples]? = nil,
            ordinalities: [Cloudflare.Ordinalities]? = nil,
            parents: [Cloudflare.AttackTechniques]? = nil,
            platforms: Cloudflare.Platforms? = nil,
            relatedWeaknesses: [Cloudflare.RelatedWeaknesses]? = nil,
            submitted: String? = nil,
            taxonomyMappings: [Cloudflare.TaxonomyMappings]? = nil
        ) {
            self.id = id
            self.abstraction = abstraction
            self.affectedResources = affectedResources
            self.alternateTerms = alternateTerms
            self.attackPatterns = attackPatterns
            self.consequences = consequences
            self.description = description
            self.detectionMethods = detectionMethods
            self.extendedDescription = extendedDescription
            self.functionalAreas = functionalAreas
            self.introduction = introduction
            self.likelihoodOfExploit = likelihoodOfExploit
            self.mappingUsage = mappingUsage
            self.mitigations = mitigations
            self.modified = modified
            self.name = name
            self.observedExamples = observedExamples
            self.ordinalities = ordinalities
            self.parents = parents
            self.platforms = platforms
            self.relatedWeaknesses = relatedWeaknesses
            self.submitted = submitted
            self.taxonomyMappings = taxonomyMappings
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cve: Hashable, Sendable, JSON.Coded {
        public var affected: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected]
        public var cpes: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cpes]
        public var cvss: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss]
        public var description: String
        public var id: String
        public var published: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var references: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.References]
        public var sources: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources
        public var state: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.State
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var weaknesses: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Weaknesses]
        public var assigner: Cloudflare.AttackTechniques?
        public var cna: String?
        @Named("cvssVersion")
        public var cvssVersion: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.CvssVersion?
        public var epss: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Epss?
        @Named("fixAvailable")
        public var fixAvailable: Bool?
        public var kev: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Kev?
        public var score: Double?
        public var severity: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Severity?
        public var solutions: [String]?
        public var ssvc: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc?
        public var title: String?
        public var workarounds: [String]?

        public init(
            affected: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Affected],
            cpes: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cpes],
            cvss: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Cvss],
            description: String,
            id: String,
            published: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            references: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.References],
            sources: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Sources,
            state: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.State,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            weaknesses: [CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Weaknesses],
            assigner: Cloudflare.AttackTechniques? = nil,
            cna: String? = nil,
            cvssVersion: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.CvssVersion? = nil,
            epss: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Epss? = nil,
            fixAvailable: Bool? = nil,
            kev: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Kev? = nil,
            score: Double? = nil,
            severity: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Severity? = nil,
            solutions: [String]? = nil,
            ssvc: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve.Ssvc? = nil,
            title: String? = nil,
            workarounds: [String]? = nil
        ) {
            self.affected = affected
            self.cpes = cpes
            self.cvss = cvss
            self.description = description
            self.id = id
            self.published = published
            self.references = references
            self.sources = sources
            self.state = state
            self.updated = updated
            self.weaknesses = weaknesses
            self.assigner = assigner
            self.cna = cna
            self.cvssVersion = cvssVersion
            self.epss = epss
            self.fixAvailable = fixAvailable
            self.kev = kev
            self.score = score
            self.severity = severity
            self.solutions = solutions
            self.ssvc = ssvc
            self.title = title
            self.workarounds = workarounds
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Reply.GetCveId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cve: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve

        public init(cve: CloudflareContracts32.Radar.Cves.Reply.GetCveId.Result.Cve) {
            self.cve = cve
        }
    }
}
