public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_6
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

extension CloudflareContracts16.Accounts.Connectivity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Directory: Directory.Interface, Sendable {
        public protocol Interface {
            var services: CloudflareContracts16.Accounts.Connectivity.Directory.Services { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory: HTTP.Interface {}

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectivity: Connectivity.Interface, Sendable {
        public protocol Interface {
            var directory: CloudflareContracts16.Accounts.Connectivity.Directory { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                applicationId: String,
                _ query: CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdQuery
            func get(
                accountId: String,
                applicationId: String,
                instanceId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdInstanceId
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.GetAccountIdApplicationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
        "instances"
        HTTP.Query.form(CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdQuery.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.GetAccountIdApplicationIdInstanceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
        "instances"
        \.instanceId
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdInstanceId.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdInstanceId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdApplicationIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var pageToken: String?
        public var state: CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery.State?
        public var namePrefix: String?

        public init(
            perPage: Int64? = nil,
            pageToken: String? = nil,
            state: CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery.State? = nil,
            namePrefix: String? = nil
        ) {
            self.perPage = perPage
            self.pageToken = pageToken
            self.state = state
            self.namePrefix = namePrefix
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdApplicationIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersListContainerInstances
        public var resultInfo: Cloudflare.CcV4PaginatedResultInfo

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Bool,
            result: Cloudflare.CcContainersListContainerInstances,
            resultInfo: Cloudflare.CcV4PaginatedResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdApplicationIdInstanceId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainerInstance

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainerInstance) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case notActive = "not-active"
    }
}
