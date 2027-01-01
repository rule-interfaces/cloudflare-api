public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4291
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4291
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension CloudflareContracts33.Radar.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ip: Ip.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Ip.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Ip: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Ip.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/ip"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Ip.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Ip.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Ip {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Ip.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ip: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Ip
        public var format: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Format?

        public init(ip: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Ip, format: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Format? = nil) {
            self.ip = ip
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Ip {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Ip.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Ip.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Ip.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Ip {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.fields, node) { return .ipv4(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.fields, node) { return .ipv6(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.fields.serialize(value, into: &node)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery {
    public indirect enum Ip: Hashable, Sendable, Form.Coded {
        case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(String)
    }
}

extension CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Ip.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ip: Hashable, Sendable, JSON.Coded {
        public var asn: String
        @Named("asnLocation")
        public var asnLocation: String
        @Named("asnName")
        public var asnName: String
        @Named("asnOrgName")
        public var asnOrgName: String
        public var ip: String
        @Named("ipVersion")
        public var ipVersion: String
        public var location: String
        @Named("locationName")
        public var locationName: String

        public init(asn: String, asnLocation: String, asnName: String, asnOrgName: String, ip: String, ipVersion: String, location: String, locationName: String) {
            self.asn = asn
            self.asnLocation = asnLocation
            self.asnName = asnName
            self.asnOrgName = asnOrgName
            self.ip = ip
            self.ipVersion = ipVersion
            self.location = location
            self.locationName = locationName
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Ip.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ip: CloudflareContracts33.Radar.Entities.Ip.Reply.Get.Result.Ip

        public init(ip: CloudflareContracts33.Radar.Entities.Ip.Reply.Get.Result.Ip) {
            self.ip = ip
        }
    }
}

extension CloudflareContracts33.Radar.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery
            func get(
                location: String,
                _ query: CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Locations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/locations"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.GetLocation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/locations"
        \.location
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Locations {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var location: String?
        public var region: String?
        public var subregion: String?
        public var continent: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Continent?
        public var format: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            location: String? = nil,
            region: String? = nil,
            subregion: String? = nil,
            continent: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Continent? = nil,
            format: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.location = location
            self.region = region
            self.subregion = subregion
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLocationQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery.Format?

        public init(format: CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLocation: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Continent {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery {
    public enum Continent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case af = "AF"
        case `as` = "AS"
        case eu = "EU"
        case na = "NA"
        case oc = "OC"
        case sa = "SA"
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        public var alpha2: String
        public var continent: String
        public var latitude: String
        public var longitude: String
        public var name: String
        public var region: String
        public var subregion: String

        public init(alpha2: String, continent: String, latitude: String, longitude: String, name: String, region: String, subregion: String) {
            self.alpha2 = alpha2
            self.continent = continent
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.region = region
            self.subregion = subregion
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var locations: [CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.Result.Locations]

        public init(locations: [CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery.Result.Locations]) {
            self.locations = locations
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var alpha2: String
        @Named("confidenceLevel")
        public var confidenceLevel: Int64
        public var continent: String
        public var latitude: String
        public var longitude: String
        public var name: String
        public var region: String
        public var subregion: String

        public init(alpha2: String, confidenceLevel: Int64, continent: String, latitude: String, longitude: String, name: String, region: String, subregion: String) {
            self.alpha2 = alpha2
            self.confidenceLevel = confidenceLevel
            self.continent = continent
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.region = region
            self.subregion = subregion
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var location: CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.Result.Location

        public init(location: CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation.Result.Location) {
            self.location = location
        }
    }
}

extension CloudflareContracts33.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            var asns: CloudflareContracts33.Radar.Entities.Asns { get }
            var ip: CloudflareContracts33.Radar.Entities.Ip { get }
            var locations: CloudflareContracts33.Radar.Entities.Locations { get }
        }
    }
}

extension CloudflareContracts33.Radar.Entities: HTTP.Interface {}

extension CloudflareContracts33.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Geolocations: Geolocations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Geolocations.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Geolocations.Reply.GetQuery
            func get(geoId: String, _ query: CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId
        }
    }
}

extension CloudflareContracts33.Radar.Geolocations: HTTP.Interface {}

extension CloudflareContracts33.Radar.Geolocations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/geolocations"
        HTTP.Query.form(CloudflareContracts33.Radar.Geolocations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Geolocations.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Geolocations.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Geolocations.GetGeoId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/geolocations"
        \.geoId
        HTTP.Query.form(CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Geolocations {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Geolocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("geoId")
        public var geoId: String?
        public var location: String?
        public var format: CloudflareContracts33.Radar.Geolocations.Request.GetQuery.Format?

        public init(limit: Int64? = nil, offset: Int64? = nil, geoId: String? = nil, location: String? = nil, format: CloudflareContracts33.Radar.Geolocations.Request.GetQuery.Format? = nil) {
            self.limit = limit
            self.offset = offset
            self.geoId = geoId
            self.location = location
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Geolocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetGeoIdQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery.Format?

        public init(format: CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Geolocations {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Geolocations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Geolocations.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Geolocations.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Geolocations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGeoId: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Geolocations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Geolocations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Geolocations.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var geolocations: [Cloudflare.Geolocations]

        public init(geolocations: [Cloudflare.Geolocations]) {
            self.geolocations = geolocations
        }
    }
}

extension CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var geolocation: Cloudflare.Geolocations

        public init(geolocation: Cloudflare.Geolocations) {
            self.geolocation = geolocation
        }
    }
}
