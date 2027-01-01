public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_9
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

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrafficAnomalies: TrafficAnomalies.Interface, Sendable {
        public protocol Interface {
            var locations: CloudflareContracts35.Radar.TrafficAnomalies.Locations { get }
            func get(_ query: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery
            func get(
                uuid: String,
                _ query: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies: HTTP.Interface {}

extension CloudflareContracts35.Radar.TrafficAnomalies.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/traffic_anomalies"
        HTTP.Query.form(CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.GetUuid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/traffic_anomalies/locations")
        "client/v4/radar/traffic_anomalies"
        \.uuid
        HTTP.Query.form(CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies {
    public enum Request {}
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request {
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
        public var status: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Status?
        public var type: [CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.TypeValue]?
        @Named("dataSource")
        public var dataSource: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.DataSource?
        public var asn: Int64?
        public var location: String?
        public var origin: String?
        public var format: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Status? = nil,
            type: [CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.TypeValue]? = nil,
            dataSource: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.DataSource? = nil,
            asn: Int64? = nil,
            location: String? = nil,
            origin: String? = nil,
            format: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.status = status
            self.type = type
            self.dataSource = dataSource
            self.asn = asn
            self.location = location
            self.origin = origin
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUuidQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery.Format?

        public init(format: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUuid: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.DataSource {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case verified = "VERIFIED"
        case unverified = "UNVERIFIED"
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case location = "LOCATION"
        case `as` = "AS"
        case origin = "ORIGIN"
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery {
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

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("trafficAnomalies")
        public var trafficAnomalies: [Cloudflare.TrafficAnomalies]

        public init(trafficAnomalies: [Cloudflare.TrafficAnomalies]) {
            self.trafficAnomalies = trafficAnomalies
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("trafficAnomaly")
        public var trafficAnomaly: Cloudflare.TrafficAnomalies

        public init(trafficAnomaly: Cloudflare.TrafficAnomalies) {
            self.trafficAnomaly = trafficAnomaly
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bots: Bots.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots: HTTP.Interface {}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/verified_bots/top/bots"
        HTTP.Query.form(CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots {
    public enum Request {}
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request {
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
        public var format: CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("botCategory")
        public var botCategory: String
        @Named("botName")
        public var botName: String
        @Named("botOwner")
        public var botOwner: String
        public var value: String

        public init(botCategory: String, botName: String, botOwner: String, value: String) {
            self.botCategory = botCategory
            self.botName = botName
            self.botOwner = botOwner
            self.value = value
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}
