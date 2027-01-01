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

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dmarc: Dmarc.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/timeseries_groups/dmarc"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Dkim]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.IpVersion]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Dkim]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.IpVersion]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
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

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Encrypted: Encrypted.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/timeseries_groups/encrypted"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Spf]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.IpVersion]?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Spf]? = nil,
            ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.IpVersion]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Format? = nil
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
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("ENCRYPTED")
        public var encrypted: [String]
        @Named("NOT_ENCRYPTED")
        public var notEncrypted: [String]

        public init(encrypted: [String], notEncrypted: [String]) {
            self.encrypted = encrypted
            self.notEncrypted = notEncrypted
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/routing/timeseries_groups/ip_version"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Spf]?
        public var encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Encrypted]?
        public var format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Spf]? = nil,
            encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Encrypted]? = nil,
            format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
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
            self.encrypted = encrypted
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Encrypted {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Encrypted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case encrypted = "ENCRYPTED"
        case notEncrypted = "NOT_ENCRYPTED"
    }
}

extension CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
