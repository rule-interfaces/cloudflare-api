public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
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
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts31.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotations: Annotations.Interface, Sendable {
        public protocol Interface {
            var outages: CloudflareContracts31.Radar.Annotations.Outages { get }
            func get(_ query: CloudflareContracts31.Radar.Annotations.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Reply.GetQuery
            func get(id: String, _ query: CloudflareContracts31.Radar.Annotations.Request.GetIdQuery) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Reply.GetId
        }
    }
}

extension CloudflareContracts31.Radar.Annotations: HTTP.Interface {}

extension CloudflareContracts31.Radar.Annotations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/annotations"
        HTTP.Query.form(CloudflareContracts31.Radar.Annotations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Annotations.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Annotations.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Annotations.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/annotations/outages")
        "client/v4/radar/annotations"
        \.id
        HTTP.Query.form(CloudflareContracts31.Radar.Annotations.Request.GetIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Annotations.Reply.GetId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Annotations.Reply.GetId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Annotations {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Annotations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataSource")
        public var dataSource: CloudflareContracts31.Radar.Annotations.Request.GetQuery.DataSource?
        @Named("eventType")
        public var eventType: CloudflareContracts31.Radar.Annotations.Request.GetQuery.EventType?
        @Named("outageType")
        public var outageType: CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageType?
        @Named("outageCause")
        public var outageCause: CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageCause?
        public var tags: [CloudflareContracts31.Radar.Annotations.Request.GetQuery.Tags]?
        public var query: String?
        public var asn: Int64?
        public var location: String?
        @Named("geoId")
        public var geoId: String?
        public var origin: String?
        public var tld: String?
        public var ca: String?
        public var log: String?
        public var bot: String?
        public var format: CloudflareContracts31.Radar.Annotations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataSource: CloudflareContracts31.Radar.Annotations.Request.GetQuery.DataSource? = nil,
            eventType: CloudflareContracts31.Radar.Annotations.Request.GetQuery.EventType? = nil,
            outageType: CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageType? = nil,
            outageCause: CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageCause? = nil,
            tags: [CloudflareContracts31.Radar.Annotations.Request.GetQuery.Tags]? = nil,
            query: String? = nil,
            asn: Int64? = nil,
            location: String? = nil,
            geoId: String? = nil,
            origin: String? = nil,
            tld: String? = nil,
            ca: String? = nil,
            log: String? = nil,
            bot: String? = nil,
            format: CloudflareContracts31.Radar.Annotations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.dataSource = dataSource
            self.eventType = eventType
            self.outageType = outageType
            self.outageCause = outageCause
            self.tags = tags
            self.query = query
            self.asn = asn
            self.location = location
            self.geoId = geoId
            self.origin = origin
            self.tld = tld
            self.ca = ca
            self.log = log
            self.bot = bot
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts31.Radar.Annotations.Request.GetIdQuery.Format?

        public init(format: CloudflareContracts31.Radar.Annotations.Request.GetIdQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Annotations {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Annotations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Annotations.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Annotations.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Annotations.Reply.GetId.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Annotations.Reply.GetId.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery.DataSource {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery.EventType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageCause {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery.Tags {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery {
    public enum DataSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case aiBots = "AI_BOTS"
        case aiGateway = "AI_GATEWAY"
        case bgp = "BGP"
        case bots = "BOTS"
        case connectionAnomaly = "CONNECTION_ANOMALY"
        case ct = "CT"
        case dns = "DNS"
        case dnsMagnitude = "DNS_MAGNITUDE"
        case dnsAs112 = "DNS_AS112"
        case dos = "DOS"
        case emailRouting = "EMAIL_ROUTING"
        case emailSecurity = "EMAIL_SECURITY"
        case fw = "FW"
        case fwPg = "FW_PG"
        case http = "HTTP"
        case httpControl = "HTTP_CONTROL"
        case httpCrawlerReferer = "HTTP_CRAWLER_REFERER"
        case httpOrigins = "HTTP_ORIGINS"
        case iqi = "IQI"
        case leakedCredentials = "LEAKED_CREDENTIALS"
        case net = "NET"
        case robotsTxt = "ROBOTS_TXT"
        case speed = "SPEED"
        case workersAi = "WORKERS_AI"
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case event = "EVENT"
        case general = "GENERAL"
        case outage = "OUTAGE"
        case partialProjection = "PARTIAL_PROJECTION"
        case pipeline = "PIPELINE"
        case trafficAnomaly = "TRAFFIC_ANOMALY"
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery {
    public enum OutageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nationwide = "NATIONWIDE"
        case regional = "REGIONAL"
        case network = "NETWORK"
        case platform = "PLATFORM"
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery {
    public enum OutageCause: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blocking = "BLOCKING"
        case cableCut = "CABLE_CUT"
        case cyberattack = "CYBERATTACK"
        case dns = "DNS"
        case fire = "FIRE"
        case governmentDirected = "GOVERNMENT_DIRECTED"
        case maintenance = "MAINTENANCE"
        case mechanical = "MECHANICAL"
        case militaryAction = "MILITARY_ACTION"
        case misconfiguration = "MISCONFIGURATION"
        case naturalDisaster = "NATURAL_DISASTER"
        case networkProblem = "NETWORK_PROBLEM"
        case powerOutage = "POWER_OUTAGE"
        case software = "SOFTWARE"
        case technicalProblem = "TECHNICAL_PROBLEM"
        case unknown = "UNKNOWN"
        case weather = "WEATHER"
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery {
    public enum Tags: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adm1 = "ADM1"
        case adm2 = "ADM2"
        case apiTraffic = "API_TRAFFIC"
        case arc = "ARC"
        case `as` = "AS"
        case asn = "ASN"
        case attacks = "ATTACKS"
        case author = "AUTHOR"
        case bandwidth = "BANDWIDTH"
        case bitrate = "BITRATE"
        case bot = "BOT"
        case botCategory = "BOT_CATEGORY"
        case botClass = "BOT_CLASS"
        case botKind = "BOT_KIND"
        case botOperator = "BOT_OPERATOR"
        case browser = "BROWSER"
        case browserFamily = "BROWSER_FAMILY"
        case bytes = "BYTES"
        case ca = "CA"
        case cacheHit = "CACHE_HIT"
        case caOwner = "CA_OWNER"
        case checkResult = "CHECK_RESULT"
        case clientType = "CLIENT_TYPE"
        case compromised = "COMPROMISED"
        case contentType = "CONTENT_TYPE"
        case crawlPurpose = "CRAWL_PURPOSE"
        case crawlReferRatio = "CRAWL_REFER_RATIO"
        case deviceType = "DEVICE_TYPE"
        case dkim = "DKIM"
        case dmarc = "DMARC"
        case dns = "DNS"
        case dnssec = "DNSSEC"
        case dnssecAware = "DNSSEC_AWARE"
        case dnssecE2e = "DNSSEC_E2E"
        case domainCategory = "DOMAIN_CATEGORY"
        case duration = "DURATION"
        case edns = "EDNS"
        case encrypted = "ENCRYPTED"
        case entryType = "ENTRY_TYPE"
        case expirationStatus = "EXPIRATION_STATUS"
        case hasIps = "HAS_IPS"
        case hasMatchingAnswer = "HAS_MATCHING_ANSWER"
        case hasWildcards = "HAS_WILDCARDS"
        case httpMethod = "HTTP_METHOD"
        case httpProtocol = "HTTP_PROTOCOL"
        case httpVersion = "HTTP_VERSION"
        case industry = "INDUSTRY"
        case ipVersion = "IP_VERSION"
        case jitter = "JITTER"
        case keyAgreement = "KEY_AGREEMENT"
        case latency = "LATENCY"
        case location = "LOCATION"
        case locationLatency = "LOCATION_LATENCY"
        case log = "LOG"
        case logApi = "LOG_API"
        case logOperator = "LOG_OPERATOR"
        case malicious = "MALICIOUS"
        case managedRules = "MANAGED_RULES"
        case mitigationProduct = "MITIGATION_PRODUCT"
        case model = "MODEL"
        case nameserverLatency = "NAMESERVER_LATENCY"
        case origin = "ORIGIN"
        case originAs = "ORIGIN_AS"
        case originLocation = "ORIGIN_LOCATION"
        case originTargetLocationPair = "ORIGIN_TARGET_LOCATION_PAIR"
        case os = "OS"
        case percentile = "PERCENTILE"
        case postQuantum = "POST_QUANTUM"
        case prefix = "PREFIX"
        case product = "PRODUCT"
        case `protocol` = "PROTOCOL"
        case provider = "PROVIDER"
        case publicKeyAlgorithm = "PUBLIC_KEY_ALGORITHM"
        case queryType = "QUERY_TYPE"
        case referer = "REFERER"
        case region = "REGION"
        case responseCode = "RESPONSE_CODE"
        case responseStatus = "RESPONSE_STATUS"
        case responseStatusCategory = "RESPONSE_STATUS_CATEGORY"
        case responseTtl = "RESPONSE_TTL"
        case signatureAlgorithm = "SIGNATURE_ALGORITHM"
        case spam = "SPAM"
        case spf = "SPF"
        case spoof = "SPOOF"
        case successRate = "SUCCESS_RATE"
        case targetLocation = "TARGET_LOCATION"
        case task = "TASK"
        case threatCategory = "THREAT_CATEGORY"
        case tld = "TLD"
        case tldDnsMagnitude = "TLD_DNS_MAGNITUDE"
        case tlsVersion = "TLS_VERSION"
        case updateType = "UPDATE_TYPE"
        case userAgent = "USER_AGENT"
        case validationLevel = "VALIDATION_LEVEL"
        case vector = "VECTOR"
        case vertical = "VERTICAL"
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Annotations.Reply.GetQuery.Result {
    @Coded(keys: .snake)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        public var asns: [Int64]
        @Named("asnsDetails")
        public var asnsDetails: [Cloudflare.AsnsDetails]
        @Named("dataSource")
        public var dataSource: String
        public var entities: [Cloudflare.Entities]
        @Named("eventType")
        public var eventType: String
        @Named("geoIds")
        public var geoIds: [String]
        public var id: String
        public var locations: [String]
        @Named("locationsDetails")
        public var locationsDetails: [Cloudflare.Functions]
        public var origins: [String]
        @Named("originsDetails")
        public var originsDetails: [Cloudflare.OriginsDetails]
        @Named("startDate")
        public var startDate: String
        public var tags: [String]
        public var description: String?
        @Named("endDate")
        public var endDate: String?
        @Named("linkedUrl")
        public var linkedUrl: String?
        public var outage: Cloudflare.Outage?
        public var scope: String?

        public init(
            asns: [Int64],
            asnsDetails: [Cloudflare.AsnsDetails],
            dataSource: String,
            entities: [Cloudflare.Entities],
            eventType: String,
            geoIds: [String],
            id: String,
            locations: [String],
            locationsDetails: [Cloudflare.Functions],
            origins: [String],
            originsDetails: [Cloudflare.OriginsDetails],
            startDate: String,
            tags: [String],
            description: String? = nil,
            endDate: String? = nil,
            linkedUrl: String? = nil,
            outage: Cloudflare.Outage? = nil,
            scope: String? = nil
        ) {
            self.asns = asns
            self.asnsDetails = asnsDetails
            self.dataSource = dataSource
            self.entities = entities
            self.eventType = eventType
            self.geoIds = geoIds
            self.id = id
            self.locations = locations
            self.locationsDetails = locationsDetails
            self.origins = origins
            self.originsDetails = originsDetails
            self.startDate = startDate
            self.tags = tags
            self.description = description
            self.endDate = endDate
            self.linkedUrl = linkedUrl
            self.outage = outage
            self.scope = scope
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var annotations: [CloudflareContracts31.Radar.Annotations.Reply.GetQuery.Result.Annotations]

        public init(annotations: [CloudflareContracts31.Radar.Annotations.Reply.GetQuery.Result.Annotations]) {
            self.annotations = annotations
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetIdQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Request.GetIdQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Annotations.Reply.GetId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var annotation: Cloudflare.Annotations2

        public init(annotation: Cloudflare.Annotations2) {
            self.annotation = annotation
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dnssec: Dnssec.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/summary/dnssec"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request {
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
        public var queryType: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ResponseCode]?
        public var format: CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ResponseCode]? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.As112.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edns: Edns.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply
        }
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns: HTTP.Interface {}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/as112/summary/edns"
        HTTP.Query.form(CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns {
    public enum Request {}
}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request {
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
        public var queryType: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.QueryType]?
        public var `protocol`: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ProtocolValue]?
        @Named("responseCode")
        public var responseCode: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ResponseCode]?
        public var format: CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            queryType: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.QueryType]? = nil,
            protocol: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ProtocolValue]? = nil,
            responseCode: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ResponseCode]? = nil,
            format: CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.QueryType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ProtocolValue {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ResponseCode {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery {
    public enum ProtocolValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case udp = "UDP"
        case tcp = "TCP"
        case https = "HTTPS"
        case tls = "TLS"
    }
}

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery {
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

extension CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
