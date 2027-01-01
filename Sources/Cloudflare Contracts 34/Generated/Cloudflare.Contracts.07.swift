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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PostQuantum: PostQuantum.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/post_quantum"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.AggInterval?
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
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Format? = nil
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
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SUPPORTED")
        public var notSupported: [String]
        @Named("SUPPORTED")
        public var supported: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(notSupported: [String], supported: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.notSupported = notSupported
            self.supported = supported
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TlsVersion: TlsVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/timeseries_groups/tls_version"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval?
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
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Os]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Os]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Format? = nil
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
            self.browserFamily = browserFamily
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("TLS 1.0")
        public var tls10: [String]
        @Named("TLS 1.1")
        public var tls11: [String]
        @Named("TLS 1.2")
        public var tls12: [String]
        @Named("TLS 1.3")
        public var tls13: [String]
        @Named("TLS QUIC")
        public var tlsQuic: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(tls10: [String], tls11: [String], tls12: [String], tls13: [String], tlsQuic: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.tls10 = tls10
            self.tls11 = tls11
            self.tls12 = tls12
            self.tls13 = tls13
            self.tlsQuic = tlsQuic
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts34.Radar.Http {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var botClass: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass { get }
            var browser: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser { get }
            var browserFamily: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily { get }
            var deviceType: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType { get }
            var httpProtocol: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol { get }
            var httpVersion: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion { get }
            var ipVersion: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion { get }
            var os: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os { get }
            var postQuantum: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum { get }
            var tlsVersion: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/http/timeseries_groups/bot_class",
            "client/v4/radar/http/timeseries_groups/browser",
            "client/v4/radar/http/timeseries_groups/browser_family",
            "client/v4/radar/http/timeseries_groups/device_type",
            "client/v4/radar/http/timeseries_groups/http_protocol",
            "client/v4/radar/http/timeseries_groups/http_version",
            "client/v4/radar/http/timeseries_groups/ip_version",
            "client/v4/radar/http/timeseries_groups/os",
            "client/v4/radar/http/timeseries_groups/post_quantum",
            "client/v4/radar/http/timeseries_groups/tls_version"
        )
        "client/v4/radar/http/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        @Named("apiTraffic")
        public var apiTraffic: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ApiTraffic]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AsCategory]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.BotClass]?
        @Named("contentType")
        public var contentType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ContentType]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpVersion]?
        public var normalization: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Normalization?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            apiTraffic: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ApiTraffic]? = nil,
            asCategory: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.BotClass]? = nil,
            contentType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ContentType]? = nil,
            limitPerGroup: Int64? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpVersion]? = nil,
            normalization: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Format? = nil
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
            self.apiTraffic = apiTraffic
            self.asCategory = asCategory
            self.botClass = botClass
            self.contentType = contentType
            self.limitPerGroup = limitPerGroup
            self.deviceType = deviceType
            self.httpProtocol = httpProtocol
            self.httpVersion = httpVersion
            self.normalization = normalization
            self.ipVersion = ipVersion
            self.os = os
            self.tlsVersion = tlsVersion
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ApiTraffic {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ContentType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum ApiTraffic: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api = "API"
        case nonApi = "NON_API"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
