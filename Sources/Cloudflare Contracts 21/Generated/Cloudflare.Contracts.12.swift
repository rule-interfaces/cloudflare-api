public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateProvider: CreateProvider.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsCreateProviderResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds/permissions/createProvider"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsCreateProviderResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsCreateProviderResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var accountId: Int64
        public var name: String

        public init(accountId: Int64, name: String) {
            self.accountId = accountId
            self.name = name
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsPermissionsResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds/permissions/remove"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsPermissionsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsPermissionsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var accountTag: String?
        public var feedId: Int64?

        public init(accountTag: String? = nil, feedId: Int64? = nil) {
            self.accountTag = accountTag
            self.feedId = feedId
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct View: View.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsPermissionListItemResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.View: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.View.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds/permissions/view"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsPermissionListItemResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsPermissionListItemResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var add: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add { get }
            var createProvider: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider { get }
            var remove: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove { get }
            var view: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.View { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, feedId: Int64) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Data: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Data.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        \.feedId
        "data"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, feedId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsUpdateFeedResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Download: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        \.feedId
        "download"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
