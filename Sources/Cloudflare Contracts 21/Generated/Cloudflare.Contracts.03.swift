public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension CloudflareContracts21.Accounts.Images.V2.Metadata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesMetadataKeysResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Metadata.Keys: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Metadata.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/metadata/keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesMetadataKeysResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesMetadataKeysResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            var keys: CloudflareContracts21.Accounts.Images.V2.Metadata.Keys { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Metadata: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Abort: Abort.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationSingleResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Abort: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Abort.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "lifecycle/abort"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationSingleResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Start: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Start.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "lifecycle/start"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var abort: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Abort { get }
            var start: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Start { get }
            func get(accountId: String, migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationProgressResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "lifecycle"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationProgressResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationProgressResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationLogListResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "logs"
        HTTP.Query.form(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationLogListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationLogListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
