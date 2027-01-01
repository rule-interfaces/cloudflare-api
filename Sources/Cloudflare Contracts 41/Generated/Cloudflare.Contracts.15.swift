public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts41.Zones.Spectrum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Protocols: Protocols.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigProtocolCollection
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Protocols: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum.Protocols.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "spectrum/protocols"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumConfigProtocolCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumConfigProtocolCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spectrum: Spectrum.Interface, Sendable {
        public protocol Interface {
            var analytics: CloudflareContracts41.Zones.Spectrum.Analytics { get }
            var apps: CloudflareContracts41.Zones.Spectrum.Apps { get }
            var protocols: CloudflareContracts41.Zones.Spectrum.Protocols { get }
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum: HTTP.Interface {}

extension CloudflareContracts41.Zones.SpeedApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Availabilities: Availabilities.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryAvailabilitiesResponse
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Availabilities: HTTP.Interface {}

extension CloudflareContracts41.Zones.SpeedApi.Availabilities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "speed_api/availabilities"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryAvailabilitiesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryAvailabilitiesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                url: String,
                _ query: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPageTestResponseCollection
            func create(
                zoneId: String,
                url: String,
                _ request: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPageTestResponseSingle
            func delete(
                zoneId: String,
                url: String,
                _ query: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryCountResponse
            func get(zoneId: String, url: String, testId: String) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPageTestResponseSingle
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests: HTTP.Interface {}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "speed_api/pages"
        \.url
        "tests"
        HTTP.Query.form(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryPageTestResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryPageTestResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "speed_api/pages"
        \.url
        "tests"
        HTTP.Body.json(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryPageTestResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryPageTestResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "speed_api/pages"
        \.url
        "tests"
        HTTP.Query.form(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryCountResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryCountResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "speed_api/pages"
        \.url
        "tests"
        \.testId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryPageTestResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryPageTestResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests {
    public enum Request {}
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery.Region?

        public init(page: Int64? = nil, perPage: Int64? = nil, region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery.Region? = nil) {
            self.page = page
            self.perPage = perPage
            self.region = region
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create.Region?

        public init(region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create.Region? = nil) {
            self.region = region
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery.Region?

        public init(region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery.Region? = nil) {
            self.region = region
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery.Region {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery {
    public enum Region: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asiaEast1 = "asia-east1"
        case asiaNortheast1 = "asia-northeast1"
        case asiaNortheast2 = "asia-northeast2"
        case asiaSouth1 = "asia-south1"
        case asiaSoutheast1 = "asia-southeast1"
        case australiaSoutheast1 = "australia-southeast1"
        case europeNorth1 = "europe-north1"
        case europeSouthwest1 = "europe-southwest1"
        case europeWest1 = "europe-west1"
        case europeWest2 = "europe-west2"
        case europeWest3 = "europe-west3"
        case europeWest4 = "europe-west4"
        case europeWest8 = "europe-west8"
        case europeWest9 = "europe-west9"
        case meWest1 = "me-west1"
        case southamericaEast1 = "southamerica-east1"
        case usCentral1 = "us-central1"
        case usEast1 = "us-east1"
        case usEast4 = "us-east4"
        case usSouth1 = "us-south1"
        case usWest1 = "us-west1"
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asia-east1": .asiaEast1
            case "asia-northeast1": .asiaNortheast1
            case "asia-northeast2": .asiaNortheast2
            case "asia-south1": .asiaSouth1
            case "asia-southeast1": .asiaSoutheast1
            case "australia-southeast1": .australiaSoutheast1
            case "europe-north1": .europeNorth1
            case "europe-southwest1": .europeSouthwest1
            case "europe-west1": .europeWest1
            case "europe-west2": .europeWest2
            case "europe-west3": .europeWest3
            case "europe-west4": .europeWest4
            case "europe-west8": .europeWest8
            case "europe-west9": .europeWest9
            case "me-west1": .meWest1
            case "southamerica-east1": .southamericaEast1
            case "us-central1": .usCentral1
            case "us-east1": .usEast1
            case "us-east4": .usEast4
            case "us-south1": .usSouth1
            case "us-west1": .usWest1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asiaEast1: "asia-east1"
        case .asiaNortheast1: "asia-northeast1"
        case .asiaNortheast2: "asia-northeast2"
        case .asiaSouth1: "asia-south1"
        case .asiaSoutheast1: "asia-southeast1"
        case .australiaSoutheast1: "australia-southeast1"
        case .europeNorth1: "europe-north1"
        case .europeSouthwest1: "europe-southwest1"
        case .europeWest1: "europe-west1"
        case .europeWest2: "europe-west2"
        case .europeWest3: "europe-west3"
        case .europeWest4: "europe-west4"
        case .europeWest8: "europe-west8"
        case .europeWest9: "europe-west9"
        case .meWest1: "me-west1"
        case .southamericaEast1: "southamerica-east1"
        case .usCentral1: "us-central1"
        case .usEast1: "us-east1"
        case .usEast4: "us-east4"
        case .usSouth1: "us-south1"
        case .usWest1: "us-west1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asiaEast1
        case asiaNortheast1
        case asiaNortheast2
        case asiaSouth1
        case asiaSoutheast1
        case australiaSoutheast1
        case europeNorth1
        case europeSouthwest1
        case europeWest1
        case europeWest2
        case europeWest3
        case europeWest4
        case europeWest8
        case europeWest9
        case meWest1
        case southamericaEast1
        case usCentral1
        case usEast1
        case usEast4
        case usSouth1
        case usWest1
        case other(String)
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery.Region {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery {
    public enum Region: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asiaEast1 = "asia-east1"
        case asiaNortheast1 = "asia-northeast1"
        case asiaNortheast2 = "asia-northeast2"
        case asiaSouth1 = "asia-south1"
        case asiaSoutheast1 = "asia-southeast1"
        case australiaSoutheast1 = "australia-southeast1"
        case europeNorth1 = "europe-north1"
        case europeSouthwest1 = "europe-southwest1"
        case europeWest1 = "europe-west1"
        case europeWest2 = "europe-west2"
        case europeWest3 = "europe-west3"
        case europeWest4 = "europe-west4"
        case europeWest8 = "europe-west8"
        case europeWest9 = "europe-west9"
        case meWest1 = "me-west1"
        case southamericaEast1 = "southamerica-east1"
        case usCentral1 = "us-central1"
        case usEast1 = "us-east1"
        case usEast4 = "us-east4"
        case usSouth1 = "us-south1"
        case usWest1 = "us-west1"
    }
}
