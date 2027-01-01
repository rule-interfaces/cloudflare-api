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

extension CloudflareContracts34.Radar.Http {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AggInterval?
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
        public var normalization: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Normalization?
        @Named("apiTraffic")
        public var apiTraffic: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ApiTraffic]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AsCategory]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BotClass]?
        @Named("contentType")
        public var contentType: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ContentType]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            normalization: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Normalization? = nil,
            apiTraffic: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ApiTraffic]? = nil,
            asCategory: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AsCategory]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BotClass]? = nil,
            contentType: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ContentType]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Format? = nil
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
            self.normalization = normalization
            self.apiTraffic = apiTraffic
            self.asCategory = asCategory
            self.botClass = botClass
            self.contentType = contentType
            self.deviceType = deviceType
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

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ApiTraffic {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ContentType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentageChange = "PERCENTAGE_CHANGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum ApiTraffic: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api = "API"
        case nonApi = "NON_API"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum ContentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case html = "HTML"
        case images = "IMAGES"
        case json = "JSON"
        case javascript = "JAVASCRIPT"
        case css = "CSS"
        case plainText = "PLAIN_TEXT"
        case fonts = "FONTS"
        case xml = "XML"
        case yaml = "YAML"
        case video = "VIDEO"
        case audio = "AUDIO"
        case markdown = "MARKDOWN"
        case documents = "DOCUMENTS"
        case binary = "BINARY"
        case serialization = "SERIALIZATION"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotClass: BotClass.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/bot_class"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval?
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
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Format? = nil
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
            self.deviceType = deviceType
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/browser"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.AggInterval?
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
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BrowserFamily]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BrowserFamily]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Format? = nil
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
            self.browserFamily = browserFamily
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
