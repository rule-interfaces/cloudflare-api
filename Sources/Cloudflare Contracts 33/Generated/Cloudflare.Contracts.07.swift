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

extension CloudflareContracts33.Radar.Email.Security.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spam: Spam.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/summary/spam"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SPAM")
        public var notSpam: String
        @Named("SPAM")
        public var spam: String

        public init(notSpam: String, spam: String) {
            self.notSpam = notSpam
            self.spam = spam
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spf: Spf.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/summary/spf"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingSummaryByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dmarc]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dmarc]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spoof: Spoof.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/summary/spoof"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SPOOF")
        public var notSpoof: String
        @Named("SPOOF")
        public var spoof: String

        public init(notSpoof: String, spoof: String) {
            self.notSpoof = notSpoof
            self.spoof = spoof
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}
