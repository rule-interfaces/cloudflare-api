public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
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

extension CloudflareContracts32.Radar.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery,
                _ request: CloudflareContracts32.Radar.Datasets.Download.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Datasets.Download.Reply.Create
        }
    }
}

extension CloudflareContracts32.Radar.Datasets.Download: HTTP.Interface {}

extension CloudflareContracts32.Radar.Datasets.Download.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/radar/datasets/download"
        HTTP.Query.form(CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts32.Radar.Datasets.Download.Request.Create.self)
    }
}

extension CloudflareContracts32.Radar.Datasets.Download {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Datasets.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery.Format?

        public init(format: CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Datasets.Download.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: Int64

        public init(datasetId: Int64) {
            self.datasetId = datasetId
        }
    }
}

extension CloudflareContracts32.Radar.Datasets.Download {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Datasets.Download.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Datasets.Download.Reply.Create.Result

        public init(result: CloudflareContracts32.Radar.Datasets.Download.Reply.Create.Result) {
            self.result = result
        }
    }
}

extension CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Datasets.Download.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var dataset: Cloudflare.ImageUrl

        public init(dataset: Cloudflare.ImageUrl) {
            self.dataset = dataset
        }
    }
}

extension CloudflareContracts32.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var download: CloudflareContracts32.Radar.Datasets.Download { get }
            func get(_ query: CloudflareContracts32.Radar.Datasets.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Datasets.Reply.GetQuery
            func get(alias: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts32.Radar.Datasets: HTTP.Interface {}

extension CloudflareContracts32.Radar.Datasets.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/datasets"
        HTTP.Query.form(CloudflareContracts32.Radar.Datasets.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Datasets.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Datasets.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Datasets.GetAlias: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/datasets"
        \.alias
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts32.Radar.Datasets {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("datasetType")
        public var datasetType: CloudflareContracts32.Radar.Datasets.Request.GetQuery.DatasetType?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var format: CloudflareContracts32.Radar.Datasets.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            datasetType: CloudflareContracts32.Radar.Datasets.Request.GetQuery.DatasetType? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            format: CloudflareContracts32.Radar.Datasets.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.datasetType = datasetType
            self.date = date
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Datasets {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Datasets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Datasets.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Datasets.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Datasets.Request.GetQuery.DatasetType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Datasets.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Datasets.Request.GetQuery {
    public enum DatasetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rankingBucket = "RANKING_BUCKET"
        case report = "REPORT"
    }
}

extension CloudflareContracts32.Radar.Datasets.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Datasets.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Int64
        public var meta: JSON
        public var tags: [String]
        public var title: String
        public var type: String

        public init(description: String, id: Int64, meta: JSON, tags: [String], title: String, type: String) {
            self.description = description
            self.id = id
            self.meta = meta
            self.tags = tags
            self.title = title
            self.type = type
        }
    }
}

extension CloudflareContracts32.Radar.Datasets.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var datasets: [CloudflareContracts32.Radar.Datasets.Reply.GetQuery.Result.Datasets]

        public init(datasets: [CloudflareContracts32.Radar.Datasets.Reply.GetQuery.Result.Datasets]) {
            self.datasets = datasets
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CacheHit: CacheHit.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/summary/cache_hit"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ResponseCode]?
        public var nodata: [Bool]?
        public var format: CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ResponseCode]? = nil,
            nodata: [Bool]? = nil,
            format: CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dnssec: Dnssec.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/summary/dnssec"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ResponseCode]?
        public var nodata: [Bool]?
        public var format: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ResponseCode]? = nil,
            nodata: [Bool]? = nil,
            format: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("INSECURE")
        public var insecure: String
        @Named("INVALID")
        public var invalid: String
        @Named("OTHER")
        public var other: String
        @Named("SECURE")
        public var secure: String

        public init(insecure: String, invalid: String, other: String, secure: String) {
            self.insecure = insecure
            self.invalid = invalid
            self.other = other
            self.secure = secure
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnssecAware: DnssecAware.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply
        }
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware: HTTP.Interface {}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/dns/summary/dnssec_aware"
        HTTP.Query.form(CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var queryType: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ResponseCode]?
        public var nodata: [Bool]?
        public var format: CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            tld: [String]? = nil,
            queryType: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ResponseCode]? = nil,
            nodata: [Bool]? = nil,
            format: CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery {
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

extension CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
