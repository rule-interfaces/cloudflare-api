public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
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

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HttpTests: HttpTests.Interface, Sendable {
        public protocol Interface {
            var percentiles: CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles { get }
            func get(
                accountId: String,
                testId: String,
                _ query: CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/http-tests"
        \.testId
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        public var interval: CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery.Interval
        @Named("deviceId")
        public var deviceId: [String]?
        public var colo: String?

        public init(from: String, to: String, interval: CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery.Interval, deviceId: [String]? = nil, colo: String? = nil) {
            self.from = from
            self.to = to
            self.interval = interval
            self.deviceId = deviceId
            self.colo = colo
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get.Success
        public var result: Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get.Success,
            result: Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery.Interval {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
    }
}

extension CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outcomes: Outcomes.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                notificationId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/notifications"
        \.notificationId
        "outcomes"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var outcome: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery.Outcome?

        public init(perPage: Int64? = nil, cursor: String? = nil, outcome: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery.Outcome? = nil) {
            self.perPage = perPage
            self.cursor = cursor
            self.outcome = outcome
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringGetNotificationOutcomesResponse?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: Cloudflare.DigitalExperienceMonitoringGetNotificationOutcomesResponse? = nil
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
            success: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringGetNotificationOutcomesResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery.Outcome {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery {
    public enum Outcome: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case delivered
        case failed
        case expired
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            var outcomes: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Dex.Notifications.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Notifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/notifications"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dex/notifications"
        HTTP.Body.json(CloudflareContracts18.Accounts.Dex.Notifications.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scope: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Scope?
        public var status: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Status?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scope: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Scope? = nil,
            status: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.from = from
            self.to = to
            self.scope = scope
            self.status = status
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var title: String
        public var registrationIds: [String]?
        public var supportUrl: String?

        public init(message: String, title: String, registrationIds: [String]? = nil, supportUrl: String? = nil) {
            self.message = message
            self.title = title
            self.registrationIds = registrationIds
            self.supportUrl = supportUrl
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringGetNotificationsResponse?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: Cloudflare.DigitalExperienceMonitoringGetNotificationsResponse? = nil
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
            success: CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringGetNotificationsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create.Success
        public var result: Cloudflare.DigitalExperienceMonitoringClientNotification?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringClientNotification? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create.Success,
            result: Cloudflare.DigitalExperienceMonitoringClientNotification?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Scope {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case device
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case sent
        case failed
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create.Success {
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

extension CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
