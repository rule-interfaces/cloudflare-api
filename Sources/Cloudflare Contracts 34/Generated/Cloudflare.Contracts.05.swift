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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrowserFamily: BrowserFamily.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/browser_family"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.AggInterval?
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
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.TlsVersion]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.TlsVersion]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Format? = nil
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
            self.os = os
            self.tlsVersion = tlsVersion
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeviceType: DeviceType.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/device_type"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.AggInterval?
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
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BotClass]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BotClass]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Format? = nil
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
            self.httpProtocol = httpProtocol
            self.httpVersion = httpVersion
            self.ipVersion = ipVersion
            self.os = os
            self.tlsVersion = tlsVersion
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var desktop: [String]
        public var mobile: [String]
        public var other: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(desktop: [String], mobile: [String], other: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.desktop = desktop
            self.mobile = mobile
            self.other = other
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HttpProtocol: HttpProtocol.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/http_protocol"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.AggInterval?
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
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.DeviceType]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.DeviceType]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Format? = nil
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
            self.httpVersion = httpVersion
            self.ipVersion = ipVersion
            self.os = os
            self.tlsVersion = tlsVersion
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var http: [String]
        public var https: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(http: [String], https: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.http = http
            self.https = https
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
