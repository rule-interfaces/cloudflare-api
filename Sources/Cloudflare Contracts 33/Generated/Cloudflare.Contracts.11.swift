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

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spf: Spf.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/timeseries_groups/spf"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dmarc]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dmarc]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.tlsVersion = tlsVersion
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spoof: Spoof.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/timeseries_groups/spoof"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Format? = nil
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
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SPOOF")
        public var notSpoof: [String]
        @Named("SPOOF")
        public var spoof: [String]

        public init(notSpoof: [String], spoof: [String]) {
            self.notSpoof = notSpoof
            self.spoof = spoof
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThreatCategory: ThreatCategory.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/timeseries_groups/threat_category"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Format? = nil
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
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("BrandImpersonation")
        public var brandImpersonation: [String]
        @Named("CredentialHarvester")
        public var credentialHarvester: [String]
        @Named("IdentityDeception")
        public var identityDeception: [String]
        @Named("Link")
        public var link: [String]

        public init(brandImpersonation: [String], credentialHarvester: [String], identityDeception: [String], link: [String]) {
            self.brandImpersonation = brandImpersonation
            self.credentialHarvester = credentialHarvester
            self.identityDeception = identityDeception
            self.link = link
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
