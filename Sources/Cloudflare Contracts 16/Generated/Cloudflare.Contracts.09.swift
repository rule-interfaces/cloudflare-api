public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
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

extension CloudflareContracts16.Accounts.Containers.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InstancesV2: InstancesV2.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                applicationId: String,
                _ query: CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Reply.List
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
        "instances-v2"
        HTTP.Query.form(CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2 {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var pageToken: String?
        public var state: CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery.State?
        public var namePrefix: String?

        public init(
            perPage: Int64? = nil,
            pageToken: String? = nil,
            state: CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery.State? = nil,
            namePrefix: String? = nil
        ) {
            self.perPage = perPage
            self.pageToken = pageToken
            self.state = state
            self.namePrefix = namePrefix
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2 {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: [Cloudflare.CcContainerInstance]
        public var resultInfo: Cloudflare.CcV4PaginatedResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: [Cloudflare.CcContainerInstance], resultInfo: Cloudflare.CcV4PaginatedResultInfo) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case notActive = "not-active"
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, applicationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Versions.Reply.List
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Versions: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Applications.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
        "versions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Versions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Versions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Versions {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: [Cloudflare.CcApplicationVersion]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: [Cloudflare.CcApplicationVersion]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}
