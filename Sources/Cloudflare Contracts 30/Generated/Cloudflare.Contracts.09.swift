public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import HTTP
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

extension CloudflareContracts30.Accounts.Workflows.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graph: Graph.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                workflowName: String,
                versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "versions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "graph"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result,
            success: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.Duration {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep {
    public enum Duration: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepSleep = "step_sleep"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepDo = "step_do"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options.Timeout {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options {
    public enum Timeout: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var timeout: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options.Timeout

        public init(eventType: String, timeout: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options.Timeout) {
            self.eventType = eventType
            self.timeout = timeout
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepWaitForEvent = "step_wait_for_event"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepSleepUntil = "step_sleep_until"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manual
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("off") {
                    return .off(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("manual") {
                    return .manual(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("auto") {
                    return .auto(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off.coder.json(value)
                case .manual(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual.coder.json(value)
                case .auto(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Off: Hashable, Sendable, JSON.Coded {
        public let mode: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off.Mode

        public init() {
            self.mode = .off
        }

        private init(mode: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off.Mode) {
            self.mode = mode
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache {
    @Coded(keys: .snake)
    public struct Manual: Hashable, Sendable, JSON.Coded {
        public let mode: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual.Mode
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
            self.mode = .manual
        }

        private init(mode: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual.Mode, key: String?) {
            self.mode = mode
            self.key = key
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auto: Hashable, Sendable, JSON.Coded {
        public let mode: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto.Mode

        public init() {
            self.mode = .auto
        }

        private init(mode: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto.Mode) {
            self.mode = mode
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options {
    public enum Cache: Hashable, Sendable, JSON.Coded {
        indirect case off(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Off)
        indirect case manual(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Manual)
        indirect case auto(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache.Auto)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var outputs: [String]
        public var allowFailure: Bool?
        public var cache: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache?
        public var command: String?
        public var image: String?
        public var instanceSize: String?

        public init(
            outputs: [String],
            allowFailure: Bool? = nil,
            cache: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options.Cache? = nil,
            command: String? = nil,
            image: String? = nil,
            instanceSize: String? = nil
        ) {
            self.outputs = outputs
            self.allowFailure = allowFailure
            self.cache = cache
            self.command = command
            self.image = image
            self.instanceSize = instanceSize
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepRunner = "step_runner"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepDynamic = "step_dynamic"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loop
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "any": .any
            case "all_settled": .allSettled
            case "race": .race
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .any: "any"
        case .allSettled: "all_settled"
        case .race: "race"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case any
        case allSettled
        case race
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parallel
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `try`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `if`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `switch`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionDef = "function_def"
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "break": .`break`
            case "return": .`return`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`break`: "break"
        case .`return`: "return"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `break`
        case `return`
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `break`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("step_do") {
                    return .stepDo(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("step_runner") {
                    return .stepRunner(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("start") {
                    return .start(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("step_sleep") {
                    return .stepSleep(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("step_sleep_until") {
                    return .stepSleepUntil(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("step_dynamic") {
                    return .stepDynamic(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("parallel") {
                    return .parallel(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("switch") {
                    return .`switch`(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function_def") {
                    return .functionDef(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("step_wait_for_event") {
                    return .stepWaitForEvent(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("loop") {
                    return .loop(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("block") {
                    return .block(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("if") {
                    return .`if`(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function_call") {
                    return .functionCall(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("break") {
                    return .`break`(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("try") {
                    return .`try`(try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stepSleep(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.coder.json(value)
                case .stepDo(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo.coder.json(value)
                case .stepWaitForEvent(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.coder.json(value)
                case .stepSleepUntil(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil.coder.json(value)
                case .stepRunner(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.coder.json(value)
                case .stepDynamic(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic.coder.json(value)
                case .loop(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop.coder.json(value)
                case .parallel(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.coder.json(value)
                case .`try`(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try.coder.json(value)
                case .block(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block.coder.json(value)
                case .`if`(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If.coder.json(value)
                case .`switch`(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch.coder.json(value)
                case .start(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start.coder.json(value)
                case .functionCall(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall.coder.json(value)
                case .functionDef(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef.coder.json(value)
                case .`break`(let value): try CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepSleep: Hashable, Sendable, JSON.Coded {
        public var duration: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.Duration
        public var name: String
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.TypeValue
        public var resolves: Double?
        public var starts: Double?

        public init(
            duration: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.Duration,
            name: String,
            resolves: Double? = nil,
            starts: Double? = nil
        ) {
            self.duration = duration
            self.name = name
            self.resolves = resolves
            self.starts = starts
            self.type = .stepSleep
        }

        private init(
            duration: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.Duration,
            name: String,
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep.TypeValue,
            resolves: Double?,
            starts: Double?
        ) {
            self.duration = duration
            self.name = name
            self.type = type
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepDo: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config6
        public var name: String
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo.TypeValue
        public var resolves: Double?
        public var starts: Double?

        public init(config: Cloudflare.Config6, name: String, nodes: [JSON], resolves: Double? = nil, starts: Double? = nil) {
            self.config = config
            self.name = name
            self.nodes = nodes
            self.resolves = resolves
            self.starts = starts
            self.type = .stepDo
        }

        private init(
            config: Cloudflare.Config6,
            name: String,
            nodes: [JSON],
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo.TypeValue,
            resolves: Double?,
            starts: Double?
        ) {
            self.config = config
            self.name = name
            self.nodes = nodes
            self.type = type
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepWaitForEvent: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.TypeValue
        public var options: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options?
        public var payload: Cloudflare.Payload?
        public var resolves: Double?
        public var starts: Double?

        public init(
            name: String,
            options: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options? = nil,
            payload: Cloudflare.Payload? = nil,
            resolves: Double? = nil,
            starts: Double? = nil
        ) {
            self.name = name
            self.options = options
            self.payload = payload
            self.resolves = resolves
            self.starts = starts
            self.type = .stepWaitForEvent
        }

        private init(
            name: String,
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.TypeValue,
            options: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent.Options?,
            payload: Cloudflare.Payload?,
            resolves: Double?,
            starts: Double?
        ) {
            self.name = name
            self.type = type
            self.options = options
            self.payload = payload
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepSleepUntil: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var timestamp: String
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil.TypeValue
        public var resolves: Double?
        public var starts: Double?

        public init(name: String, timestamp: String, resolves: Double? = nil, starts: Double? = nil) {
            self.name = name
            self.timestamp = timestamp
            self.resolves = resolves
            self.starts = starts
            self.type = .stepSleepUntil
        }

        private init(
            name: String,
            timestamp: String,
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil.TypeValue,
            resolves: Double?,
            starts: Double?
        ) {
            self.name = name
            self.timestamp = timestamp
            self.type = type
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepRunner: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config6
        public var name: String
        public var options: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.TypeValue
        public var resolves: Double?
        public var starts: Double?

        public init(
            config: Cloudflare.Config6,
            name: String,
            options: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options,
            resolves: Double? = nil,
            starts: Double? = nil
        ) {
            self.config = config
            self.name = name
            self.options = options
            self.resolves = resolves
            self.starts = starts
            self.type = .stepRunner
        }

        private init(
            config: Cloudflare.Config6,
            name: String,
            options: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.Options,
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner.TypeValue,
            resolves: Double?,
            starts: Double?
        ) {
            self.config = config
            self.name = name
            self.options = options
            self.type = type
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepDynamic: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic.TypeValue
        public var entrypoint: String?
        public var isolationKey: String?
        public var resolves: Double?
        public var starts: Double?

        public init(name: String, nodes: [JSON], entrypoint: String? = nil, isolationKey: String? = nil, resolves: Double? = nil, starts: Double? = nil) {
            self.name = name
            self.nodes = nodes
            self.entrypoint = entrypoint
            self.isolationKey = isolationKey
            self.resolves = resolves
            self.starts = starts
            self.type = .stepDynamic
        }

        private init(
            name: String,
            nodes: [JSON],
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic.TypeValue,
            entrypoint: String?,
            isolationKey: String?,
            resolves: Double?,
            starts: Double?
        ) {
            self.name = name
            self.nodes = nodes
            self.type = type
            self.entrypoint = entrypoint
            self.isolationKey = isolationKey
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Loop: Hashable, Sendable, JSON.Coded {
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop.TypeValue

        public init(nodes: [JSON]) {
            self.nodes = nodes
            self.type = .loop
        }

        private init(nodes: [JSON], type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop.TypeValue) {
            self.nodes = nodes
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parallel: Hashable, Sendable, JSON.Coded {
        public var kind: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.Kind
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.TypeValue

        public init(kind: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.Kind, nodes: [JSON]) {
            self.kind = kind
            self.nodes = nodes
            self.type = .parallel
        }

        private init(
            kind: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.Kind,
            nodes: [JSON],
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel.TypeValue
        ) {
            self.kind = kind
            self.nodes = nodes
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake)
    public struct Try: Hashable, Sendable, JSON.Coded {
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try.TypeValue
        public var catchBlock: Cloudflare.CatchBlock?
        public var finallyBlock: Cloudflare.CatchBlock?
        public var tryBlock: Cloudflare.CatchBlock?

        public init(catchBlock: Cloudflare.CatchBlock? = nil, finallyBlock: Cloudflare.CatchBlock? = nil, tryBlock: Cloudflare.CatchBlock? = nil) {
            self.catchBlock = catchBlock
            self.finallyBlock = finallyBlock
            self.tryBlock = tryBlock
            self.type = .`try`
        }

        private init(
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try.TypeValue,
            catchBlock: Cloudflare.CatchBlock?,
            finallyBlock: Cloudflare.CatchBlock?,
            tryBlock: Cloudflare.CatchBlock?
        ) {
            self.type = type
            self.catchBlock = catchBlock
            self.finallyBlock = finallyBlock
            self.tryBlock = tryBlock
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Block: Hashable, Sendable, JSON.Coded {
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block.TypeValue

        public init(nodes: [JSON]) {
            self.nodes = nodes
            self.type = .block
        }

        private init(nodes: [JSON], type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block.TypeValue) {
            self.nodes = nodes
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct If: Hashable, Sendable, JSON.Coded {
        public var branches: [Cloudflare.Branches]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If.TypeValue

        public init(branches: [Cloudflare.Branches]) {
            self.branches = branches
            self.type = .`if`
        }

        private init(branches: [Cloudflare.Branches], type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If.TypeValue) {
            self.branches = branches
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Switch: Hashable, Sendable, JSON.Coded {
        public var branches: [Cloudflare.Branches]
        public var discriminant: String
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch.TypeValue

        public init(branches: [Cloudflare.Branches], discriminant: String) {
            self.branches = branches
            self.discriminant = discriminant
            self.type = .`switch`
        }

        private init(branches: [Cloudflare.Branches], discriminant: String, type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch.TypeValue) {
            self.branches = branches
            self.discriminant = discriminant
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var functions: [String: Cloudflare.Functions2]
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start.TypeValue
        public var payload: Cloudflare.Payload?

        public init(className: String, functions: [String: Cloudflare.Functions2], nodes: [JSON], payload: Cloudflare.Payload? = nil) {
            self.className = className
            self.functions = functions
            self.nodes = nodes
            self.payload = payload
            self.type = .start
        }

        private init(
            className: String,
            functions: [String: Cloudflare.Functions2],
            nodes: [JSON],
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start.TypeValue,
            payload: Cloudflare.Payload?
        ) {
            self.className = className
            self.functions = functions
            self.nodes = nodes
            self.type = type
            self.payload = payload
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCall: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall.TypeValue
        public var resolves: Double?
        public var starts: Double?

        public init(name: String, resolves: Double? = nil, starts: Double? = nil) {
            self.name = name
            self.resolves = resolves
            self.starts = starts
            self.type = .functionCall
        }

        private init(name: String, type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall.TypeValue, resolves: Double?, starts: Double?) {
            self.name = name
            self.type = type
            self.resolves = resolves
            self.starts = starts
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionDef: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var nodes: [JSON]
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef.TypeValue

        public init(name: String, nodes: [JSON]) {
            self.name = name
            self.nodes = nodes
            self.type = .functionDef
        }

        private init(name: String, nodes: [JSON], type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef.TypeValue) {
            self.name = name
            self.nodes = nodes
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Break: Hashable, Sendable, JSON.Coded {
        public var kind: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.Kind
        public let type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.TypeValue

        public init(kind: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.Kind) {
            self.kind = kind
            self.type = .`break`
        }

        private init(
            kind: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.Kind,
            type: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break.TypeValue
        ) {
            self.kind = kind
            self.type = type
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case stepSleep(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleep)
        indirect case stepDo(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDo)
        indirect case stepWaitForEvent(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepWaitForEvent)
        indirect case stepSleepUntil(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepSleepUntil)
        indirect case stepRunner(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepRunner)
        indirect case stepDynamic(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.StepDynamic)
        indirect case loop(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Loop)
        indirect case parallel(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Parallel)
        indirect case `try`(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Try)
        indirect case block(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Block)
        indirect case `if`(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.If)
        indirect case `switch`(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Switch)
        indirect case start(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Start)
        indirect case functionCall(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionCall)
        indirect case functionDef(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.FunctionDef)
        indirect case `break`(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes.Break)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var functions: [String: Cloudflare.Functions2]
        public var nodes: [CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes]
        public var payload: Cloudflare.Payload?

        public init(
            className: String,
            functions: [String: Cloudflare.Functions2],
            nodes: [CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow.Nodes],
            payload: Cloudflare.Payload? = nil
        ) {
            self.className = className
            self.functions = functions
            self.nodes = nodes
            self.payload = payload
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Graph: Hashable, Sendable, JSON.Coded {
        public var version: Double
        public var workflow: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow

        public init(version: Double, workflow: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph.Workflow) {
            self.version = version
            self.workflow = workflow
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var graph: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph?

        public init(
            className: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            graph: CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get.Result.Graph? = nil
        ) {
            self.className = className
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.workflowId = workflowId
            self.graph = graph
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
