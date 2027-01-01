public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, workflowName: String, instanceId: String) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        \.instanceId
        "subscribe/token"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Result,
            resultInfo: Cloudflare.ResultInfo12? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var token: String
        @Named("websocketUrl")
        public var websocketUrl: String

        public init(token: String, websocketUrl: String) {
            self.token = token
            self.websocketUrl = websocketUrl
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscribe: Subscribe.Interface, Sendable {
        public protocol Interface {
            var token: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token { get }
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Subscribe: HTTP.Interface {}
