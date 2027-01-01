public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts18.Accounts.Dex.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Isps: Isps.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                deviceId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/dex/devices/dex_tests/{}")
        "client/v4/accounts"
        \.accountId
        "dex/devices"
        \.deviceId
        "isps"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64
        @Absent(CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortBy.timeStart)
        public let sortBy: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortBy
        public var page: Int64?
        public var cursor: String?
        public var sortOrder: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortOrder?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            perPage: Int64,
            page: Int64? = nil,
            cursor: String? = nil,
            sortOrder: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortOrder? = nil,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.from = from
            self.to = to
            self.sortBy = .timeStart
        }

        private init(
            perPage: Int64,
            sortBy: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortBy,
            page: Int64?,
            cursor: String?,
            sortOrder: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortOrder?,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.perPage = perPage
            self.sortBy = sortBy
            self.page = page
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringDeviceIspsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: Cloudflare.DigitalExperienceMonitoringDeviceIspsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringDeviceIspsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case timeStart = "time_start"
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var dexTests: CloudflareContracts18.Accounts.Dex.Devices.DexTests { get }
            var fleetStatus: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus { get }
            var isps: CloudflareContracts18.Accounts.Dex.Devices.Isps { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.FleetStatus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/fleet-status/devices"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var to: String
        public var from: String
        public var page: Int64
        public var perPage: Int64
        public var sortBy: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.SortBy?
        public var colo: String?
        public var deviceId: String?
        public var mode: String?
        public var status: String?
        public var platform: String?
        public var version: String?
        public var source: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.Source?

        public init(
            to: String,
            from: String,
            page: Int64,
            perPage: Int64,
            sortBy: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.SortBy? = nil,
            colo: String? = nil,
            deviceId: String? = nil,
            mode: String? = nil,
            status: String? = nil,
            platform: String? = nil,
            version: String? = nil,
            source: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.Source? = nil
        ) {
            self.to = to
            self.from = from
            self.page = page
            self.perPage = perPage
            self.sortBy = sortBy
            self.colo = colo
            self.deviceId = deviceId
            self.mode = mode
            self.status = status
            self.platform = platform
            self.version = version
            self.source = source
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case colo
        case deviceId = "device_id"
        case mode
        case platform
        case status
        case timestamp
        case version
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastSeen = "last_seen"
        case hourly
        case raw
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Live: Live.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Live: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/fleet-status/live"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Live {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sinceMinutes: Double

        public init(sinceMinutes: Double) {
            self.sinceMinutes = sinceMinutes
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OverTime: OverTime.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/fleet-status/over-time"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var to: String
        public var from: String
        public var colo: String?
        public var deviceId: String?

        public init(to: String, from: String, colo: String? = nil, deviceId: String? = nil) {
            self.to = to
            self.from = from
            self.colo = colo
            self.deviceId = deviceId
        }
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FleetStatus: FleetStatus.Interface, Sendable {
        public protocol Interface {
            var devices: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices { get }
            var live: CloudflareContracts18.Accounts.Dex.FleetStatus.Live { get }
            var overTime: CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.FleetStatus: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.HttpTests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Percentiles: Percentiles.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                testId: String,
                _ query: CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/http-tests"
        \.testId
        "percentiles"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        @Named("deviceId")
        public var deviceId: [String]?
        public var colo: String?

        public init(from: String, to: String, deviceId: [String]? = nil, colo: String? = nil) {
            self.from = from
            self.to = to
            self.deviceId = deviceId
            self.colo = colo
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringHttpDetailsPercentilesResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringHttpDetailsPercentilesResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringHttpDetailsPercentilesResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
