public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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

extension CloudflareContracts27.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformations: Transformations.Interface, Sendable {
        public protocol Interface {
            var workers: CloudflareContracts27.Accounts.Settings.Transformations.Workers { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Reply.List
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Settings.Transformations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "settings/transformations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.Settings.Transformations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.Settings.Transformations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: [Cloudflare.SpeedZoneConfigItem]?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: [Cloudflare.SpeedZoneConfigItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UtBilling: UtBilling.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Get
            func update(
                accountId: String,
                _ request: CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Update
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "settings/ut-billing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "settings/ut-billing"
        HTTP.Body.json(CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let value: CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update.Value

        public init() {
            self.value = .on
        }

        private init(value: CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedUtBillingResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedUtBillingResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedUtBillingResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedUtBillingResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update.Value {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case on
    }
}

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var transformations: CloudflareContracts27.Accounts.Settings.Transformations { get }
            var utBilling: CloudflareContracts27.Accounts.Settings.UtBilling { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Settings: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Shares {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExcludedRecipients: ExcludedRecipients.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                shareId: String,
                _ query: CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseCollection
            func create(
                accountId: String,
                shareId: String,
                _ request: CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle
            func replace(accountId: String, shareId: String, _ request: [Cloudflare.ResourceSharingCreateShareExcludedRecipientRequest]) async throws(Cloudflare.Failure)
            func get(accountId: String, shareId: String, excludedRecipientId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle
            func delete(accountId: String, shareId: String, excludedRecipientId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "excluded-recipients"
        HTTP.Query.form(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareExcludedRecipientResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareExcludedRecipientResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "excluded-recipients"
        HTTP.Body.json(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "excluded-recipients"
        HTTP.Body.json([Cloudflare.ResourceSharingCreateShareExcludedRecipientRequest].self)
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "excluded-recipients"
        \.excludedRecipientId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "excluded-recipients"
        \.excludedRecipientId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}
