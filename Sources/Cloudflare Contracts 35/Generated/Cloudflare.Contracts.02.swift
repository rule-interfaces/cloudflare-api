public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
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

extension CloudflareContracts35.Radar.Quality.Iqi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetOriginsTimeseriesGroupReply
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/quality/iqi/timeseries_groups"
        HTTP.Query.form(CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetOriginsTimeseriesGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetOriginsTimeseriesGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metric: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Metric
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var interpolation: Bool?
        public var format: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            metric: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Metric,
            aggInterval: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            interpolation: Bool? = nil,
            format: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.metric = metric
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.interpolation = interpolation
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bandwidth = "BANDWIDTH"
        case dns = "DNS"
        case latency = "LATENCY"
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Quality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Iqi: Iqi.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts35.Radar.Quality.Iqi.Summary { get }
            var timeseriesGroups: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Speed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Histogram: Histogram.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/quality/speed/histogram"
        HTTP.Query.form(CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("bucketSize")
        public var bucketSize: Int64?
        @Named("metricGroup")
        public var metricGroup: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.MetricGroup?
        public var format: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            bucketSize: Int64? = nil,
            metricGroup: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.MetricGroup? = nil,
            format: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.bucketSize = bucketSize
            self.metricGroup = metricGroup
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.MetricGroup {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery {
    public enum MetricGroup: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bandwidth = "BANDWIDTH"
        case latency = "LATENCY"
        case jitter = "JITTER"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Meta.Normalization {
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

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Meta {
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

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Histogram0: Hashable, Sendable, JSON.Coded {
        @Named("bandwidthDownload")
        public var bandwidthDownload: [String]
        @Named("bandwidthUpload")
        public var bandwidthUpload: [String]
        @Named("bucketMin")
        public var bucketMin: [String]

        public init(bandwidthDownload: [String], bandwidthUpload: [String], bucketMin: [String]) {
            self.bandwidthDownload = bandwidthDownload
            self.bandwidthUpload = bandwidthUpload
            self.bucketMin = bucketMin
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("bucketSize")
        public var bucketSize: Int64
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Meta.Normalization
        @Named("totalTests")
        public var totalTests: [Int64]
        public var units: [Cloudflare.Attributes]

        public init(
            bucketSize: Int64,
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Meta.Normalization,
            totalTests: [Int64],
            units: [Cloudflare.Attributes]
        ) {
            self.bucketSize = bucketSize
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.totalTests = totalTests
            self.units = units
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("histogram_0")
        public var histogram0: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Histogram0
        public var meta: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Meta

        public init(histogram0: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Histogram0, meta: CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get.Result.Meta) {
            self.histogram0 = histogram0
            self.meta = meta
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/quality/speed/summary"
        HTTP.Query.form(CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var format: CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("bandwidthDownload")
        public var bandwidthDownload: String
        @Named("bandwidthUpload")
        public var bandwidthUpload: String
        @Named("jitterIdle")
        public var jitterIdle: String
        @Named("jitterLoaded")
        public var jitterLoaded: String
        @Named("latencyIdle")
        public var latencyIdle: String
        @Named("latencyLoaded")
        public var latencyLoaded: String
        @Named("packetLoss")
        public var packetLoss: String

        public init(bandwidthDownload: String, bandwidthUpload: String, jitterIdle: String, jitterLoaded: String, latencyIdle: String, latencyLoaded: String, packetLoss: String) {
            self.bandwidthDownload = bandwidthDownload
            self.bandwidthUpload = bandwidthUpload
            self.jitterIdle = jitterIdle
            self.jitterLoaded = jitterLoaded
            self.latencyIdle = latencyIdle
            self.latencyLoaded = latencyLoaded
            self.packetLoss = packetLoss
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}
