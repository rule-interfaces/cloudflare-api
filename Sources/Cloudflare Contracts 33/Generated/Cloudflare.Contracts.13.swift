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

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Malicious: Malicious.Interface, Sendable {
        public protocol Interface {
            func get(
                malicious: String,
                _ query: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/top/tlds/malicious"
        \.malicious
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request {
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
        public var arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TlsVersion]?
        @Named("tldCategory")
        public var tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TldCategory?
        public var format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TlsVersion]? = nil,
            tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TldCategory? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.tlsVersion = tlsVersion
            self.tldCategory = tldCategory
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TldCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum TldCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic = "CLASSIC"
        case country = "COUNTRY"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spam: Spam.Interface, Sendable {
        public protocol Interface {
            func get(
                spam: String,
                _ query: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/top/tlds/spam"
        \.spam
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request {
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
        public var arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TlsVersion]?
        @Named("tldCategory")
        public var tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TldCategory?
        public var format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TlsVersion]? = nil,
            tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TldCategory? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.tlsVersion = tlsVersion
            self.tldCategory = tldCategory
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TldCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum TldCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic = "CLASSIC"
        case country = "COUNTRY"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spoof: Spoof.Interface, Sendable {
        public protocol Interface {
            func get(
                spoof: String,
                _ query: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/top/tlds/spoof"
        \.spoof
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request {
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
        public var arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TlsVersion]?
        @Named("tldCategory")
        public var tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TldCategory?
        public var format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TlsVersion]? = nil,
            tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TldCategory? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.tlsVersion = tlsVersion
            self.tldCategory = tldCategory
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TldCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum TldCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic = "CLASSIC"
        case country = "COUNTRY"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
