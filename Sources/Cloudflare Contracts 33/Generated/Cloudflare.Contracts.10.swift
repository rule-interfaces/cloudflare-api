public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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
    public struct Malicious: Malicious.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/timeseries_groups/malicious"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Format? = nil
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

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("MALICIOUS")
        public var malicious: [String]
        @Named("NOT_MALICIOUS")
        public var notMalicious: [String]

        public init(malicious: [String], notMalicious: [String]) {
            self.malicious = malicious
            self.notMalicious = notMalicious
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spam: Spam.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/timeseries_groups/spam"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Format? = nil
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

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SPAM")
        public var notSpam: [String]
        @Named("SPAM")
        public var spam: [String]

        public init(notSpam: [String], spam: [String]) {
            self.notSpam = notSpam
            self.spam = spam
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
