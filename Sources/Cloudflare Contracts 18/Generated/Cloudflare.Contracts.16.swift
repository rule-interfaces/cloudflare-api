public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
import Coder_Macros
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

extension CloudflareContracts18.Accounts.Dex.TracerouteTests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Percentiles: Percentiles.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                testId: String,
                _ query: CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/traceroute-tests"
        \.testId
        "percentiles"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Request {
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

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsPercentilesResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsPercentilesResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsPercentilesResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TracerouteTests: TracerouteTests.Interface, Sendable {
        public protocol Interface {
            var networkPath: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath { get }
            var percentiles: CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles { get }
            func get(
                accountId: String,
                testId: String,
                _ query: CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/traceroute-tests"
        \.testId
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        public var interval: CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery.Interval
        @Named("deviceId")
        public var deviceId: [String]?
        public var colo: String?

        public init(from: String, to: String, interval: CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery.Interval, deviceId: [String]? = nil, colo: String? = nil) {
            self.from = from
            self.to = to
            self.interval = interval
            self.deviceId = deviceId
            self.colo = colo
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery.Interval {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WarpChangeEvents: WarpChangeEvents.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/warp-change-events"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64
        public var perPage: Int64
        public var from: String
        public var to: String
        public var type: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.TypeValue?
        public var toggle: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.Toggle?
        public var configName: String?
        public var accountName: String?
        public var sortOrder: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.SortOrder?

        public init(
            page: Int64,
            perPage: Int64,
            from: String,
            to: String,
            type: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.TypeValue? = nil,
            toggle: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.Toggle? = nil,
            configName: String? = nil,
            accountName: String? = nil,
            sortOrder: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.SortOrder? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.from = from
            self.to = to
            self.type = type
            self.toggle = toggle
            self.configName = configName
            self.accountName = accountName
            self.sortOrder = sortOrder
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Result]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: [CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Result]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.Toggle {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case config
        case toggle
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery {
    public enum Toggle: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Success {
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

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .digitalExperienceMonitoringWarpToggleChangeEvent(try Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .digitalExperienceMonitoringWarpConfigChangeEvent(try Cloudflare.DigitalExperienceMonitoringWarpConfigChangeEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .digitalExperienceMonitoringWarpToggleChangeEvent(let value): try Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent.coder.json(value)
                case .digitalExperienceMonitoringWarpConfigChangeEvent(let value): try Cloudflare.DigitalExperienceMonitoringWarpConfigChangeEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case digitalExperienceMonitoringWarpToggleChangeEvent(Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent)
        indirect case digitalExperienceMonitoringWarpConfigChangeEvent(Cloudflare.DigitalExperienceMonitoringWarpConfigChangeEvent)
        case other(JSON)
    }
}

extension CloudflareContracts18.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dex: Dex.Interface, Sendable {
        public protocol Interface {
            var colos: CloudflareContracts18.Accounts.Dex.Colos { get }
            var commands: CloudflareContracts18.Accounts.Dex.Commands { get }
            var devices: CloudflareContracts18.Accounts.Dex.Devices { get }
            var fleetStatus: CloudflareContracts18.Accounts.Dex.FleetStatus { get }
            var httpTests: CloudflareContracts18.Accounts.Dex.HttpTests { get }
            var notifications: CloudflareContracts18.Accounts.Dex.Notifications { get }
            var rules: CloudflareContracts18.Accounts.Dex.Rules { get }
            var tests: CloudflareContracts18.Accounts.Dex.Tests { get }
            var tracerouteTestResults: CloudflareContracts18.Accounts.Dex.TracerouteTestResults { get }
            var tracerouteTests: CloudflareContracts18.Accounts.Dex.TracerouteTests { get }
            var warpChangeEvents: CloudflareContracts18.Accounts.Dex.WarpChangeEvents { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Dex: HTTP.Interface {}
