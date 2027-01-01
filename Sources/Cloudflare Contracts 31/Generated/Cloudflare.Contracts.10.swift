public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vertical: Vertical.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/vertical"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.normalization = normalization
            self.direction = direction
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var bitrate: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate { get }
            var duration: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration { get }
            var industry: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry { get }
            var ipVersion: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion { get }
            var protocolValue: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue { get }
            var vector: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector { get }
            var vertical: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/attacks/layer3/timeseries_groups/bitrate",
            "client/v4/radar/attacks/layer3/timeseries_groups/duration",
            "client/v4/radar/attacks/layer3/timeseries_groups/industry",
            "client/v4/radar/attacks/layer3/timeseries_groups/ip_version",
            "client/v4/radar/attacks/layer3/timeseries_groups/protocol",
            "client/v4/radar/attacks/layer3/timeseries_groups/vector",
            "client/v4/radar/attacks/layer3/timeseries_groups/vertical"
        )
        "client/v4/radar/attacks/layer3/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.normalization = normalization
            self.direction = direction
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attacks: Attacks.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/top/attacks"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.ProtocolValue]?
        @Named("limitDirection")
        public var limitDirection: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.LimitDirection?
        @Named("limitPerLocation")
        public var limitPerLocation: Int64?
        public var magnitude: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Magnitude?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Normalization?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.ProtocolValue]? = nil,
            limitDirection: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.LimitDirection? = nil,
            limitPerLocation: Int64? = nil,
            magnitude: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Magnitude? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.limitDirection = limitDirection
            self.limitPerLocation = limitPerLocation
            self.magnitude = magnitude
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.LimitDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Magnitude {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery {
    public enum LimitDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery {
    public enum Magnitude: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mitigatedBytes = "MITIGATED_BYTES"
        case mitigatedAttacks = "MITIGATED_ATTACKS"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case minMax = "MIN_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("originCountryAlpha2")
        public var originCountryAlpha2: String
        @Named("originCountryName")
        public var originCountryName: String
        public var value: String

        public init(originCountryAlpha2: String, originCountryName: String, value: String) {
            self.originCountryAlpha2 = originCountryAlpha2
            self.originCountryName = originCountryName
            self.value = value
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Industry: Industry.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/top/industry"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.ProtocolValue]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.ProtocolValue]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/top/locations/origin"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.ProtocolValue]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.ProtocolValue]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
