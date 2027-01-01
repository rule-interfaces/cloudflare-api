public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terminate: Terminate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                workflowName: String,
                _ request: [String]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances/batch/terminate"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "already_running": .alreadyRunning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .alreadyRunning: "already_running"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case alreadyRunning
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("instancesTerminated")
        public var instancesTerminated: Double
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result.Status

        public init(instancesTerminated: Double, status: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create.Result.Status) {
            self.instancesTerminated = instancesTerminated
            self.status = status
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var delete: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete { get }
            var terminate: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate { get }
            func create(
                accountId: String,
                workflowName: String,
                _ request: [CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances/batch"
        HTTP.Body.json([CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var instanceId: String?
        public var instanceRetention: Cloudflare.InstanceRetention?
        public var locationHint: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody.LocationHint?
        public var params: String?

        public init(
            instanceId: String? = nil,
            instanceRetention: Cloudflare.InstanceRetention? = nil,
            locationHint: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody.LocationHint? = nil,
            params: String? = nil
        ) {
            self.instanceId = instanceId
            self.instanceRetention = instanceRetention
            self.locationHint = locationHint
            self.params = params
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: [Cloudflare.Result50]
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: [Cloudflare.Result50], resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: [Cloudflare.Result50],
            success: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody.LocationHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wnam": .wnam
            case "weur": .weur
            case "enam": .enam
            case "eeur": .eeur
            case "apac": .apac
            case "apac-ne": .apacNe
            case "apac-se": .apacSe
            case "oc": .oc
            case "sam": .sam
            case "afr": .afr
            case "me": .me
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "wnam"
        case .weur: "weur"
        case .enam: "enam"
        case .eeur: "eeur"
        case .apac: "apac"
        case .apacNe: "apac-ne"
        case .apacSe: "apac-se"
        case .oc: "oc"
        case .sam: "sam"
        case .afr: "afr"
        case .me: "me"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody {
    public enum LocationHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case weur
        case enam
        case eeur
        case apac
        case apacNe
        case apacSe
        case oc
        case sam
        case afr
        case me
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terminate: Terminate.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, workflowName: String) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances/terminate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "not_running": .notRunning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .notRunning: "not_running"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case notRunning
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result.Status

        public init(status: CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get.Result.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, workflowName: String, instanceId: String, eventType: String, _ request: JSON) async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteWorkflowInstanceReply
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Events: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Events.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        \.instanceId
        "events"
        \.eventType
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorDeleteWorkflowInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorDeleteWorkflowInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
