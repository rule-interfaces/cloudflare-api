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

extension CloudflareContracts32.Radar.Dns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var cacheHit: CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit { get }
            var dnssec: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec { get }
            var dnssecAware: CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware { get }
            var dnssecE2e: CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e { get }
            var ipVersion: CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion { get }
            var matchingAnswer: CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer { get }
            var protocolValue: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue { get }
            var queryType: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType { get }
            var responseCode: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode { get }
            var responseTtl: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/dns/timeseries_groups/cache_hit",
            "client/v4/radar/dns/timeseries_groups/dnssec",
            "client/v4/radar/dns/timeseries_groups/dnssec_aware",
            "client/v4/radar/dns/timeseries_groups/dnssec_e2e",
            "client/v4/radar/dns/timeseries_groups/ip_version",
            "client/v4/radar/dns/timeseries_groups/matching_answer",
            "client/v4/radar/dns/timeseries_groups/protocol",
            "client/v4/radar/dns/timeseries_groups/query_type",
            "client/v4/radar/dns/timeseries_groups/response_code",
            "client/v4/radar/dns/timeseries_groups/response_ttl"
        )
        "client/v4/radar/dns/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        @Named("cacheHit")
        public var cacheHit: [Bool]?
        public var nodata: [Bool]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ProtocolValue]?
        @Named("queryType")
        public var queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.QueryType]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseCode]?
        @Named("responseTtl")
        public var responseTtl: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseTtl]?
        public var dnssec: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Dnssec]?
        @Named("dnssecAware")
        public var dnssecAware: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.DnssecAware]?
        @Named("dnssecE2e")
        public var dnssecE2e: [Bool]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AsCategory]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.IpVersion]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        @Named("matchingAnswer")
        public var matchingAnswer: [Bool]?
        public var tld: [String]?
        public var normalization: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Normalization?
        public var format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            cacheHit: [Bool]? = nil,
            nodata: [Bool]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ProtocolValue]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.QueryType]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseCode]? = nil,
            responseTtl: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseTtl]? = nil,
            dnssec: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Dnssec]? = nil,
            dnssecAware: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.DnssecAware]? = nil,
            dnssecE2e: [Bool]? = nil,
            asCategory: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
            ipVersion: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
            limitPerGroup: Int64? = nil,
            matchingAnswer: [Bool]? = nil,
            tld: [String]? = nil,
            normalization: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.cacheHit = cacheHit
            self.nodata = nodata
            self.`protocol` = `protocol`
            self.queryType = queryType
            self.responseCode = responseCode
            self.responseTtl = responseTtl
            self.dnssec = dnssec
            self.dnssecAware = dnssecAware
            self.dnssecE2e = dnssecE2e
            self.asCategory = asCategory
            self.ipVersion = ipVersion
            self.limitPerGroup = limitPerGroup
            self.matchingAnswer = matchingAnswer
            self.tld = tld
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseTtl {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Dnssec {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.DnssecAware {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum ResponseTtl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lte1M = "LTE_1M"
        case gt1MLte5M = "GT_1M_LTE_5M"
        case gt5MLte15M = "GT_5M_LTE_15M"
        case gt15MLte1H = "GT_15M_LTE_1H"
        case gt1HLte1D = "GT_1H_LTE_1D"
        case gt1DLte1W = "GT_1D_LTE_1W"
        case gt1W = "GT_1W"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum Dnssec: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invalid = "INVALID"
        case insecure = "INSECURE"
        case secure = "SECURE"
        case other = "OTHER"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum DnssecAware: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case supported = "SUPPORTED"
        case notSupported = "NOT_SUPPORTED"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
        case rank = "RANK"
    }
}

extension CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/top/ases"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsTopAsesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsTopAsesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request {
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
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var domain: [String]?
        @Named("cacheHit")
        public var cacheHit: [Bool]?
        public var nodata: [Bool]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ProtocolValue]?
        @Named("queryType")
        public var queryType: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.QueryType]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseCode]?
        @Named("responseTtl")
        public var responseTtl: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseTtl]?
        public var dnssec: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Dnssec]?
        @Named("dnssecAware")
        public var dnssecAware: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.DnssecAware]?
        @Named("dnssecE2e")
        public var dnssecE2e: [Bool]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.AsCategory]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.IpVersion]?
        @Named("matchingAnswer")
        public var matchingAnswer: [Bool]?
        public var format: CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            domain: [String]? = nil,
            cacheHit: [Bool]? = nil,
            nodata: [Bool]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ProtocolValue]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.QueryType]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseCode]? = nil,
            responseTtl: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseTtl]? = nil,
            dnssec: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Dnssec]? = nil,
            dnssecAware: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.DnssecAware]? = nil,
            dnssecE2e: [Bool]? = nil,
            asCategory: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.AsCategory]? = nil,
            ipVersion: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.IpVersion]? = nil,
            matchingAnswer: [Bool]? = nil,
            format: CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.domain = domain
            self.cacheHit = cacheHit
            self.nodata = nodata
            self.`protocol` = `protocol`
            self.queryType = queryType
            self.responseCode = responseCode
            self.responseTtl = responseTtl
            self.dnssec = dnssec
            self.dnssecAware = dnssecAware
            self.dnssecE2e = dnssecE2e
            self.asCategory = asCategory
            self.ipVersion = ipVersion
            self.matchingAnswer = matchingAnswer
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseTtl {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Dnssec {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.DnssecAware {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum ResponseTtl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lte1M = "LTE_1M"
        case gt1MLte5M = "GT_1M_LTE_5M"
        case gt5MLte15M = "GT_5M_LTE_15M"
        case gt15MLte1H = "GT_15M_LTE_1H"
        case gt1HLte1D = "GT_1H_LTE_1D"
        case gt1DLte1W = "GT_1D_LTE_1W"
        case gt1W = "GT_1W"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum Dnssec: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invalid = "INVALID"
        case insecure = "INSECURE"
        case secure = "SECURE"
        case other = "OTHER"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum DnssecAware: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case supported = "SUPPORTED"
        case notSupported = "NOT_SUPPORTED"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/top/locations"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request {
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
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        public var domain: [String]?
        @Named("cacheHit")
        public var cacheHit: [Bool]?
        public var nodata: [Bool]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ProtocolValue]?
        @Named("queryType")
        public var queryType: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.QueryType]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseCode]?
        @Named("responseTtl")
        public var responseTtl: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseTtl]?
        public var dnssec: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Dnssec]?
        @Named("dnssecAware")
        public var dnssecAware: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.DnssecAware]?
        @Named("dnssecE2e")
        public var dnssecE2e: [Bool]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.AsCategory]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.IpVersion]?
        @Named("matchingAnswer")
        public var matchingAnswer: [Bool]?
        public var tld: [String]?
        public var format: CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            domain: [String]? = nil,
            cacheHit: [Bool]? = nil,
            nodata: [Bool]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ProtocolValue]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.QueryType]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseCode]? = nil,
            responseTtl: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseTtl]? = nil,
            dnssec: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Dnssec]? = nil,
            dnssecAware: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.DnssecAware]? = nil,
            dnssecE2e: [Bool]? = nil,
            asCategory: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.AsCategory]? = nil,
            ipVersion: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.IpVersion]? = nil,
            matchingAnswer: [Bool]? = nil,
            tld: [String]? = nil,
            format: CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.domain = domain
            self.cacheHit = cacheHit
            self.nodata = nodata
            self.`protocol` = `protocol`
            self.queryType = queryType
            self.responseCode = responseCode
            self.responseTtl = responseTtl
            self.dnssec = dnssec
            self.dnssecAware = dnssecAware
            self.dnssecE2e = dnssecE2e
            self.asCategory = asCategory
            self.ipVersion = ipVersion
            self.matchingAnswer = matchingAnswer
            self.tld = tld
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseTtl {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Dnssec {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.DnssecAware {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum ResponseTtl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lte1M = "LTE_1M"
        case gt1MLte5M = "GT_1M_LTE_5M"
        case gt5MLte15M = "GT_5M_LTE_15M"
        case gt15MLte1H = "GT_15M_LTE_1H"
        case gt1HLte1D = "GT_1H_LTE_1D"
        case gt1DLte1W = "GT_1D_LTE_1W"
        case gt1W = "GT_1W"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum Dnssec: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invalid = "INVALID"
        case insecure = "INSECURE"
        case secure = "SECURE"
        case other = "OTHER"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum DnssecAware: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case supported = "SUPPORTED"
        case notSupported = "NOT_SUPPORTED"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts32.Radar.Dns.Top.Ases { get }
            var locations: CloudflareContracts32.Radar.Dns.Top.Locations { get }
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Top: HTTP.Interface {}

extension CloudflareContracts32.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts32.Radar.Dns.Summary { get }
            var timeseries: CloudflareContracts32.Radar.Dns.Timeseries { get }
            var timeseriesGroups: CloudflareContracts32.Radar.Dns.TimeseriesGroups { get }
            var top: CloudflareContracts32.Radar.Dns.Top { get }
        }
    }
}

extension CloudflareContracts32.Radar.Dns: HTTP.Interface {}
