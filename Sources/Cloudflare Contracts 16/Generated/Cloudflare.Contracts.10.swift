public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_14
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

extension CloudflareContracts16.Accounts.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var instances: CloudflareContracts16.Accounts.Containers.Applications.Instances { get }
            var instancesV2: CloudflareContracts16.Accounts.Containers.Applications.InstancesV2 { get }
            var versions: CloudflareContracts16.Accounts.Containers.Applications.Versions { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts16.Accounts.Containers.Applications.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.List
            func create(
                accountId: String,
                _ request: Cloudflare.CcContainersCreateApplicationRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Create
            func get(accountId: String, applicationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Get
            func update(
                accountId: String,
                applicationId: String,
                _ request: CloudflareContracts16.Accounts.Containers.Applications.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Update
            func delete(accountId: String, applicationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Delete
            func rollouts(
                accountId: String,
                applicationId: String,
                _ request: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Rollouts
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        HTTP.Query.form(CloudflareContracts16.Accounts.Containers.Applications.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        HTTP.Body.json(Cloudflare.CcContainersCreateApplicationRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
        HTTP.Body.json(CloudflareContracts16.Accounts.Containers.Applications.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Rollouts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "containers/applications"
        \.applicationId
        "rollouts"
        HTTP.Body.json(CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Applications.Reply.Rollouts.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Applications.Reply.Rollouts.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var pageToken: String?
        public var name: String?
        public var image: String?

        public init(perPage: Int64? = nil, pageToken: String? = nil, name: String? = nil, image: String? = nil) {
            self.perPage = perPage
            self.pageToken = pageToken
            self.name = name
            self.image = image
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.CcContainersModifyApplicationConfiguration?
        public var constraints: Cloudflare.CcApplicationConstraints?
        public var maxInstances: Int64?
        public var observability: Cloudflare.CcApplicationObservability?
        public var rolloutActiveGracePeriod: Int64?

        public init(
            configuration: Cloudflare.CcContainersModifyApplicationConfiguration? = nil,
            constraints: Cloudflare.CcApplicationConstraints? = nil,
            maxInstances: Int64? = nil,
            observability: Cloudflare.CcApplicationObservability? = nil,
            rolloutActiveGracePeriod: Int64? = nil
        ) {
            self.configuration = configuration
            self.constraints = constraints
            self.maxInstances = maxInstances
            self.observability = observability
            self.rolloutActiveGracePeriod = rolloutActiveGracePeriod
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollouts: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var strategy: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Strategy
        public var targetConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration
        public var kind: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Kind?
        public var percentage: Int64?
        public var stepPercentage: Int64?
        public var steps: [Cloudflare.CcRolloutStepRequest]?

        public init(
            description: String,
            strategy: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Strategy,
            targetConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration,
            kind: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Kind? = nil,
            percentage: Int64? = nil,
            stepPercentage: Int64? = nil,
            steps: [Cloudflare.CcRolloutStepRequest]? = nil
        ) {
            self.description = description
            self.strategy = strategy
            self.targetConfiguration = targetConfiguration
            self.kind = kind
            self.percentage = percentage
            self.stepPercentage = stepPercentage
            self.steps = steps
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Applications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: [Cloudflare.CcContainersApplicationResponse]
        public var resultInfo: Cloudflare.CcV4PaginatedResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: [Cloudflare.CcContainersApplicationResponse], resultInfo: Cloudflare.CcV4PaginatedResultInfo) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersApplicationResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainersApplicationResponse) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersApplicationResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainersApplicationResponse) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersApplicationResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainersApplicationResponse) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersDeleteApplicationResponseBody

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainersDeleteApplicationResponseBody) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollouts: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcApplicationRollout

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcApplicationRollout) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_auto": .fullAuto
            case "full_manual": .fullManual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAuto: "full_auto"
        case .fullManual: "full_manual"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rolling": .rolling
            case "new_instances": .newInstances
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rolling: "rolling"
        case .newInstances: "new_instances"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAuto
        case fullManual
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rolling
        case newInstances
        case other(String)
    }
}
