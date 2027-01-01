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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/timeseries_groups/protocol"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var tld: [String]?
        @Named("queryType")
        public var queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode]?
        public var nodata: [Bool]?
        public var format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
            nodata: [Bool]? = nil,
            format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.tld = tld
            self.queryType = queryType
            self.responseCode = responseCode
            self.nodata = nodata
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QueryType: QueryType.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/timeseries_groups/query_type"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var tld: [String]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode]?
        public var nodata: [Bool]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode]? = nil,
            nodata: [Bool]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.tld = tld
            self.`protocol` = `protocol`
            self.responseCode = responseCode
            self.nodata = nodata
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResponseCode: ResponseCode.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/timeseries_groups/response_code"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var tld: [String]?
        @Named("queryType")
        public var queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.ProtocolValue]?
        public var nodata: [Bool]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.ProtocolValue]? = nil,
            nodata: [Bool]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.tld = tld
            self.queryType = queryType
            self.`protocol` = `protocol`
            self.nodata = nodata
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResponseTtl: ResponseTtl.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/timeseries_groups/response_ttl"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var tld: [String]?
        @Named("queryType")
        public var queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ResponseCode]?
        public var nodata: [Bool]?
        public var format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ResponseCode]? = nil,
            nodata: [Bool]? = nil,
            format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.tld = tld
            self.queryType = queryType
            self.`protocol` = `protocol`
            self.responseCode = responseCode
            self.nodata = nodata
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("gt_15m_lte_1h")
        public var gt15MLte1H: [String]
        @Named("gt_1d_lte_1w")
        public var gt1DLte1W: [String]
        @Named("gt_1h_lte_1d")
        public var gt1HLte1D: [String]
        @Named("gt_1m_lte_5m")
        public var gt1MLte5M: [String]
        @Named("gt_1w")
        public var gt1W: [String]
        @Named("gt_5m_lte_15m")
        public var gt5MLte15M: [String]
        @Named("lte_1m")
        public var lte1M: [String]

        public init(gt15MLte1H: [String], gt1DLte1W: [String], gt1HLte1D: [String], gt1MLte5M: [String], gt1W: [String], gt5MLte15M: [String], lte1M: [String]) {
            self.gt15MLte1H = gt15MLte1H
            self.gt1DLte1W = gt1DLte1W
            self.gt1HLte1D = gt1HLte1D
            self.gt1MLte5M = gt1MLte5M
            self.gt1W = gt1W
            self.gt5MLte15M = gt5MLte15M
            self.lte1M = lte1M
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
