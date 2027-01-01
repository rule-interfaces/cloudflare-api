public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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

extension CloudflareContracts35.Radar.Quality.Speed.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/quality/speed/top/ases"
        HTTP.Query.form(CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("orderBy")
        public var orderBy: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.OrderBy?
        public var reverse: Bool?
        public var format: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            orderBy: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.OrderBy? = nil,
            reverse: Bool? = nil,
            format: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.orderBy = orderBy
            self.reverse = reverse
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bandwidthDownload = "BANDWIDTH_DOWNLOAD"
        case bandwidthUpload = "BANDWIDTH_UPLOAD"
        case latencyIdle = "LATENCY_IDLE"
        case latencyLoaded = "LATENCY_LOADED"
        case jitterIdle = "JITTER_IDLE"
        case jitterLoaded = "JITTER_LOADED"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("bandwidthDownload")
        public var bandwidthDownload: String
        @Named("bandwidthUpload")
        public var bandwidthUpload: String
        @Named("clientASN")
        public var clientAsn: Int64
        @Named("clientASName")
        public var clientAsName: String
        @Named("jitterIdle")
        public var jitterIdle: String
        @Named("jitterLoaded")
        public var jitterLoaded: String
        @Named("latencyIdle")
        public var latencyIdle: String
        @Named("latencyLoaded")
        public var latencyLoaded: String
        @Named("numTests")
        public var numTests: Int64
        @Named("rankPower")
        public var rankPower: Double

        public init(
            bandwidthDownload: String,
            bandwidthUpload: String,
            clientAsn: Int64,
            clientAsName: String,
            jitterIdle: String,
            jitterLoaded: String,
            latencyIdle: String,
            latencyLoaded: String,
            numTests: Int64,
            rankPower: Double
        ) {
            self.bandwidthDownload = bandwidthDownload
            self.bandwidthUpload = bandwidthUpload
            self.clientAsn = clientAsn
            self.clientAsName = clientAsName
            self.jitterIdle = jitterIdle
            self.jitterLoaded = jitterLoaded
            self.latencyIdle = latencyIdle
            self.latencyLoaded = latencyLoaded
            self.numTests = numTests
            self.rankPower = rankPower
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/quality/speed/top/locations"
        HTTP.Query.form(CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("orderBy")
        public var orderBy: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.OrderBy?
        public var reverse: Bool?
        public var format: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            orderBy: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.OrderBy? = nil,
            reverse: Bool? = nil,
            format: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.orderBy = orderBy
            self.reverse = reverse
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bandwidthDownload = "BANDWIDTH_DOWNLOAD"
        case bandwidthUpload = "BANDWIDTH_UPLOAD"
        case latencyIdle = "LATENCY_IDLE"
        case latencyLoaded = "LATENCY_LOADED"
        case jitterIdle = "JITTER_IDLE"
        case jitterLoaded = "JITTER_LOADED"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("bandwidthDownload")
        public var bandwidthDownload: String
        @Named("bandwidthUpload")
        public var bandwidthUpload: String
        @Named("clientCountryAlpha2")
        public var clientCountryAlpha2: String
        @Named("clientCountryName")
        public var clientCountryName: String
        @Named("jitterIdle")
        public var jitterIdle: String
        @Named("jitterLoaded")
        public var jitterLoaded: String
        @Named("latencyIdle")
        public var latencyIdle: String
        @Named("latencyLoaded")
        public var latencyLoaded: String
        @Named("numTests")
        public var numTests: Int64
        @Named("rankPower")
        public var rankPower: Double

        public init(
            bandwidthDownload: String,
            bandwidthUpload: String,
            clientCountryAlpha2: String,
            clientCountryName: String,
            jitterIdle: String,
            jitterLoaded: String,
            latencyIdle: String,
            latencyLoaded: String,
            numTests: Int64,
            rankPower: Double
        ) {
            self.bandwidthDownload = bandwidthDownload
            self.bandwidthUpload = bandwidthUpload
            self.clientCountryAlpha2 = clientCountryAlpha2
            self.clientCountryName = clientCountryName
            self.jitterIdle = jitterIdle
            self.jitterLoaded = jitterLoaded
            self.latencyIdle = latencyIdle
            self.latencyLoaded = latencyLoaded
            self.numTests = numTests
            self.rankPower = rankPower
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts35.Radar.Quality.Speed.Top.Ases { get }
            var locations: CloudflareContracts35.Radar.Quality.Speed.Top.Locations { get }
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed.Top: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speed: Speed.Interface, Sendable {
        public protocol Interface {
            var histogram: CloudflareContracts35.Radar.Quality.Speed.Histogram { get }
            var summary: CloudflareContracts35.Radar.Quality.Speed.Summary { get }
            var top: CloudflareContracts35.Radar.Quality.Speed.Top { get }
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Speed: HTTP.Interface {}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quality: Quality.Interface, Sendable {
        public protocol Interface {
            var iqi: CloudflareContracts35.Radar.Quality.Iqi { get }
            var speed: CloudflareContracts35.Radar.Quality.Speed { get }
        }
    }
}

extension CloudflareContracts35.Radar.Quality: HTTP.Interface {}
