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

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TlsVersion: TlsVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/timeseries_groups/tls_version"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Spf]?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Spf]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.Result {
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

        public init(tls10: [String], tls11: [String], tls12: [String], tls13: [String]) {
            self.tls10 = tls10
            self.tls11 = tls11
            self.tls12 = tls12
            self.tls13 = tls13
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var arc: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc { get }
            var dkim: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim { get }
            var dmarc: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc { get }
            var malicious: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious { get }
            var spam: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam { get }
            var spf: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf { get }
            var spoof: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof { get }
            var threatCategory: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory { get }
            var tlsVersion: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/email/security/timeseries_groups/arc",
            "client/v4/radar/email/security/timeseries_groups/dkim",
            "client/v4/radar/email/security/timeseries_groups/dmarc",
            "client/v4/radar/email/security/timeseries_groups/malicious",
            "client/v4/radar/email/security/timeseries_groups/spam",
            "client/v4/radar/email/security/timeseries_groups/spf",
            "client/v4/radar/email/security/timeseries_groups/spoof",
            "client/v4/radar/email/security/timeseries_groups/threat_category",
            "client/v4/radar/email/security/timeseries_groups/tls_version"
        )
        "client/v4/radar/email/security/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.TlsVersion]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.TlsVersion]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.tlsVersion = tlsVersion
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
