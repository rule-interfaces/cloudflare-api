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

extension CloudflareContracts31.Radar.As112.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/summary/ip_version"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ResponseCode]?
        public var format: CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ResponseCode]? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.queryType = queryType
            self.`protocol` = `protocol`
            self.responseCode = responseCode
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/summary/protocol"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.QueryType]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.ResponseCode]?
        public var format: CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.QueryType]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QueryType: QueryType.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/summary/query_type"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ResponseCode]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ResponseCode]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResponseCodes: ResponseCodes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/summary/response_codes"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.ProtocolValue]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.ProtocolValue]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var dnssec: CloudflareContracts31.Radar.As112.Summary.Dnssec { get }
            var edns: CloudflareContracts31.Radar.As112.Summary.Edns { get }
            var ipVersion: CloudflareContracts31.Radar.As112.Summary.IpVersion { get }
            var protocolValue: CloudflareContracts31.Radar.As112.Summary.ProtocolValue { get }
            var queryType: CloudflareContracts31.Radar.As112.Summary.QueryType { get }
            var responseCodes: CloudflareContracts31.Radar.As112.Summary.ResponseCodes { get }
            func get(dimension: String, _ query: CloudflareContracts31.Radar.As112.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/as112/summary/dnssec",
            "client/v4/radar/as112/summary/edns",
            "client/v4/radar/as112/summary/ip_version",
            "client/v4/radar/as112/summary/protocol",
            "client/v4/radar/as112/summary/query_type",
            "client/v4/radar/as112/summary/response_codes"
        )
        "client/v4/radar/as112/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112SummaryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112SummaryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ResponseCode]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ResponseCode]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
