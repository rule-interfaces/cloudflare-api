public import Cloudflare_Namespace
public import Cloudflare_Types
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HttpVersion: HttpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/http_version"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval?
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
        @Named("geoId")
        public var geoId: [String]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpProtocol]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpProtocol]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.botClass = botClass
            self.deviceType = deviceType
            self.httpProtocol = httpProtocol
            self.ipVersion = ipVersion
            self.os = os
            self.tlsVersion = tlsVersion
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum Os: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case windows = "WINDOWS"
        case macosx = "MACOSX"
        case ios = "IOS"
        case android = "ANDROID"
        case chromeos = "CHROMEOS"
        case linux = "LINUX"
        case smartTv = "SMART_TV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/ip_version"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval?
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
        @Named("geoId")
        public var geoId: [String]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.botClass = botClass
            self.deviceType = deviceType
            self.httpProtocol = httpProtocol
            self.httpVersion = httpVersion
            self.os = os
            self.tlsVersion = tlsVersion
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Os: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case windows = "WINDOWS"
        case macosx = "MACOSX"
        case ios = "IOS"
        case android = "ANDROID"
        case chromeos = "CHROMEOS"
        case linux = "LINUX"
        case smartTv = "SMART_TV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Os: Os.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/os"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.AggInterval?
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
        @Named("geoId")
        public var geoId: [String]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.IpVersion]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.IpVersion]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.botClass = botClass
            self.deviceType = deviceType
            self.httpProtocol = httpProtocol
            self.httpVersion = httpVersion
            self.ipVersion = ipVersion
            self.tlsVersion = tlsVersion
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
