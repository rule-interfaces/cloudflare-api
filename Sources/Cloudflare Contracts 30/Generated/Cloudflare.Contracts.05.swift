public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts30.Accounts.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                workflowName: String,
                instanceId: String,
                _ request: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        \.instanceId
        "status"
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case pause(CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause)
        indirect case resume(CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume)
        indirect case terminate(CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate)
        indirect case restart(CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pause
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resume
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminate
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "do": .`do`
            case "sleep": .sleep
            case "waitForEvent": .waitForEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`do`: "do"
        case .sleep: "sleep"
        case .waitForEvent: "waitForEvent"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `do`
        case sleep
        case waitForEvent
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var count: Int64?
        public var type: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From.TypeValue?

        public init(name: String, count: Int64? = nil, type: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From.TypeValue? = nil) {
            self.name = name
            self.count = count
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restart
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("pause") {
                    return .pause(try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause.coder.parse(json: json))
                }
                if json.isObject && json["status"] == .string("resume") {
                    return .resume(try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume.coder.parse(json: json))
                }
                if json.isObject && json["status"] == .string("terminate") {
                    return .terminate(try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate.coder.parse(json: json))
                }
                if json.isObject && json["status"] == .string("restart") {
                    return .restart(try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pause(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause.coder.json(value)
                case .resume(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume.coder.json(value)
                case .terminate(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate.coder.json(value)
                case .restart(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        public let status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause.Status

        public init() {
            self.status = .pause
        }

        private init(status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Pause.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resume: Hashable, Sendable, JSON.Coded {
        public let status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume.Status

        public init() {
            self.status = .resume
        }

        private init(status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Resume.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Terminate: Hashable, Sendable, JSON.Coded {
        public let status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate.Status
        public var rollback: Bool?

        public init(rollback: Bool? = nil) {
            self.rollback = rollback
            self.status = .terminate
        }

        private init(status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Terminate.Status, rollback: Bool?) {
            self.status = status
            self.rollback = rollback
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restart: Hashable, Sendable, JSON.Coded {
        public let status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.Status
        public var from: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From?

        public init(from: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From? = nil) {
            self.from = from
            self.status = .restart
        }

        private init(
            status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.Status,
            from: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody.Restart.From?
        ) {
            self.status = status
            self.from = from
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "paused": .paused
            case "errored": .errored
            case "terminated": .terminated
            case "complete": .complete
            case "waitingForPause": .waitingForPause
            case "waiting": .waiting
            case "rollingBack": .rollingBack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .paused: "paused"
        case .errored: "errored"
        case .terminated: "terminated"
        case .complete: "complete"
        case .waitingForPause: "waitingForPause"
        case .waiting: "waiting"
        case .rollingBack: "rollingBack"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case paused
        case errored
        case terminated
        case complete
        case waitingForPause
        case waiting
        case rollingBack
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result.Status
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(status: CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update.Result.Status, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.status = status
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Step: Step.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                workflowName: String,
                instanceId: String,
                _ query: CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        \.instanceId
        "step"
        HTTP.Query.form(CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String
        public var type: CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery.TypeValue
        public var attempt: Int64?

        public init(name: String, type: CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery.TypeValue, attempt: Int64? = nil) {
            self.name = name
            self.type = type
            self.attempt = attempt
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case step
        case waitForEvent
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "paused": .paused
            case "errored": .errored
            case "terminated": .terminated
            case "complete": .complete
            case "waitingForPause": .waitingForPause
            case "waiting": .waiting
            case "rollingBack": .rollingBack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .paused: "paused"
        case .errored: "errored"
        case .terminated: "terminated"
        case .complete: "complete"
        case .waitingForPause: "waitingForPause"
        case .waiting: "waiting"
        case .rollingBack: "rollingBack"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case paused
        case errored
        case terminated
        case complete
        case waitingForPause
        case waiting
        case rollingBack
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result.Status
        public var error: Cloudflare.Error3?
        public var eventType: String?
        public var output: JSON?

        public init(status: CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get.Result.Status, error: Cloudflare.Error3? = nil, eventType: String? = nil, output: JSON? = nil) {
            self.status = status
            self.error = error
            self.eventType = eventType
            self.output = output
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
