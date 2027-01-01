public import Cloudflare_Namespace
public import Cloudflare_Types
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spf: Spf.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/timeseries_groups/spf"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dmarc]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dmarc]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.ipVersion = ipVersion
            self.encrypted = encrypted
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var arc: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc { get }
            var dkim: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim { get }
            var dmarc: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc { get }
            var encrypted: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted { get }
            var ipVersion: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion { get }
            var spf: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/email/routing/timeseries_groups/arc",
            "client/v4/radar/email/routing/timeseries_groups/dkim",
            "client/v4/radar/email/routing/timeseries_groups/dmarc",
            "client/v4/radar/email/routing/timeseries_groups/encrypted",
            "client/v4/radar/email/routing/timeseries_groups/ip_version",
            "client/v4/radar/email/routing/timeseries_groups/spf"
        )
        "client/v4/radar/email/routing/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Encrypted]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Encrypted]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Format? = nil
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
            self.ipVersion = ipVersion
            self.encrypted = encrypted
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routing: Routing.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts33.Radar.Email.Routing.Summary { get }
            var timeseriesGroups: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Arc: Arc.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/summary/arc"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingSummaryByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.TlsVersion]?
        public var format: CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.TlsVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.tlsVersion = tlsVersion
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
