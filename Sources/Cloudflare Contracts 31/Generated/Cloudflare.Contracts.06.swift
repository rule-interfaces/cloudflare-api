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

extension CloudflareContracts31.Radar.As112.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/timeseries_groups/protocol"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("queryType")
        public var queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode]?
        public var format: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
            format: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.queryType = queryType
            self.responseCode = responseCode
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum QueryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case aaaa = "AAAA"
        case a6 = "A6"
        case afsdb = "AFSDB"
        case any = "ANY"
        case apl = "APL"
        case atma = "ATMA"
        case axfr = "AXFR"
        case caa = "CAA"
        case cdnskey = "CDNSKEY"
        case cds = "CDS"
        case cert = "CERT"
        case cname = "CNAME"
        case csync = "CSYNC"
        case dhcid = "DHCID"
        case dlv = "DLV"
        case dname = "DNAME"
        case dnskey = "DNSKEY"
        case doa = "DOA"
        case ds = "DS"
        case eid = "EID"
        case eui48 = "EUI48"
        case eui64 = "EUI64"
        case gpos = "GPOS"
        case gid = "GID"
        case hinfo = "HINFO"
        case hip = "HIP"
        case https = "HTTPS"
        case ipseckey = "IPSECKEY"
        case isdn = "ISDN"
        case ixfr = "IXFR"
        case key = "KEY"
        case kx = "KX"
        case l32 = "L32"
        case l64 = "L64"
        case loc = "LOC"
        case lp = "LP"
        case maila = "MAILA"
        case mailb = "MAILB"
        case mb = "MB"
        case md = "MD"
        case mf = "MF"
        case mg = "MG"
        case minfo = "MINFO"
        case mr = "MR"
        case mx = "MX"
        case naptr = "NAPTR"
        case nb = "NB"
        case nbstat = "NBSTAT"
        case nid = "NID"
        case nimloc = "NIMLOC"
        case ninfo = "NINFO"
        case ns = "NS"
        case nsap = "NSAP"
        case nsec = "NSEC"
        case nsec3 = "NSEC3"
        case nsec3param = "NSEC3PARAM"
        case null = "NULL"
        case nxt = "NXT"
        case openpgpkey = "OPENPGPKEY"
        case opt = "OPT"
        case ptr = "PTR"
        case px = "PX"
        case rkey = "RKEY"
        case rp = "RP"
        case rrsig = "RRSIG"
        case rt = "RT"
        case sig = "SIG"
        case sink = "SINK"
        case smimea = "SMIMEA"
        case soa = "SOA"
        case spf = "SPF"
        case srv = "SRV"
        case sshfp = "SSHFP"
        case svcb = "SVCB"
        case ta = "TA"
        case talink = "TALINK"
        case tkey = "TKEY"
        case tlsa = "TLSA"
        case tsig = "TSIG"
        case txt = "TXT"
        case uinfo = "UINFO"
        case uid = "UID"
        case unspec = "UNSPEC"
        case uri = "URI"
        case wks = "WKS"
        case x25 = "X25"
        case zonemd = "ZONEMD"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum ResponseCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noerror = "NOERROR"
        case formerr = "FORMERR"
        case servfail = "SERVFAIL"
        case nxdomain = "NXDOMAIN"
        case notimp = "NOTIMP"
        case refused = "REFUSED"
        case yxdomain = "YXDOMAIN"
        case yxrrset = "YXRRSET"
        case nxrrset = "NXRRSET"
        case notauth = "NOTAUTH"
        case notzone = "NOTZONE"
        case badsig = "BADSIG"
        case badkey = "BADKEY"
        case badtime = "BADTIME"
        case badmode = "BADMODE"
        case badname = "BADNAME"
        case badalg = "BADALG"
        case badtrunc = "BADTRUNC"
        case badcookie = "BADCOOKIE"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QueryType: QueryType.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/timeseries_groups/query_type"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.`protocol` = `protocol`
            self.responseCode = responseCode
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum ResponseCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noerror = "NOERROR"
        case formerr = "FORMERR"
        case servfail = "SERVFAIL"
        case nxdomain = "NXDOMAIN"
        case notimp = "NOTIMP"
        case refused = "REFUSED"
        case yxdomain = "YXDOMAIN"
        case yxrrset = "YXRRSET"
        case nxrrset = "NXRRSET"
        case notauth = "NOTAUTH"
        case notzone = "NOTZONE"
        case badsig = "BADSIG"
        case badkey = "BADKEY"
        case badtime = "BADTIME"
        case badmode = "BADMODE"
        case badname = "BADNAME"
        case badalg = "BADALG"
        case badtrunc = "BADTRUNC"
        case badcookie = "BADCOOKIE"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResponseCodes: ResponseCodes.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/timeseries_groups/response_codes"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("queryType")
        public var queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.ProtocolValue]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.ProtocolValue]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.queryType = queryType
            self.`protocol` = `protocol`
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery {
    public enum QueryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case aaaa = "AAAA"
        case a6 = "A6"
        case afsdb = "AFSDB"
        case any = "ANY"
        case apl = "APL"
        case atma = "ATMA"
        case axfr = "AXFR"
        case caa = "CAA"
        case cdnskey = "CDNSKEY"
        case cds = "CDS"
        case cert = "CERT"
        case cname = "CNAME"
        case csync = "CSYNC"
        case dhcid = "DHCID"
        case dlv = "DLV"
        case dname = "DNAME"
        case dnskey = "DNSKEY"
        case doa = "DOA"
        case ds = "DS"
        case eid = "EID"
        case eui48 = "EUI48"
        case eui64 = "EUI64"
        case gpos = "GPOS"
        case gid = "GID"
        case hinfo = "HINFO"
        case hip = "HIP"
        case https = "HTTPS"
        case ipseckey = "IPSECKEY"
        case isdn = "ISDN"
        case ixfr = "IXFR"
        case key = "KEY"
        case kx = "KX"
        case l32 = "L32"
        case l64 = "L64"
        case loc = "LOC"
        case lp = "LP"
        case maila = "MAILA"
        case mailb = "MAILB"
        case mb = "MB"
        case md = "MD"
        case mf = "MF"
        case mg = "MG"
        case minfo = "MINFO"
        case mr = "MR"
        case mx = "MX"
        case naptr = "NAPTR"
        case nb = "NB"
        case nbstat = "NBSTAT"
        case nid = "NID"
        case nimloc = "NIMLOC"
        case ninfo = "NINFO"
        case ns = "NS"
        case nsap = "NSAP"
        case nsec = "NSEC"
        case nsec3 = "NSEC3"
        case nsec3param = "NSEC3PARAM"
        case null = "NULL"
        case nxt = "NXT"
        case openpgpkey = "OPENPGPKEY"
        case opt = "OPT"
        case ptr = "PTR"
        case px = "PX"
        case rkey = "RKEY"
        case rp = "RP"
        case rrsig = "RRSIG"
        case rt = "RT"
        case sig = "SIG"
        case sink = "SINK"
        case smimea = "SMIMEA"
        case soa = "SOA"
        case spf = "SPF"
        case srv = "SRV"
        case sshfp = "SSHFP"
        case svcb = "SVCB"
        case ta = "TA"
        case talink = "TALINK"
        case tkey = "TKEY"
        case tlsa = "TLSA"
        case tsig = "TSIG"
        case txt = "TXT"
        case uinfo = "UINFO"
        case uid = "UID"
        case unspec = "UNSPEC"
        case uri = "URI"
        case wks = "WKS"
        case x25 = "X25"
        case zonemd = "ZONEMD"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var dnssec: CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec { get }
            var edns: CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns { get }
            var ipVersion: CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion { get }
            var protocolValue: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue { get }
            var queryType: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType { get }
            var responseCodes: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/as112/timeseries_groups/dnssec",
            "client/v4/radar/as112/timeseries_groups/edns",
            "client/v4/radar/as112/timeseries_groups/ip_version",
            "client/v4/radar/as112/timeseries_groups/protocol",
            "client/v4/radar/as112/timeseries_groups/query_type",
            "client/v4/radar/as112/timeseries_groups/response_codes"
        )
        "client/v4/radar/as112/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        @Named("queryType")
        public var queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ResponseCode]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ResponseCode]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.queryType = queryType
            self.`protocol` = `protocol`
            self.responseCode = responseCode
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery {
    public enum QueryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case aaaa = "AAAA"
        case a6 = "A6"
        case afsdb = "AFSDB"
        case any = "ANY"
        case apl = "APL"
        case atma = "ATMA"
        case axfr = "AXFR"
        case caa = "CAA"
        case cdnskey = "CDNSKEY"
        case cds = "CDS"
        case cert = "CERT"
        case cname = "CNAME"
        case csync = "CSYNC"
        case dhcid = "DHCID"
        case dlv = "DLV"
        case dname = "DNAME"
        case dnskey = "DNSKEY"
        case doa = "DOA"
        case ds = "DS"
        case eid = "EID"
        case eui48 = "EUI48"
        case eui64 = "EUI64"
        case gpos = "GPOS"
        case gid = "GID"
        case hinfo = "HINFO"
        case hip = "HIP"
        case https = "HTTPS"
        case ipseckey = "IPSECKEY"
        case isdn = "ISDN"
        case ixfr = "IXFR"
        case key = "KEY"
        case kx = "KX"
        case l32 = "L32"
        case l64 = "L64"
        case loc = "LOC"
        case lp = "LP"
        case maila = "MAILA"
        case mailb = "MAILB"
        case mb = "MB"
        case md = "MD"
        case mf = "MF"
        case mg = "MG"
        case minfo = "MINFO"
        case mr = "MR"
        case mx = "MX"
        case naptr = "NAPTR"
        case nb = "NB"
        case nbstat = "NBSTAT"
        case nid = "NID"
        case nimloc = "NIMLOC"
        case ninfo = "NINFO"
        case ns = "NS"
        case nsap = "NSAP"
        case nsec = "NSEC"
        case nsec3 = "NSEC3"
        case nsec3param = "NSEC3PARAM"
        case null = "NULL"
        case nxt = "NXT"
        case openpgpkey = "OPENPGPKEY"
        case opt = "OPT"
        case ptr = "PTR"
        case px = "PX"
        case rkey = "RKEY"
        case rp = "RP"
        case rrsig = "RRSIG"
        case rt = "RT"
        case sig = "SIG"
        case sink = "SINK"
        case smimea = "SMIMEA"
        case soa = "SOA"
        case spf = "SPF"
        case srv = "SRV"
        case sshfp = "SSHFP"
        case svcb = "SVCB"
        case ta = "TA"
        case talink = "TALINK"
        case tkey = "TKEY"
        case tlsa = "TLSA"
        case tsig = "TSIG"
        case txt = "TXT"
        case uinfo = "UINFO"
        case uid = "UID"
        case unspec = "UNSPEC"
        case uri = "URI"
        case wks = "WKS"
        case x25 = "X25"
        case zonemd = "ZONEMD"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery {
    public enum ResponseCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noerror = "NOERROR"
        case formerr = "FORMERR"
        case servfail = "SERVFAIL"
        case nxdomain = "NXDOMAIN"
        case notimp = "NOTIMP"
        case refused = "REFUSED"
        case yxdomain = "YXDOMAIN"
        case yxrrset = "YXRRSET"
        case nxrrset = "NXRRSET"
        case notauth = "NOTAUTH"
        case notzone = "NOTZONE"
        case badsig = "BADSIG"
        case badkey = "BADKEY"
        case badtime = "BADTIME"
        case badmode = "BADMODE"
        case badname = "BADNAME"
        case badalg = "BADALG"
        case badtrunc = "BADTRUNC"
        case badcookie = "BADCOOKIE"
    }
}

extension CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dnssec: Dnssec.Interface, Sendable {
        public protocol Interface {
            func get(dnssec: String, _ query: CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Dnssec: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/top/locations/dnssec"
        \.dnssec
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Dnssec {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request {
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
        public var location: [String]?
        public var continent: [String]?
        public var format: CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
