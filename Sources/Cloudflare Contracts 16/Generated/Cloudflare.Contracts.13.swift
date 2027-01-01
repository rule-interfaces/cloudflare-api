public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts16.Accounts.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Usage.Reply.Get
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Usage: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/usage"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Usage.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Usage.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Usage {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Usage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcAccountUsageResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcAccountUsageResponse) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            var applications: CloudflareContracts16.Accounts.Containers.Applications { get }
            var imagePreparations: CloudflareContracts16.Accounts.Containers.ImagePreparations { get }
            var registries: CloudflareContracts16.Accounts.Containers.Registries { get }
            var snapshots: CloudflareContracts16.Accounts.Containers.Snapshots { get }
            var usage: CloudflareContracts16.Accounts.Containers.Usage { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Containers: HTTP.Interface {}
