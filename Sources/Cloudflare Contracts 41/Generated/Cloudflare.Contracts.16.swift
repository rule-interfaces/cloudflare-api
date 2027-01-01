public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts41.Zones.SpeedApi.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trend: Trend.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, url: String, _ query: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryTrendResponse
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend: HTTP.Interface {}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "speed_api/pages"
        \.url
        "trend"
        HTTP.Query.form(CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryTrendResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryTrendResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend {
    public enum Request {}
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var region: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.Region
        @Named("deviceType")
        public var deviceType: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.DeviceType
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tz: String
        public var metrics: String
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            region: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.Region,
            deviceType: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.DeviceType,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tz: String,
            metrics: String,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.region = region
            self.deviceType = deviceType
            self.start = start
            self.tz = tz
            self.metrics = metrics
            self.end = end
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.Region {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery {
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

extension CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop = "DESKTOP"
        case mobile = "MOBILE"
    }
}

extension CloudflareContracts41.Zones.SpeedApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var tests: CloudflareContracts41.Zones.SpeedApi.Pages.Tests { get }
            var trend: CloudflareContracts41.Zones.SpeedApi.Pages.Trend { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPagesResponseCollection
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Pages: HTTP.Interface {}

extension CloudflareContracts41.Zones.SpeedApi.Pages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "speed_api/pages"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryPagesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryPagesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedule: Schedule.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                url: String,
                _ query: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryScheduleResponseSingle
            func update(
                zoneId: String,
                url: String,
                _ query: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryCreateScheduleResponse
            func delete(zoneId: String, url: String, _ query: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryCountResponse
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule: HTTP.Interface {}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "speed_api/schedule"
        \.url
        HTTP.Query.form(CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryScheduleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryScheduleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "speed_api/schedule"
        \.url
        HTTP.Query.form(CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryCreateScheduleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryCreateScheduleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "speed_api/schedule"
        \.url
        HTTP.Query.form(CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservatoryCountResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservatoryCountResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule {
    public enum Request {}
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery.Region?

        public init(region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery.Region? = nil) {
            self.region = region
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Region?
        public var frequency: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Frequency?

        public init(
            region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Region? = nil,
            frequency: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Frequency? = nil
        ) {
            self.region = region
            self.frequency = frequency
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery.Region?

        public init(region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery.Region? = nil) {
            self.region = region
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery.Region {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery {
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

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Region {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Frequency {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery {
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

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery {
    public enum Frequency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily = "DAILY"
        case weekly = "WEEKLY"
    }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery.Region {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery {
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

extension CloudflareContracts41.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpeedApi: SpeedApi.Interface, Sendable {
        public protocol Interface {
            var availabilities: CloudflareContracts41.Zones.SpeedApi.Availabilities { get }
            var pages: CloudflareContracts41.Zones.SpeedApi.Pages { get }
            var schedule: CloudflareContracts41.Zones.SpeedApi.Schedule { get }
        }
    }
}

extension CloudflareContracts41.Zones.SpeedApi: HTTP.Interface {}
