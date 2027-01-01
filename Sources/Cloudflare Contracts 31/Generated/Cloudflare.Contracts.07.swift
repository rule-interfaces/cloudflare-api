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

extension CloudflareContracts31.Radar.As112.Top.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edns: Edns.Interface, Sendable {
        public protocol Interface {
            func get(edns: String, _ query: CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Edns: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Top.Locations.Edns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/top/locations/edns"
        \.edns
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Edns {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request {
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
        public var format: CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                ipVersion: String,
                _ query: CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.IpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/top/locations/ip_version"
        \.ipVersion
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.IpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request {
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
        public var format: CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var dnssec: CloudflareContracts31.Radar.As112.Top.Locations.Dnssec { get }
            var edns: CloudflareContracts31.Radar.As112.Top.Locations.Edns { get }
            var ipVersion: CloudflareContracts31.Radar.As112.Top.Locations.IpVersion { get }
            func get(_ query: CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Top.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/top/locations"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Request {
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
        public var format: CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var locations: CloudflareContracts31.Radar.As112.Top.Locations { get }
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top: HTTP.Interface {}

extension CloudflareContracts31.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct As112: As112.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts31.Radar.As112.Summary { get }
            var timeseries: CloudflareContracts31.Radar.As112.Timeseries { get }
            var timeseriesGroups: CloudflareContracts31.Radar.As112.TimeseriesGroups { get }
            var top: CloudflareContracts31.Radar.As112.Top { get }
        }
    }
}

extension CloudflareContracts31.Radar.As112: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bitrate: Bitrate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/bitrate"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("OVER_100_GBPS")
        public var over100Gbps: String
        @Named("UNDER_500_MBPS")
        public var under500Mbps: String
        @Named("_10_GBPS_TO_100_GBPS")
        public var _10GbpsTo100Gbps: String
        @Named("_1_GBPS_TO_10_GBPS")
        public var _1GbpsTo10Gbps: String
        @Named("_500_MBPS_TO_1_GBPS")
        public var _500MbpsTo1Gbps: String

        public init(over100Gbps: String, under500Mbps: String, _10GbpsTo100Gbps: String, _1GbpsTo10Gbps: String, _500MbpsTo1Gbps: String) {
            self.over100Gbps = over100Gbps
            self.under500Mbps = under500Mbps
            self._10GbpsTo100Gbps = _10GbpsTo100Gbps
            self._1GbpsTo10Gbps = _1GbpsTo10Gbps
            self._500MbpsTo1Gbps = _500MbpsTo1Gbps
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Duration: Duration.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/duration"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("OVER_3_HOURS")
        public var over3Hours: String
        @Named("UNDER_10_MINS")
        public var under10Mins: String
        @Named("_10_MINS_TO_20_MINS")
        public var _10MinsTo20Mins: String
        @Named("_1_HOUR_TO_3_HOURS")
        public var _1HourTo3Hours: String
        @Named("_20_MINS_TO_40_MINS")
        public var _20MinsTo40Mins: String
        @Named("_40_MINS_TO_1_HOUR")
        public var _40MinsTo1Hour: String

        public init(over3Hours: String, under10Mins: String, _10MinsTo20Mins: String, _1HourTo3Hours: String, _20MinsTo40Mins: String, _40MinsTo1Hour: String) {
            self.over3Hours = over3Hours
            self.under10Mins = under10Mins
            self._10MinsTo20Mins = _10MinsTo20Mins
            self._1HourTo3Hours = _1HourTo3Hours
            self._20MinsTo40Mins = _20MinsTo40Mins
            self._40MinsTo1Hour = _40MinsTo1Hour
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Industry: Industry.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/industry"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.direction = direction
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/ip_version"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.`protocol` = `protocol`
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
