public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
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

extension CloudflareContracts14.Accounts.BotnetFeed.Asn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DayReport: DayReport.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                asnId: Int64,
                _ query: CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "botnet_feed/asn"
        \.asnId
        "day_report"
        HTTP.Query.form(CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.date = date
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport {
    public enum Reply {}
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get.Success
        public var result: Cloudflare.Result31?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result31? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get.Success, result: Cloudflare.Result31?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get.Success {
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

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FullReport: FullReport.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, asnId: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "botnet_feed/asn"
        \.asnId
        "full_report"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport {
    public enum Reply {}
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get.Success
        public var result: Cloudflare.Result31?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result31? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get.Success, result: Cloudflare.Result31?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get.Success {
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

extension CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asn: Asn.Interface, Sendable {
        public protocol Interface {
            var dayReport: CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport { get }
            var fullReport: CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Asn: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asn: Asn.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get
            func delete(accountId: String, asnId: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "botnet_feed/configs/asn"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "botnet_feed/configs/asn"
        \.asnId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn {
    public enum Reply {}
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get.Success
        public var result: Cloudflare.Result32?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result32? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get.Success, result: Cloudflare.Result32?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete.Success
        public var result: Cloudflare.Result32?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result32? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete.Success, result: Cloudflare.Result32?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get.Success {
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

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete.Success {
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

extension CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            var asn: CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed.Configs: HTTP.Interface {}

extension CloudflareContracts14.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotnetFeed: BotnetFeed.Interface, Sendable {
        public protocol Interface {
            var asn: CloudflareContracts14.Accounts.BotnetFeed.Asn { get }
            var configs: CloudflareContracts14.Accounts.BotnetFeed.Configs { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BotnetFeed: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Clear: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Clear.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/alerts/clear"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refute: Refute.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Refute: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Refute.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/alerts/refute"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Verify: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Verify.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/alerts/verify"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var clear: CloudflareContracts14.Accounts.BrandProtection.Alerts.Clear { get }
            var refute: CloudflareContracts14.Accounts.BrandProtection.Alerts.Refute { get }
            var verify: CloudflareContracts14.Accounts.BrandProtection.Alerts.Verify { get }
            func get(accountId: String) async throws(Cloudflare.Failure)
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/alerts"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Alerts.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/alerts"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Patterns: Patterns.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
            func create(accountId: String) async throws(Cloudflare.Failure)
            func delete(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/brands/patterns"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/brands/patterns"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "brand-protection/brands/patterns"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Brands: Brands.Interface, Sendable {
        public protocol Interface {
            var patterns: CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns { get }
            func get(accountId: String) async throws(Cloudflare.Failure)
            func create(accountId: String) async throws(Cloudflare.Failure)
            func delete(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/brands"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/brands"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Brands.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "brand-protection/brands"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Clear: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Clear.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/clear"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainInfo: DomainInfo.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.DomainInfo: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.DomainInfo.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/domain-info"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiLogoMatch
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/logo-matches/download"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Request.GetQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var logoId: [String]?
        public var offset: String?
        public var limit: String?

        public init(logoId: [String]? = nil, offset: String? = nil, limit: String? = nil) {
            self.logoId = logoId
            self.offset = offset
            self.limit = limit
        }
    }
}
