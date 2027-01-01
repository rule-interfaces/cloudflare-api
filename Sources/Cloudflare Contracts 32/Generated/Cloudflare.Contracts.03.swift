public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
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

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upstreams: Upstreams.Interface, Sendable {
        public protocol Interface {
            var timeseries: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts32.Radar.Bgp.Routes.Ases { get }
            var moas: CloudflareContracts32.Radar.Bgp.Routes.Moas { get }
            var paths: CloudflareContracts32.Radar.Bgp.Routes.Paths { get }
            var pfx2as: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as { get }
            var realtime: CloudflareContracts32.Radar.Bgp.Routes.Realtime { get }
            var stats: CloudflareContracts32.Radar.Bgp.Routes.Stats { get }
            var upstreams: CloudflareContracts32.Radar.Bgp.Routes.Upstreams { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changes: Changes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/rpki/aspa/changes"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var asn: Int64?
        @Named("includeAsnInfo")
        public var includeAsnInfo: Bool?
        public var format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery.Format?

        public init(
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            asn: Int64? = nil,
            includeAsnInfo: Bool? = nil,
            format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery.Format? = nil
        ) {
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.includeAsnInfo = includeAsnInfo
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes.Entries.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CustomerAdded": .customerAdded
            case "CustomerRemoved": .customerRemoved
            case "ProvidersAdded": .providersAdded
            case "ProvidersRemoved": .providersRemoved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerAdded: "CustomerAdded"
        case .customerRemoved: "CustomerRemoved"
        case .providersAdded: "ProvidersAdded"
        case .providersRemoved: "ProvidersRemoved"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes.Entries {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerAdded
        case customerRemoved
        case providersAdded
        case providersRemoved
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        @Named("customerAsn")
        public var customerAsn: Int64
        public var providers: [Int64]
        public var type: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes.Entries.TypeValue

        public init(customerAsn: Int64, providers: [Int64], type: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes.Entries.TypeValue) {
            self.customerAsn = customerAsn
            self.providers = providers
            self.type = type
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        @Named("customersAdded")
        public var customersAdded: Int64
        @Named("customersRemoved")
        public var customersRemoved: Int64
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entries: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes.Entries]
        @Named("providersAdded")
        public var providersAdded: Int64
        @Named("providersRemoved")
        public var providersRemoved: Int64
        @Named("totalCount")
        public var totalCount: Int64

        public init(
            customersAdded: Int64,
            customersRemoved: Int64,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entries: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes.Entries],
            providersAdded: Int64,
            providersRemoved: Int64,
            totalCount: Int64
        ) {
            self.customersAdded = customersAdded
            self.customersRemoved = customersRemoved
            self.date = date
            self.entries = entries
            self.providersAdded = providersAdded
            self.providersRemoved = providersRemoved
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("asnInfo")
        public var asnInfo: Cloudflare.AsnInfo2
        public var changes: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes]
        public var meta: Cloudflare.Meta9

        public init(asnInfo: Cloudflare.AsnInfo2, changes: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get.Result.Changes], meta: Cloudflare.Meta9) {
            self.asnInfo = asnInfo
            self.changes = changes
            self.meta = meta
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/rpki/aspa/snapshot"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("customerAsn")
        public var customerAsn: Int64?
        @Named("providerAsn")
        public var providerAsn: Int64?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("includeAsnInfo")
        public var includeAsnInfo: Bool?
        public var format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery.Format?

        public init(
            customerAsn: Int64? = nil,
            providerAsn: Int64? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includeAsnInfo: Bool? = nil,
            format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery.Format? = nil
        ) {
            self.customerAsn = customerAsn
            self.providerAsn = providerAsn
            self.date = date
            self.includeAsnInfo = includeAsnInfo
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AspaObjects: Hashable, Sendable, JSON.Coded {
        @Named("customerAsn")
        public var customerAsn: Int64
        public var providers: [Int64]

        public init(customerAsn: Int64, providers: [Int64]) {
            self.customerAsn = customerAsn
            self.providers = providers
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("dataTime")
        public var dataTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("queryTime")
        public var queryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("totalCount")
        public var totalCount: Int64

        public init(dataTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, queryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, totalCount: Int64) {
            self.dataTime = dataTime
            self.queryTime = queryTime
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("asnInfo")
        public var asnInfo: Cloudflare.AsnInfo2
        @Named("aspaObjects")
        public var aspaObjects: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result.AspaObjects]
        public var meta: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result.Meta

        public init(
            asnInfo: Cloudflare.AsnInfo2,
            aspaObjects: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result.AspaObjects],
            meta: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get.Result.Meta
        ) {
            self.asnInfo = asnInfo
            self.aspaObjects = aspaObjects
            self.meta = meta
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/rpki/aspa/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: [String]?
        public var rir: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Rir]?
        public var location: [String]?
        public var format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Format?

        public init(
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: [String]? = nil,
            rir: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Rir]? = nil,
            location: [String]? = nil,
            format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.name = name
            self.rir = rir
            self.location = location
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Rir {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery {
    public enum Rir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ripeNcc = "RIPE_NCC"
        case arin = "ARIN"
        case apnic = "APNIC"
        case lacnic = "LACNIC"
        case afrinic = "AFRINIC"
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aspa: Aspa.Interface, Sendable {
        public protocol Interface {
            var changes: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes { get }
            var snapshot: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot { get }
            var timeseries: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Aspa: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/rpki/roas/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metric: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Metric?
        public var asn: [String]?
        public var location: [String]?
        public var name: [String]?
        public var format: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Format?

        public init(
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metric: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Metric? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            name: [String]? = nil,
            format: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.metric = metric
            self.asn = asn
            self.location = location
            self.name = name
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case validPfxsRatio
        case validPfxsV4Ratio
        case validPfxsV6Ratio
        case validIpsRatio
        case validIpsV4Ratio
        case validIpsV6Ratio
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roas: Roas.Interface, Sendable {
        public protocol Interface {
            var timeseries: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki.Roas: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rpki: Rpki.Interface, Sendable {
        public protocol Interface {
            var aspa: CloudflareContracts32.Radar.Bgp.Rpki.Aspa { get }
            var roas: CloudflareContracts32.Radar.Bgp.Rpki.Roas { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Rpki: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var prefix: [String]?
        @Named("updateType")
        public var updateType: [CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.UpdateType]?
        public var asn: [String]?
        public var format: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            prefix: [String]? = nil,
            updateType: [CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.UpdateType]? = nil,
            asn: [String]? = nil,
            format: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.prefix = prefix
            self.updateType = updateType
            self.asn = asn
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.UpdateType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery {
    public enum UpdateType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case announcement = "ANNOUNCEMENT"
        case withdrawal = "WITHDRAWAL"
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result.Meta.AggInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "15m": ._15M
            case "1h": ._1H
            case "1d": ._1D
            case "1w": ._1W
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._15M: "15m"
        case ._1H: "1h"
        case ._1D: "1d"
        case ._1W: "1w"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result.Meta {
    public enum AggInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _15M
        case _1H
        case _1D
        case _1W
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result.Meta.AggInterval
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            aggInterval: CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result.Meta.AggInterval,
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.aggInterval = aggInterval
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result.Meta
        @Named("serie_0")
        public var serie0: Cloudflare.Result52

        public init(meta: CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get.Result.Meta, serie0: Cloudflare.Result52) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prefixes: Prefixes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/top/ases/prefixes"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var country: String?
        public var limit: Int64?
        public var format: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery.Format?

        public init(country: String? = nil, limit: Int64? = nil, format: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery.Format? = nil) {
            self.country = country
            self.limit = limit
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asns: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var country: String
        public var name: String
        public var pfxsCount: Int64

        public init(asn: Int64, country: String, name: String, pfxsCount: Int64) {
            self.asn = asn
            self.country = country
            self.name = name
            self.pfxsCount = pfxsCount
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asns: [CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.Result.Asns]
        public var meta: Cloudflare.Meta7

        public init(asns: [CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get.Result.Asns], meta: Cloudflare.Meta7) {
            self.asns = asns
            self.meta = meta
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            var prefixes: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes { get }
            func get(_ query: CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/top/ases"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Request {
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
        public var prefix: [String]?
        @Named("updateType")
        public var updateType: [CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.UpdateType]?
        public var format: CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            prefix: [String]? = nil,
            updateType: [CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.UpdateType]? = nil,
            format: CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.prefix = prefix
            self.updateType = updateType
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.UpdateType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery {
    public enum UpdateType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case announcement = "ANNOUNCEMENT"
        case withdrawal = "WITHDRAWAL"
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("ASName")
        public var asName: String
        public var asn: Int64
        public var value: String

        public init(asName: String, asn: Int64, value: String) {
            self.asName = asName
            self.asn = asn
            self.value = value
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta10
        @Named("top_0")
        public var top0: [CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta10, top0: [CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}
