public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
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

extension CloudflareContracts18.Accounts.Dex.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overview: Overview.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/tests/overview"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var colo: String?
        @Named("testName")
        public var testName: String?
        @Named("deviceId")
        public var deviceId: [String]?
        public var registrationId: String?
        public var page: Int64?
        public var perPage: Int64?
        public var kind: CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery.Kind?

        public init(
            colo: String? = nil,
            testName: String? = nil,
            deviceId: [String]? = nil,
            registrationId: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            kind: CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery.Kind? = nil
        ) {
            self.colo = colo
            self.testName = testName
            self.deviceId = deviceId
            self.registrationId = registrationId
            self.page = page
            self.perPage = perPage
            self.kind = kind
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringTestsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringTestsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringTestsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http
        case traceroute
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UniqueDevices: UniqueDevices.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/tests/unique-devices"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("testName")
        public var testName: String?
        @Named("deviceId")
        public var deviceId: [String]?

        public init(testName: String? = nil, deviceId: [String]? = nil) {
            self.testName = testName
            self.deviceId = deviceId
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringUniqueDevicesResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringUniqueDevicesResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringUniqueDevicesResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            var overview: CloudflareContracts18.Accounts.Dex.Tests.Overview { get }
            var uniqueDevices: CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Tests: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkPath: NetworkPath.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, testResultId: String) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/traceroute-test-results"
        \.testResultId
        "network-path"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TracerouteTestResults: TracerouteTestResults.Interface, Sendable {
        public protocol Interface {
            var networkPath: CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTestResults: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkPath: NetworkPath.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                testId: String,
                _ query: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/traceroute-tests"
        \.testId
        "network-path"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("deviceId")
        public var deviceId: String
        public var from: String
        public var to: String
        public var interval: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery.Interval

        public init(deviceId: String, from: String, to: String, interval: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery.Interval) {
            self.deviceId = deviceId
            self.from = from
            self.to = to
            self.interval = interval
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery.Interval {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
    }
}

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
