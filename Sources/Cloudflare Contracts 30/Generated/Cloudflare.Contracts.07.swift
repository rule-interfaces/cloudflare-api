public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts30.Accounts.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts30.Accounts.Workflows.Instances.Batch { get }
            var terminate: CloudflareContracts30.Accounts.Workflows.Instances.Terminate { get }
            var events: CloudflareContracts30.Accounts.Workflows.Instances.Events { get }
            var status: CloudflareContracts30.Accounts.Workflows.Instances.Status { get }
            var step: CloudflareContracts30.Accounts.Workflows.Instances.Step { get }
            var subscribe: CloudflareContracts30.Accounts.Workflows.Instances.Subscribe { get }
            func list(
                accountId: String,
                workflowName: String,
                _ query: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Reply.List
            func create(
                accountId: String,
                workflowName: String,
                _ request: CloudflareContracts30.Accounts.Workflows.Instances.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create
            func get(
                accountId: String,
                workflowName: String,
                instanceId: String,
                _ query: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get
            func delete(accountId: String, workflowName: String, instanceId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteWorkflowInstanceReply
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workflows/concurrency/{}")
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        HTTP.Query.form(CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Instances.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workflows/{}/instances/terminate")
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        \.instanceId
        HTTP.Query.form(CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances"
        \.instanceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorDeleteWorkflowInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorDeleteWorkflowInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var cursor: String?
        public var direction: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Direction?
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Status?
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            cursor: String? = nil,
            direction: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Direction? = nil,
            status: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Status? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.cursor = cursor
            self.direction = direction
            self.status = status
            self.dateStart = dateStart
            self.dateEnd = dateEnd
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var instanceId: String?
        public var instanceRetention: Cloudflare.InstanceRetention?
        public var locationHint: CloudflareContracts30.Accounts.Workflows.Instances.Request.Create.LocationHint?
        public var params: String?

        public init(
            instanceId: String? = nil,
            instanceRetention: Cloudflare.InstanceRetention? = nil,
            locationHint: CloudflareContracts30.Accounts.Workflows.Instances.Request.Create.LocationHint? = nil,
            params: String? = nil
        ) {
            self.instanceId = instanceId
            self.instanceRetention = instanceRetention
            self.locationHint = locationHint
            self.params = params
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var simple: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Simple?
        public var order: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Order?

        public init(
            simple: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Simple? = nil,
            order: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Order? = nil
        ) {
            self.simple = simple
            self.order = order
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result]
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Success
        public var resultInfo: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.ResultInfo?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result],
            resultInfo: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.ResultInfo? = nil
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
            result: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result],
            success: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Success,
            resultInfo: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.Result50
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.Result50, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.Result50,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case running
        case paused
        case errored
        case terminated
        case complete
        case waitingForPause
        case waiting
        case rollingBack
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result.Status {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result.TriggerSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "api": .api
            case "binding": .binding
            case "event": .event
            case "cron": .cron
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .api: "api"
        case .binding: "binding"
        case .event: "event"
        case .cron: "cron"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result {
    public enum TriggerSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case api
        case binding
        case event
        case cron
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result.Status
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var endedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trigger: Cloudflare.Trigger?
        public var triggerSource: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result.TriggerSource?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result.Status,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            endedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trigger: Cloudflare.Trigger? = nil,
            triggerSource: CloudflareContracts30.Accounts.Workflows.Instances.Reply.List.Result.TriggerSource? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.status = status
            self.versionId = versionId
            self.workflowId = workflowId
            self.endedOn = endedOn
            self.startedOn = startedOn
            self.trigger = trigger
            self.triggerSource = triggerSource
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var cursor: String?
        public var page: Int64?
        public var totalPages: Int64?

        public init(count: Int64, perPage: Int64, totalCount: Int64, cursor: String? = nil, page: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.perPage = perPage
            self.totalCount = totalCount
            self.cursor = cursor
            self.page = page
            self.totalPages = totalPages
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.Create.LocationHint {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.Create {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Simple {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery {
    public enum Simple: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Output {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Rollback.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Rollback {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case failed
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Status {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries.Backoff {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "constant": .constant
            case "linear": .linear
            case "exponential": .exponential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .constant: "constant"
        case .linear: "linear"
        case .exponential: "exponential"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries.Delay {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries {
    public enum Backoff: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case constant
        case linear
        case exponential
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries {
    public enum Delay: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Timeout {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retries: Hashable, Sendable, JSON.Coded {
        public var delay: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries.Delay
        public var limit: Int64
        public var backoff: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries.Backoff?

        public init(
            delay: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries.Delay,
            limit: Int64,
            backoff: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries.Backoff? = nil
        ) {
            self.delay = delay
            self.limit = limit
            self.backoff = backoff
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config {
    public enum Timeout: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "step": .step
            case "rollback": .rollback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .step: "step"
        case .rollback: "rollback"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts {
    @Coded(keys: .snake)
    public struct AttemptsValue: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Cloudflare.Error3?
        public var success: Bool?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, error: Cloudflare.Error3? = nil, success: Bool? = nil) {
            self.start = start
            self.end = end
            self.error = error
            self.success = success
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var retries: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries
        public var timeout: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Timeout
        public var sensitive: String?

        public init(
            retries: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Retries,
            timeout: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config.Timeout,
            sensitive: String? = nil
        ) {
            self.retries = retries
            self.timeout = timeout
            self.sensitive = sensitive
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case step
        case rollback
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sleep
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var source: String

        public init(source: String) {
            self.source = source
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termination
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitForEvent
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("sleep") { return .sleep(try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("waitForEvent") {
                    return .waitForEvent(try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("termination") {
                    return .termination(try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["name", "start", "attempts", "config", "type"]) {
                    return .attempts(try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .attempts(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.coder.json(value)
                case .sleep(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep.coder.json(value)
                case .termination(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.coder.json(value)
                case .waitForEvent(let value): try CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps {
    @Coded(keys: .snake)
    public struct Attempts: Hashable, Sendable, JSON.Coded {
        public var attempts: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.AttemptsValue]
        public var config: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config
        public var name: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.TypeValue
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var output: String?
        public var success: Bool?

        public init(
            attempts: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.AttemptsValue],
            config: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.Config,
            name: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts.TypeValue,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            output: String? = nil,
            success: Bool? = nil
        ) {
            self.attempts = attempts
            self.config = config
            self.name = name
            self.start = start
            self.type = type
            self.end = end
            self.output = output
            self.success = success
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps {
    @Coded(keys: .snake)
    public struct Sleep: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var finished: Bool
        public var name: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep.TypeValue
        public var error: Cloudflare.Error3?

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, finished: Bool, name: String, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, error: Cloudflare.Error3? = nil) {
            self.end = end
            self.finished = finished
            self.name = name
            self.start = start
            self.error = error
            self.type = .sleep
        }

        private init(
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            finished: Bool,
            name: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep.TypeValue,
            error: Cloudflare.Error3?
        ) {
            self.end = end
            self.finished = finished
            self.name = name
            self.start = start
            self.type = type
            self.error = error
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Termination: Hashable, Sendable, JSON.Coded {
        public var trigger: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.Trigger
        public let type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.TypeValue

        public init(trigger: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.Trigger) {
            self.trigger = trigger
            self.type = .termination
        }

        private init(
            trigger: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.Trigger,
            type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination.TypeValue
        ) {
            self.trigger = trigger
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitForEvent: Hashable, Sendable, JSON.Coded {
        public var finished: Bool
        public var name: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent.TypeValue
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Cloudflare.Error3?
        public var eventType: String?
        public var output: String?

        public init(
            finished: Bool,
            name: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Cloudflare.Error3? = nil,
            eventType: String? = nil,
            output: String? = nil
        ) {
            self.finished = finished
            self.name = name
            self.start = start
            self.end = end
            self.error = error
            self.eventType = eventType
            self.output = output
            self.type = .waitForEvent
        }

        private init(
            finished: Bool,
            name: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent.TypeValue,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            error: Cloudflare.Error3?,
            eventType: String?,
            output: String?
        ) {
            self.finished = finished
            self.name = name
            self.start = start
            self.type = type
            self.end = end
            self.error = error
            self.eventType = eventType
            self.output = output
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        public var outcome: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Rollback.Outcome
        public var error: Cloudflare.Error3?

        public init(outcome: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Rollback.Outcome, error: Cloudflare.Error3? = nil) {
            self.outcome = outcome
            self.error = error
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        public var cron: String
        @Named("scheduledTime")
        public var scheduledTime: Double

        public init(cron: String, scheduledTime: Double) {
            self.cron = cron
            self.scheduledTime = scheduledTime
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result {
    public enum Steps: Hashable, Sendable, JSON.Coded {
        indirect case attempts(CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Attempts)
        indirect case sleep(CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Sleep)
        indirect case termination(CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.Termination)
        indirect case waitForEvent(CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps.WaitForEvent)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var output: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Output
        public var params: JSON
        public var queued: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Status
        public var stepCount: Int64
        public var steps: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps]
        public var trigger: Cloudflare.Trigger
        @Named("versionId")
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Cloudflare.Error3?
        public var rollback: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Rollback?
        public var schedule: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Schedule?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var success: Bool?

        public init(
            output: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Output,
            params: JSON,
            queued: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Status,
            stepCount: Int64,
            steps: [CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Steps],
            trigger: Cloudflare.Trigger,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Cloudflare.Error3? = nil,
            rollback: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Rollback? = nil,
            schedule: CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get.Result.Schedule? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            success: Bool? = nil
        ) {
            self.output = output
            self.params = params
            self.queued = queued
            self.status = status
            self.stepCount = stepCount
            self.steps = steps
            self.trigger = trigger
            self.versionId = versionId
            self.end = end
            self.error = error
            self.rollback = rollback
            self.schedule = schedule
            self.start = start
            self.success = success
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
