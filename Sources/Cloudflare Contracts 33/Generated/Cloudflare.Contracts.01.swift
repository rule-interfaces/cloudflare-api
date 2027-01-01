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

extension CloudflareContracts33.Radar.Email.Routing.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Arc: Arc.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/summary/arc"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingSummaryByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.ipVersion = ipVersion
            self.encrypted = encrypted
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dkim: Dkim.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/summary/dkim"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingSummaryByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Arc]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Arc]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dmarc = dmarc
            self.spf = spf
            self.ipVersion = ipVersion
            self.encrypted = encrypted
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dmarc: Dmarc.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/summary/dmarc"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingSummaryByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Dkim]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Dkim]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.spf = spf
            self.ipVersion = ipVersion
            self.encrypted = encrypted
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
