public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts43.Pages.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckMissing: CheckMissing.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CloudflareContracts43.Pages.Assets.CheckMissing.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.PagesPagesAssetsCheckMissingResponse
        }
    }
}

extension CloudflareContracts43.Pages.Assets.CheckMissing: HTTP.Interface {}

extension CloudflareContracts43.Pages.Assets.CheckMissing.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/pages/assets/check-missing"
        HTTP.Body.json(CloudflareContracts43.Pages.Assets.CheckMissing.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PagesPagesAssetsCheckMissingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PagesPagesAssetsCheckMissingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Pages.Assets.CheckMissing {
    public enum Request {}
}

extension CloudflareContracts43.Pages.Assets.CheckMissing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hashes: [String]

        public init(hashes: [String]) {
            self.hashes = hashes
        }
    }
}

extension CloudflareContracts43.Pages.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [CloudflareContracts43.Pages.Assets.Upload.Request.CreateBody]) async throws(Cloudflare.Failure) -> Cloudflare.PagesApiResponseCommon
        }
    }
}

extension CloudflareContracts43.Pages.Assets.Upload: HTTP.Interface {}

extension CloudflareContracts43.Pages.Assets.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/pages/assets/upload"
        HTTP.Body.json([CloudflareContracts43.Pages.Assets.Upload.Request.CreateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PagesApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PagesApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Pages.Assets.Upload {
    public enum Request {}
}

extension CloudflareContracts43.Pages.Assets.Upload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var base64: Bool
        public var key: String
        public var metadata: CloudflareContracts43.Pages.Assets.Upload.Request.CreateBody.Metadata
        public var value: String

        public init(base64: Bool, key: String, metadata: CloudflareContracts43.Pages.Assets.Upload.Request.CreateBody.Metadata, value: String) {
            self.base64 = base64
            self.key = key
            self.metadata = metadata
            self.value = value
        }
    }
}

extension CloudflareContracts43.Pages.Assets.Upload.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension CloudflareContracts43.Pages.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpsertHashes: UpsertHashes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CloudflareContracts43.Pages.Assets.UpsertHashes.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.PagesApiResponseCommon
        }
    }
}

extension CloudflareContracts43.Pages.Assets.UpsertHashes: HTTP.Interface {}

extension CloudflareContracts43.Pages.Assets.UpsertHashes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/pages/assets/upsert-hashes"
        HTTP.Body.json(CloudflareContracts43.Pages.Assets.UpsertHashes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PagesApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PagesApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Pages.Assets.UpsertHashes {
    public enum Request {}
}

extension CloudflareContracts43.Pages.Assets.UpsertHashes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hashes: [String]

        public init(hashes: [String]) {
            self.hashes = hashes
        }
    }
}

extension CloudflareContracts43.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var checkMissing: CloudflareContracts43.Pages.Assets.CheckMissing { get }
            var upload: CloudflareContracts43.Pages.Assets.Upload { get }
            var upsertHashes: CloudflareContracts43.Pages.Assets.UpsertHashes { get }
        }
    }
}

extension CloudflareContracts43.Pages.Assets: HTTP.Interface {}

extension CloudflareContracts43.Pages.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeployHooks: DeployHooks.Interface, Sendable {
        public protocol Interface {
            func update(deployHookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update
        }
    }
}

extension CloudflareContracts43.Pages.Webhooks.DeployHooks: HTTP.Interface {}

extension CloudflareContracts43.Pages.Webhooks.DeployHooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/pages/webhooks/deploy_hooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Pages.Webhooks.DeployHooks {
    public enum Reply {}
}

extension CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update.Success
        public var result: Cloudflare.PagesPagesDeployHookResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesPagesDeployHookResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update.Success,
            result: Cloudflare.PagesPagesDeployHookResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update.Success {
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

extension CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var deployHooks: CloudflareContracts43.Pages.Webhooks.DeployHooks { get }
        }
    }
}

extension CloudflareContracts43.Pages.Webhooks: HTTP.Interface {}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var assets: CloudflareContracts43.Pages.Assets { get }
            var webhooks: CloudflareContracts43.Pages.Webhooks { get }
        }
    }
}

extension CloudflareContracts43.Pages: HTTP.Interface {}
