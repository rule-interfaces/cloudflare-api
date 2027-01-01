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

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/protocol"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.IpVersion]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.IpVersion]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("GRE")
        public var gre: String
        @Named("ICMP")
        public var icmp: String
        @Named("TCP")
        public var tcp: String
        @Named("UDP")
        public var udp: String

        public init(gre: String, icmp: String, tcp: String, udp: String) {
            self.gre = gre
            self.icmp = icmp
            self.tcp = tcp
            self.udp = udp
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vector: Vector.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/vector"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vertical: Vertical.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/summary/vertical"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var bitrate: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate { get }
            var duration: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration { get }
            var industry: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry { get }
            var ipVersion: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion { get }
            var protocolValue: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue { get }
            var vector: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector { get }
            var vertical: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical { get }
            func get(dimension: String, _ query: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/attacks/layer3/summary/bitrate",
            "client/v4/radar/attacks/layer3/summary/duration",
            "client/v4/radar/attacks/layer3/summary/industry",
            "client/v4/radar/attacks/layer3/summary/ip_version",
            "client/v4/radar/attacks/layer3/summary/protocol",
            "client/v4/radar/attacks/layer3/summary/vector",
            "client/v4/radar/attacks/layer3/summary/vertical"
        )
        "client/v4/radar/attacks/layer3/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112SummaryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112SummaryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request {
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.ProtocolValue]?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Direction?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.ProtocolValue]? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Direction? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.AggInterval?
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Normalization?
        public var metric: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Metric?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Normalization? = nil,
            metric: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Metric? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.`protocol` = `protocol`
            self.normalization = normalization
            self.metric = metric
            self.direction = direction
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentageChange = "PERCENTAGE_CHANGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bytes = "BYTES"
        case bytesOld = "BYTES_OLD"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bitrate: Bitrate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer3/timeseries_groups/bitrate"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.IpVersion]?
        public var `protocol`: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.ProtocolValue]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Normalization?
        public var direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Direction?
        public var format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.IpVersion]? = nil,
            protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.ProtocolValue]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Normalization? = nil,
            direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Direction? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case icmp = "ICMP"
        case gre = "GRE"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("OVER_100_GBPS")
        public var over100Gbps: [String]
        @Named("UNDER_500_MBPS")
        public var under500Mbps: [String]
        @Named("_10_GBPS_TO_100_GBPS")
        public var _10GbpsTo100Gbps: [String]
        @Named("_1_GBPS_TO_10_GBPS")
        public var _1GbpsTo10Gbps: [String]
        @Named("_500_MBPS_TO_1_GBPS")
        public var _500MbpsTo1Gbps: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(
            over100Gbps: [String],
            under500Mbps: [String],
            _10GbpsTo100Gbps: [String],
            _1GbpsTo10Gbps: [String],
            _500MbpsTo1Gbps: [String],
            timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        ) {
            self.over100Gbps = over100Gbps
            self.under500Mbps = under500Mbps
            self._10GbpsTo100Gbps = _10GbpsTo100Gbps
            self._1GbpsTo10Gbps = _1GbpsTo10Gbps
            self._500MbpsTo1Gbps = _500MbpsTo1Gbps
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
