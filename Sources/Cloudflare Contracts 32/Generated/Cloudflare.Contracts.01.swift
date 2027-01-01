public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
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

extension CloudflareContracts32.Radar.Bgp.Hijacks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/hijacks/events"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        @Named("eventId")
        public var eventId: Int64?
        @Named("hijackerAsn")
        public var hijackerAsn: Int64?
        @Named("victimAsn")
        public var victimAsn: Int64?
        @Named("involvedAsn")
        public var involvedAsn: Int64?
        @Named("involvedCountry")
        public var involvedCountry: String?
        public var prefix: String?
        @Named("minConfidence")
        public var minConfidence: Int64?
        @Named("maxConfidence")
        public var maxConfidence: Int64?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortBy")
        public var sortBy: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortOrder?
        public var format: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.Format?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            eventId: Int64? = nil,
            hijackerAsn: Int64? = nil,
            victimAsn: Int64? = nil,
            involvedAsn: Int64? = nil,
            involvedCountry: String? = nil,
            prefix: String? = nil,
            minConfidence: Int64? = nil,
            maxConfidence: Int64? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortBy: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortBy? = nil,
            sortOrder: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortOrder? = nil,
            format: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.Format? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.eventId = eventId
            self.hijackerAsn = hijackerAsn
            self.victimAsn = victimAsn
            self.involvedAsn = involvedAsn
            self.involvedCountry = involvedCountry
            self.prefix = prefix
            self.minConfidence = minConfidence
            self.maxConfidence = maxConfidence
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result, resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id = "ID"
        case time = "TIME"
        case confidence = "CONFIDENCE"
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var score: Int64

        public init(name: String, score: Int64) {
            self.name = name
            self.score = score
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var confidenceScore: Int64
        public var duration: Int64
        public var eventType: Int64
        public var hijackMsgsCount: Int64
        public var hijackerAsn: Int64
        public var hijackerCountry: String
        public var id: Int64
        public var isStale: Bool
        public var maxHijackTs: String
        public var maxMsgTs: String
        public var minHijackTs: String
        public var onGoingCount: Int64
        public var peerAsns: [Int64]
        public var peerIpCount: Int64
        public var prefixes: [String]
        public var tags: [CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result.Events.Tags]
        public var victimAsns: [Int64]
        public var victimCountries: [String]

        public init(
            confidenceScore: Int64,
            duration: Int64,
            eventType: Int64,
            hijackMsgsCount: Int64,
            hijackerAsn: Int64,
            hijackerCountry: String,
            id: Int64,
            isStale: Bool,
            maxHijackTs: String,
            maxMsgTs: String,
            minHijackTs: String,
            onGoingCount: Int64,
            peerAsns: [Int64],
            peerIpCount: Int64,
            prefixes: [String],
            tags: [CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result.Events.Tags],
            victimAsns: [Int64],
            victimCountries: [String]
        ) {
            self.confidenceScore = confidenceScore
            self.duration = duration
            self.eventType = eventType
            self.hijackMsgsCount = hijackMsgsCount
            self.hijackerAsn = hijackerAsn
            self.hijackerCountry = hijackerCountry
            self.id = id
            self.isStale = isStale
            self.maxHijackTs = maxHijackTs
            self.maxMsgTs = maxMsgTs
            self.minHijackTs = minHijackTs
            self.onGoingCount = onGoingCount
            self.peerAsns = peerAsns
            self.peerIpCount = peerIpCount
            self.prefixes = prefixes
            self.tags = tags
            self.victimAsns = victimAsns
            self.victimCountries = victimCountries
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asnInfo: [Cloudflare.AsnInfo]
        public var events: [CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result.Events]
        public var totalMonitors: Int64

        public init(asnInfo: [Cloudflare.AsnInfo], events: [CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get.Result.Events], totalMonitors: Int64) {
            self.asnInfo = asnInfo
            self.events = events
            self.totalMonitors = totalMonitors
        }
    }
}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hijacks: Hijacks.Interface, Sendable {
        public protocol Interface {
            var events: CloudflareContracts32.Radar.Bgp.Hijacks.Events { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Hijacks: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/ips/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.IpVersion]?
        @Named("includeDelay")
        public var includeDelay: Bool?
        public var format: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            ipVersion: [CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.IpVersion]? = nil,
            includeDelay: Bool? = nil,
            format: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.ipVersion = ipVersion
            self.includeDelay = includeDelay
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.AggInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIFTEEN_MINUTES": .fifteenMinutes
            case "ONE_HOUR": .oneHour
            case "ONE_DAY": .oneDay
            case "ONE_WEEK": .oneWeek
            case "ONE_MONTH": .oneMonth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifteenMinutes: "FIFTEEN_MINUTES"
        case .oneHour: "ONE_HOUR"
        case .oneDay: "ONE_DAY"
        case .oneWeek: "ONE_WEEK"
        case .oneMonth: "ONE_MONTH"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.AsnData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Latest: Hashable, Sendable, JSON.Coded {
        public var entriesCount: Double
        public var path: String
        public var timestamp: Double

        public init(entriesCount: Double, path: String, timestamp: Double) {
            self.entriesCount = entriesCount
            self.path = path
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.CountryData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Latest: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var timestamp: Double

        public init(count: Int64, timestamp: Double) {
            self.count = count
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsnData: Hashable, Sendable, JSON.Coded {
        @Named("delaySecs")
        public var delaySecs: Double
        @Named("delayStr")
        public var delayStr: String
        public var healthy: Bool
        public var latest: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.AsnData.Latest

        public init(delaySecs: Double, delayStr: String, healthy: Bool, latest: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.AsnData.Latest) {
            self.delaySecs = delaySecs
            self.delayStr = delayStr
            self.healthy = healthy
            self.latest = latest
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountryData: Hashable, Sendable, JSON.Coded {
        @Named("delaySecs")
        public var delaySecs: Double
        @Named("delayStr")
        public var delayStr: String
        public var healthy: Bool
        public var latest: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.CountryData.Latest

        public init(delaySecs: Double, delayStr: String, healthy: Bool, latest: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.CountryData.Latest) {
            self.delaySecs = delaySecs
            self.delayStr = delayStr
            self.healthy = healthy
            self.latest = latest
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "MIN0_MAX": .min0Max
            case "MIN_MAX": .minMax
            case "RAW_VALUES": .rawValues
            case "PERCENTAGE_CHANGE": .percentageChange
            case "ROLLING_AVERAGE": .rollingAverage
            case "OVERLAPPED_PERCENTAGE": .overlappedPercentage
            case "RATIO": .ratio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .min0Max: "MIN0_MAX"
        case .minMax: "MIN_MAX"
        case .rawValues: "RAW_VALUES"
        case .percentageChange: "PERCENTAGE_CHANGE"
        case .rollingAverage: "ROLLING_AVERAGE"
        case .overlappedPercentage: "OVERLAPPED_PERCENTAGE"
        case .ratio: "RATIO"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta {
    public enum AggInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifteenMinutes
        case oneHour
        case oneDay
        case oneWeek
        case oneMonth
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delay: Hashable, Sendable, JSON.Coded {
        public var asnData: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.AsnData
        public var countryData: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.CountryData
        public var healthy: Bool
        @Named("nowTs")
        public var nowTs: Double

        public init(
            asnData: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.AsnData,
            countryData: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay.CountryData,
            healthy: Bool,
            nowTs: Double
        ) {
            self.asnData = asnData
            self.countryData = countryData
            self.healthy = healthy
            self.nowTs = nowTs
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case min0Max
        case minMax
        case rawValues
        case percentageChange
        case rollingAverage
        case overlappedPercentage
        case ratio
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.AggInterval
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Normalization
        public var units: [Cloudflare.Attributes]
        public var delay: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay?

        public init(
            aggInterval: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.AggInterval,
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Normalization,
            units: [Cloudflare.Attributes],
            delay: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta.Delay? = nil
        ) {
            self.aggInterval = aggInterval
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.units = units
            self.delay = delay
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var ipv4: [String]
        public var ipv6: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(ipv4: [String], ipv6: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta
        @Named("serie_0")
        public var serie0: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Serie0

        public init(meta: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Meta, serie0: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/ips/top/ases"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var metric: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Metric?
        public var country: String?
        public var format: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Format?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            metric: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Metric? = nil,
            country: String? = nil,
            format: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Format? = nil
        ) {
            self.date = date
            self.limit = limit
            self.metric = metric
            self.country = country
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case v424S = "v4_24s"
        case v648S = "v6_48s"
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asns: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        @Named("v4_24s")
        public var v424S: Int64
        @Named("v6_48s")
        public var v648S: Int64

        public init(asn: Int64, v424S: Int64, v648S: Int64) {
            self.asn = asn
            self.v424S = v424S
            self.v648S = v648S
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("anchorTs")
        public var anchorTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var asns: [CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.Result.Asns]
        public var metric: String
        public var country: String?

        public init(anchorTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, asns: [CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get.Result.Asns], metric: String, country: String? = nil) {
            self.anchorTs = anchorTs
            self.asns = asns
            self.metric = metric
            self.country = country
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips.Top: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            var timeseries: CloudflareContracts32.Radar.Bgp.Ips.Timeseries { get }
            var top: CloudflareContracts32.Radar.Bgp.Ips.Top { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Ips: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Leaks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/leaks/events"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        @Named("eventId")
        public var eventId: Int64?
        @Named("leakAsn")
        public var leakAsn: Int64?
        @Named("involvedAsn")
        public var involvedAsn: Int64?
        @Named("involvedCountry")
        public var involvedCountry: String?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortBy")
        public var sortBy: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortOrder?
        public var format: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.Format?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            eventId: Int64? = nil,
            leakAsn: Int64? = nil,
            involvedAsn: Int64? = nil,
            involvedCountry: String? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortBy: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortBy? = nil,
            sortOrder: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortOrder? = nil,
            format: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.Format? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.eventId = eventId
            self.leakAsn = leakAsn
            self.involvedAsn = involvedAsn
            self.involvedCountry = involvedCountry
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.Result
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.Result, resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id = "ID"
        case leaks = "LEAKS"
        case peers = "PEERS"
        case prefixes = "PREFIXES"
        case origins = "ORIGINS"
        case time = "TIME"
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var countries: [String]
        public var detectedTs: String
        public var finished: Bool
        public var id: Int64
        public var leakAsn: Int64
        public var leakCount: Int64
        public var leakSeg: [Int64]
        public var leakType: Int64
        public var maxTs: String
        public var minTs: String
        public var originCount: Int64
        public var peerCount: Int64
        public var prefixCount: Int64

        public init(
            countries: [String],
            detectedTs: String,
            finished: Bool,
            id: Int64,
            leakAsn: Int64,
            leakCount: Int64,
            leakSeg: [Int64],
            leakType: Int64,
            maxTs: String,
            minTs: String,
            originCount: Int64,
            peerCount: Int64,
            prefixCount: Int64
        ) {
            self.countries = countries
            self.detectedTs = detectedTs
            self.finished = finished
            self.id = id
            self.leakAsn = leakAsn
            self.leakCount = leakCount
            self.leakSeg = leakSeg
            self.leakType = leakType
            self.maxTs = maxTs
            self.minTs = minTs
            self.originCount = originCount
            self.peerCount = peerCount
            self.prefixCount = prefixCount
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asnInfo: [Cloudflare.AsnInfo]
        public var events: [CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.Result.Events]

        public init(asnInfo: [Cloudflare.AsnInfo], events: [CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get.Result.Events]) {
            self.asnInfo = asnInfo
            self.events = events
        }
    }
}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Leaks: Leaks.Interface, Sendable {
        public protocol Interface {
            var events: CloudflareContracts32.Radar.Bgp.Leaks.Events { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Leaks: HTTP.Interface {}
