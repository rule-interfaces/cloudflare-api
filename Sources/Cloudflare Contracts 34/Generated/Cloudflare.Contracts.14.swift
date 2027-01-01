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

extension CloudflareContracts34.Radar.Http.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var botClass: CloudflareContracts34.Radar.Http.Top.Locations.BotClass { get }
            var browserFamily: CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily { get }
            var deviceType: CloudflareContracts34.Radar.Http.Top.Locations.DeviceType { get }
            var httpProtocol: CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol { get }
            var httpVersion: CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion { get }
            var ipVersion: CloudflareContracts34.Radar.Http.Top.Locations.IpVersion { get }
            var os: CloudflareContracts34.Radar.Http.Top.Locations.Os { get }
            var tlsVersion: CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion { get }
            func get(_ query: CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations: HTTP.Interface {}

extension CloudflareContracts34.Radar.Http.Top.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/http/top/locations"
        HTTP.Query.form(CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request {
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
        public var asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.AsCategory]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BotClass]?
        @Named("deviceType")
        public var deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.DeviceType]?
        @Named("httpProtocol")
        public var httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpProtocol]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpVersion]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.IpVersion]?
        public var os: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Os]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.TlsVersion]?
        @Named("browserFamily")
        public var browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BrowserFamily]?
        public var format: CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Format?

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
            asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.AsCategory]? = nil,
            botClass: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BotClass]? = nil,
            deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.DeviceType]? = nil,
            httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpProtocol]? = nil,
            httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpVersion]? = nil,
            ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.IpVersion]? = nil,
            os: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Os]? = nil,
            tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.TlsVersion]? = nil,
            browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BrowserFamily]? = nil,
            format: CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Format? = nil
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

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpProtocol {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Os {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BrowserFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
        case other = "OTHER"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum HttpProtocol: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case https = "HTTPS"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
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

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
        case tlsvQuic = "TLSvQUIC"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum BrowserFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chrome = "CHROME"
        case edge = "EDGE"
        case firefox = "FIREFOX"
        case safari = "SAFARI"
    }
}

extension CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Http {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts34.Radar.Http.Top.Ases { get }
            var browser: CloudflareContracts34.Radar.Http.Top.Browser { get }
            var browserFamily: CloudflareContracts34.Radar.Http.Top.BrowserFamily { get }
            var locations: CloudflareContracts34.Radar.Http.Top.Locations { get }
        }
    }
}

extension CloudflareContracts34.Radar.Http.Top: HTTP.Interface {}

extension CloudflareContracts34.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Http: Http.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts34.Radar.Http.Summary { get }
            var timeseries: CloudflareContracts34.Radar.Http.Timeseries { get }
            var timeseriesGroups: CloudflareContracts34.Radar.Http.TimeseriesGroups { get }
            var top: CloudflareContracts34.Radar.Http.Top { get }
        }
    }
}

extension CloudflareContracts34.Radar.Http: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotClass: BotClass.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpSummaryByBotClassReply
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/leaked_credential_checks/summary/bot_class"
        HTTP.Query.form(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetHttpSummaryByBotClassReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetHttpSummaryByBotClassReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass {
    public enum Request {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Compromised]?
        public var format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Compromised]? = nil,
            format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.compromised = compromised
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Compromised {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery {
    public enum Compromised: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clean = "CLEAN"
        case compromised = "COMPROMISED"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compromised: Compromised.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/leaked_credential_checks/summary/compromised"
        HTTP.Query.form(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised {
    public enum Request {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.BotClass]?
        public var format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.BotClass]? = nil,
            format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.botClass = botClass
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("CLEAN")
        public var clean: String
        @Named("COMPROMISED")
        public var compromised: String

        public init(clean: String, compromised: String) {
            self.clean = clean
            self.compromised = compromised
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var botClass: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass { get }
            var compromised: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/leaked_credential_checks/summary/bot_class", "client/v4/radar/leaked_credential_checks/summary/compromised")
        "client/v4/radar/leaked_credential_checks/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary {
    public enum Request {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.BotClass]?
        public var compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Compromised]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.BotClass]? = nil,
            compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Compromised]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.botClass = botClass
            self.compromised = compromised
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Compromised {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery {
    public enum Compromised: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clean = "CLEAN"
        case compromised = "COMPROMISED"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotClass: BotClass.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/leaked_credential_checks/timeseries_groups/bot_class"
        HTTP.Query.form(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass {
    public enum Request {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Compromised]?
        public var format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Compromised]? = nil,
            format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.compromised = compromised
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Compromised {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum Compromised: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clean = "CLEAN"
        case compromised = "COMPROMISED"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
