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
    public struct Duration: Duration.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/duration"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Format? = nil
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
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("OVER_3_HOURS")
        public var over3Hours: [String]
        @Named("UNDER_10_MINS")
        public var under10Mins: [String]
        @Named("_10_MINS_TO_20_MINS")
        public var _10MinsTo20Mins: [String]
        @Named("_1_HOUR_TO_3_HOURS")
        public var _1HourTo3Hours: [String]
        @Named("_20_MINS_TO_40_MINS")
        public var _20MinsTo40Mins: [String]
        @Named("_40_MINS_TO_1_HOUR")
        public var _40MinsTo1Hour: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(
            over3Hours: [String],
            under10Mins: [String],
            _10MinsTo20Mins: [String],
            _1HourTo3Hours: [String],
            _20MinsTo40Mins: [String],
            _40MinsTo1Hour: [String],
            timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        ) {
            self.over3Hours = over3Hours
            self.under10Mins = under10Mins
            self._10MinsTo20Mins = _10MinsTo20Mins
            self._1HourTo3Hours = _1HourTo3Hours
            self._20MinsTo40Mins = _20MinsTo40Mins
            self._40MinsTo1Hour = _40MinsTo1Hour
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Industry: Industry.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/industry"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/ip_version"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.`protocol` = `protocol`
            self.normalization = normalization
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/protocol"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.IpVersion]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.IpVersion]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.normalization = normalization
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("GRE")
        public var gre: [String]
        @Named("ICMP")
        public var icmp: [String]
        @Named("TCP")
        public var tcp: [String]
        @Named("UDP")
        public var udp: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(gre: [String], icmp: [String], tcp: [String], udp: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.gre = gre
            self.icmp = icmp
            self.tcp = tcp
            self.udp = udp
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vector: Vector.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/vector"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
