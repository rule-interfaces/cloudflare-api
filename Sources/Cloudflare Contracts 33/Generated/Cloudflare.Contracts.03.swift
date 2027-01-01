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

extension CloudflareContracts33.Radar.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var arc: CloudflareContracts33.Radar.Email.Routing.Summary.Arc { get }
            var dkim: CloudflareContracts33.Radar.Email.Routing.Summary.Dkim { get }
            var dmarc: CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc { get }
            var encrypted: CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted { get }
            var ipVersion: CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion { get }
            var spf: CloudflareContracts33.Radar.Email.Routing.Summary.Spf { get }
            func get(dimension: String, _ query: CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/email/routing/summary/arc",
            "client/v4/radar/email/routing/summary/dkim",
            "client/v4/radar/email/routing/summary/dmarc",
            "client/v4/radar/email/routing/summary/encrypted",
            "client/v4/radar/email/routing/summary/ip_version",
            "client/v4/radar/email/routing/summary/spf"
        )
        "client/v4/radar/email/routing/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112SummaryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112SummaryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Encrypted]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Encrypted]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Arc: Arc.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/timeseries_groups/arc"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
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

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dkim: Dkim.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/timeseries_groups/dkim"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Arc]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Arc]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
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

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
