public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downloads: Downloads.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse
            func create(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse
            func delete(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse
            func update(accountId: String, identifier: String, downloadType: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse
            func delete(accountId: String, identifier: String, downloadType: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Downloads: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Downloads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/stream/live_inputs/{}", "client/v4/accounts/{}/stream/watermarks/{}")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "downloads"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDownloadsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDownloadsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Downloads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "downloads"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDownloadsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDownloadsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Downloads.DeleteAccountIdIdentifier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/stream/keys/{}", "client/v4/accounts/{}/stream/live_inputs/{}", "client/v4/accounts/{}/stream/watermarks/{}")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "downloads"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Downloads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "client/v4/accounts/{}/stream/live_inputs/{}/disable",
            "client/v4/accounts/{}/stream/live_inputs/{}/enable",
            "client/v4/accounts/{}/stream/live_inputs/{}/outputs",
            "client/v4/accounts/{}/stream/live_inputs/{}/rotate_keys"
        )
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "downloads"
        \.downloadType
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDownloadsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDownloadsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Downloads.DeleteAccountIdIdentifierDownloadType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "downloads"
        \.downloadType
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmbedValue: EmbedValue.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.EmbedValue: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.EmbedValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/stream/live_inputs/{}", "client/v4/accounts/{}/stream/watermarks/{}")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "embed"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}
