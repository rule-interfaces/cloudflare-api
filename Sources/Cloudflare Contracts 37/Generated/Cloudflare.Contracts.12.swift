public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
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

extension CloudflareContracts37.Zones.Email.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DmarcReports: DmarcReports.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.Email.Auth.DmarcReports.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/auth/dmarc-reports"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "email/auth/dmarc-reports"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Auth.DmarcReports.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var skipWizard: Bool?

        public init(enabled: Bool? = nil, skipWizard: Bool? = nil) {
            self.enabled = enabled
            self.skipWizard = skipWizard
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports {
    public enum Reply {}
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get.Success
        public var result: Cloudflare.EmailAuthDmarcReportResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailAuthDmarcReportResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get.Success,
            result: Cloudflare.EmailAuthDmarcReportResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update.Success
        public var result: Cloudflare.EmailAuthDmarcReportResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailAuthDmarcReportResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update.Success,
            result: Cloudflare.EmailAuthDmarcReportResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get.Success {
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

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update.Success {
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

extension CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts37.Zones.Email.Auth.Spf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inspect: Inspect.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/auth/spf/inspect"
        HTTP.Query.form(CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect {
    public enum Reply {}
}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get.Success
        public var result: Cloudflare.EmailAuthSpfTree?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailAuthSpfTree? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get.Success,
            result: Cloudflare.EmailAuthSpfTree?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get.Success {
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

extension CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts37.Zones.Email.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spf: Spf.Interface, Sendable {
        public protocol Interface {
            var inspect: CloudflareContracts37.Zones.Email.Auth.Spf.Inspect { get }
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth.Spf: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var dmarcReports: CloudflareContracts37.Zones.Email.Auth.DmarcReports { get }
            var spf: CloudflareContracts37.Zones.Email.Auth.Spf { get }
        }
    }
}

extension CloudflareContracts37.Zones.Email.Auth: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Disable: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Disable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/routing/disable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
