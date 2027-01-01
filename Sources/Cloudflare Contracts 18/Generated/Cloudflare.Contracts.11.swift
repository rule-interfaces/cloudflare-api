public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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

extension CloudflareContracts18.Accounts.Dex.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DexTests: DexTests.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexSingleResponse
            func get(accountId: String, dexTestId: String) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexSingleResponse
            func replace(
                accountId: String,
                dexTestId: String,
                _ request: CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexSingleResponse
            func delete(accountId: String, dexTestId: String) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/devices/dex_tests"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringDexResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringDexResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dex/devices/dex_tests"
        HTTP.Body.json(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringDexSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringDexSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/devices/dex_tests"
        \.dexTestId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringDexSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringDexSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dex/devices/dex_tests"
        \.dexTestId
        HTTP.Body.json(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringDexSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringDexSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dex/devices/dex_tests"
        \.dexTestId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        @Named("testName")
        public var testName: String?
        public var kind: CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery.Kind?

        public init(page: Int64? = nil, perPage: Int64? = nil, testName: String? = nil, kind: CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery.Kind? = nil) {
            self.page = page
            self.perPage = perPage
            self.testName = testName
            self.kind = kind
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData
        public var enabled: Bool
        public var interval: String
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]?
        public var targeted: Bool?
        public var testId: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData,
            enabled: Bool,
            interval: String,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]? = nil,
            targeted: Bool? = nil,
            testId: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.enabled = enabled
            self.interval = interval
            self.name = name
            self.created = created
            self.description = description
            self.targetPolicies = targetPolicies
            self.targeted = targeted
            self.testId = testId
            self.updated = updated
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData
        public var enabled: Bool
        public var interval: String
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]?
        public var targeted: Bool?
        public var testId: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData,
            enabled: Bool,
            interval: String,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]? = nil,
            targeted: Bool? = nil,
            testId: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.enabled = enabled
            self.interval = interval
            self.name = name
            self.created = created
            self.description = description
            self.targetPolicies = targetPolicies
            self.targeted = targeted
            self.testId = testId
            self.updated = updated
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http
        case traceroute
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Live: Live.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                deviceId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDevice
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/devices"
        \.deviceId
        "fleet-status/live"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Request.GetQuery.self)
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sinceMinutes: Double
        public var timeNow: String?
        public var colo: String?

        public init(sinceMinutes: Double, timeNow: String? = nil, colo: String? = nil) {
            self.sinceMinutes = sinceMinutes
            self.timeNow = timeNow
            self.colo = colo
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OverTime: OverTime.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                deviceId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/devices"
        \.deviceId
        "fleet-status/over-time"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        public var interval: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery.Interval
        public var colo: String?

        public init(from: String, to: String, interval: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery.Interval, colo: String? = nil) {
            self.from = from
            self.to = to
            self.interval = interval
            self.colo = colo
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringDeviceStatusOverTimeResult?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringDeviceStatusOverTimeResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringDeviceStatusOverTimeResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery.Interval {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FleetStatus: FleetStatus.Interface, Sendable {
        public protocol Interface {
            var live: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live { get }
            var overTime: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Devices.FleetStatus: HTTP.Interface {}
