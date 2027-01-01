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

extension CloudflareContracts34.Radar.Http.Top.Ases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Os: Os.Interface, Sendable {
        public protocol Interface {
            func get(os: String, _ query: CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/top/ases/os"
        \.os
        HTTP.Query.form(CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsTopAsesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsTopAsesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request {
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
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.AsCategory]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.IpVersion]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.AsCategory]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.IpVersion]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.asCategory = asCategory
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

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TlsVersion: TlsVersion.Interface, Sendable {
        public protocol Interface {
            func get(tlsVersion: String, _ query: CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/top/ases/tls_version"
        \.tlsVersion
        HTTP.Query.form(CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsTopAsesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsTopAsesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request {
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
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.AsCategory]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Os]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.AsCategory]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Os]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.asCategory = asCategory
            self.botClass = botClass
            self.deviceType = deviceType
            self.httpProtocol = httpProtocol
            self.httpVersion = httpVersion
            self.ipVersion = ipVersion
            self.os = os
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            var botClass: CloudflareContracts34.Radar.Http.Top.Ases.BotClass { get }
            var browserFamily: CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily { get }
            var deviceType: CloudflareContracts34.Radar.Http.Top.Ases.DeviceType { get }
            var httpProtocol: CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol { get }
            var httpVersion: CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion { get }
            var ipVersion: CloudflareContracts34.Radar.Http.Top.Ases.IpVersion { get }
            var os: CloudflareContracts34.Radar.Http.Top.Ases.Os { get }
            var tlsVersion: CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion { get }
            func get(_ query: CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.Top.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/top/ases"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsTopAsesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsTopAsesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request {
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
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.AsCategory]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.AsCategory]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.asCategory = asCategory
            self.botClass = botClass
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

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
