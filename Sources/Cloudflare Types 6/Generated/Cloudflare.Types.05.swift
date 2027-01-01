public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostBatchBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: String
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(result: String, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply.Result
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(result: Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply.Result, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: String

        public init(id: String, status: String) {
            self.id = id
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostContentBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta2
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?
        public var result: String?

        public init(meta: Cloudflare.Meta2, success: Bool, errors: [Cloudflare.Errors3]? = nil, result: String? = nil) {
            self.meta = meta
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply.Result
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(result: Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply.Result, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var message: String

        public init(jobId: String, message: String) {
            self.jobId = jobId
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        @Named("devtoolsFrontendUrl")
        public var devtoolsFrontendUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: String
        public var options: Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply.Options
        @Named("webSocketDebuggerUrl")
        public var webSocketDebuggerUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            devtoolsFrontendUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: String,
            options: Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply.Options,
            webSocketDebuggerUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.devtoolsFrontendUrl = devtoolsFrontendUrl
            self.id = id
            self.options = options
            self.webSocketDebuggerUrl = webSocketDebuggerUrl
        }
    }
}

extension Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply.Options.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "devtools": .devtools
            case "tab": .tab
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .devtools: "devtools"
        case .tab: "tab"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply.Options {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case devtools
        case tab
        case full
        case other(String)
    }
}

extension Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply.Options.Mode
        public var guardrails: Cloudflare.Guardrails3?

        public init(mode: Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply.Options.Mode, guardrails: Cloudflare.Guardrails3? = nil) {
            self.mode = mode
            self.guardrails = guardrails
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostJsonBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta2
        public var result: [String: JSON]
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(meta: Cloudflare.Meta2, result: [String: JSON], success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.meta = meta
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostLinksBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta2
        public var result: [String]
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(meta: Cloudflare.Meta2, result: [String], success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.meta = meta
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetRecordingBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BrapiGetRecordingBrowserRenderingDeprecatedReply.Result
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(result: Cloudflare.BrapiGetRecordingBrowserRenderingDeprecatedReply.Result, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiGetRecordingBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var duration: Double
        public var events: [String: [[String: JSON]]]
        @Named("sessionId")
        public var sessionId: String

        public init(duration: Double, events: [String: [[String: JSON]]], sessionId: String) {
            self.duration = duration
            self.events = events
            self.sessionId = sessionId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostScrapeBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta2
        public var result: [Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.Result]
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(meta: Cloudflare.Meta2, result: [Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.Result], success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.meta = meta
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var attributes: [Cloudflare.Attributes]
        public var height: Double
        public var html: String
        public var left: Double
        public var text: String
        public var top: Double
        public var width: Double

        public init(attributes: [Cloudflare.Attributes], height: Double, html: String, left: Double, text: String, top: Double, width: Double) {
            self.attributes = attributes
            self.height = height
            self.html = html
            self.left = left
            self.text = text
            self.top = top
            self.width = width
        }
    }
}

extension Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var results: Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.Result.Results
        public var selector: String

        public init(results: Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.Result.Results, selector: String) {
            self.results = results
            self.selector = selector
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply2: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostScriptBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result
        public let success: Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Success
        public var meta: Cloudflare.Meta3?

        public init(result: Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result, meta: Cloudflare.Meta3? = nil) {
            self.result = result
            self.meta = meta
            self.success = .`true`
        }

        private init(result: Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result, success: Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Success, meta: Cloudflare.Meta3?) {
            self.result = result
            self.success = success
            self.meta = meta
        }
    }
}

extension Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Success {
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

extension Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Result.List])
        case other(JSON)
    }
}

extension Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsBuildResponse: Hashable, Sendable, JSON.Coded {
        public var buildOutcome: Cloudflare.BuildsBuildResponse.BuildOutcome?
        public var buildTriggerMetadata: Cloudflare.BuildsBuildTriggerMetadataResponse?
        public var buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deployHook: Cloudflare.BuildsBuildResponse.DeployHook?
        public var initializingOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pullRequest: Cloudflare.BuildsBuildResponse.PullRequest?
        public var runningOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.BuildsBuildResponse.Status?
        public var stoppedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trigger: Cloudflare.BuildsBuildResponse.Trigger?

        @inline(never)
        public init(
            buildOutcome: Cloudflare.BuildsBuildResponse.BuildOutcome? = nil,
            buildTriggerMetadata: Cloudflare.BuildsBuildTriggerMetadataResponse? = nil,
            buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployHook: Cloudflare.BuildsBuildResponse.DeployHook? = nil,
            initializingOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pullRequest: Cloudflare.BuildsBuildResponse.PullRequest? = nil,
            runningOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.BuildsBuildResponse.Status? = nil,
            stoppedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trigger: Cloudflare.BuildsBuildResponse.Trigger? = nil
        ) {
            self.buildOutcome = buildOutcome
            self.buildTriggerMetadata = buildTriggerMetadata
            self.buildUuid = buildUuid
            self.createdOn = createdOn
            self.deployHook = deployHook
            self.initializingOn = initializingOn
            self.modifiedOn = modifiedOn
            self.previewUrl = previewUrl
            self.pullRequest = pullRequest
            self.runningOn = runningOn
            self.status = status
            self.stoppedOn = stoppedOn
            self.trigger = trigger
        }
    }
}

extension Cloudflare.BuildsBuildResponse.BuildOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "fail": .fail
            case "skipped": .skipped
            case "cancelled": .cancelled
            case "terminated": .terminated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .fail: "fail"
        case .skipped: "skipped"
        case .cancelled: "cancelled"
        case .terminated: "terminated"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsBuildResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "initializing": .initializing
            case "running": .running
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .initializing: "initializing"
        case .running: "running"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsBuildResponse {
    public enum BuildOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case fail
        case skipped
        case cancelled
        case terminated
        case other(String)
    }
}

extension Cloudflare.BuildsBuildResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHook: Hashable, Sendable, JSON.Coded {
        public var deployHookName: String?

        public init(deployHookName: String? = nil) {
            self.deployHookName = deployHookName
        }
    }
}

extension Cloudflare.BuildsBuildResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var closedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            closedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.closedOn = closedOn
            self.createdOn = createdOn
            self.pullRequestUrl = pullRequestUrl
        }
    }
}

extension Cloudflare.BuildsBuildResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case initializing
        case running
        case stopped
        case other(String)
    }
}

extension Cloudflare.BuildsBuildResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var branchExcludes: [String]?
        public var branchIncludes: [String]?
        public var buildCachingEnabled: Bool?
        public var buildCommand: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deployCommand: String?
        public var externalScriptId: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var repoConnection: Cloudflare.BuildsUpsertRepoConnectionResponse?
        public var rootDirectory: String?
        public var triggerName: String?
        public var triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            branchExcludes: [String]? = nil,
            branchIncludes: [String]? = nil,
            buildCachingEnabled: Bool? = nil,
            buildCommand: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployCommand: String? = nil,
            externalScriptId: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            repoConnection: Cloudflare.BuildsUpsertRepoConnectionResponse? = nil,
            rootDirectory: String? = nil,
            triggerName: String? = nil,
            triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.branchExcludes = branchExcludes
            self.branchIncludes = branchIncludes
            self.buildCachingEnabled = buildCachingEnabled
            self.buildCommand = buildCommand
            self.createdOn = createdOn
            self.deletedOn = deletedOn
            self.deployCommand = deployCommand
            self.externalScriptId = externalScriptId
            self.modifiedOn = modifiedOn
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.repoConnection = repoConnection
            self.rootDirectory = rootDirectory
            self.triggerName = triggerName
            self.triggerUuid = triggerUuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsAPIResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: JSON
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: JSON, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsTriggerResponse: Hashable, Sendable, JSON.Coded {
        public var branchExcludes: [String]?
        public var branchIncludes: [String]?
        public var buildCachingEnabled: Bool?
        public var buildCommand: String?
        public var buildTokenName: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deployCommand: String?
        public var externalScriptId: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var repoConnection: Cloudflare.BuildsUpsertRepoConnectionResponse?
        public var rootDirectory: String?
        public var triggerName: String?
        public var triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            branchExcludes: [String]? = nil,
            branchIncludes: [String]? = nil,
            buildCachingEnabled: Bool? = nil,
            buildCommand: String? = nil,
            buildTokenName: String? = nil,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployCommand: String? = nil,
            externalScriptId: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            repoConnection: Cloudflare.BuildsUpsertRepoConnectionResponse? = nil,
            rootDirectory: String? = nil,
            triggerName: String? = nil,
            triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.branchExcludes = branchExcludes
            self.branchIncludes = branchIncludes
            self.buildCachingEnabled = buildCachingEnabled
            self.buildCommand = buildCommand
            self.buildTokenName = buildTokenName
            self.buildTokenUuid = buildTokenUuid
            self.createdOn = createdOn
            self.deletedOn = deletedOn
            self.deployCommand = deployCommand
            self.externalScriptId = externalScriptId
            self.modifiedOn = modifiedOn
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.repoConnection = repoConnection
            self.rootDirectory = rootDirectory
            self.triggerName = triggerName
            self.triggerUuid = triggerUuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsBuildSeedRepoInput: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var provider: Cloudflare.BuildsBuildSeedRepoInput.Provider
        public var repository: String
        public var branch: String?
        public var files: [Cloudflare.BuildsBuildSeedRepoInputFile]?
        public var path: String?

        public init(
            owner: String,
            provider: Cloudflare.BuildsBuildSeedRepoInput.Provider,
            repository: String,
            branch: String? = nil,
            files: [Cloudflare.BuildsBuildSeedRepoInputFile]? = nil,
            path: String? = nil
        ) {
            self.owner = owner
            self.provider = provider
            self.repository = repository
            self.branch = branch
            self.files = files
            self.path = path
        }
    }
}

extension Cloudflare.BuildsBuildSeedRepoInput.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsBuildSeedRepoInput {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var autoBuild: Bool?
        public var autoDelete: Bool?
        public var branch: String?
        public var previewId: String?
        public var settings: Cloudflare.BuildsWorkerBuildSettings?

        public init(autoBuild: Bool? = nil, autoDelete: Bool? = nil, branch: String? = nil, previewId: String? = nil, settings: Cloudflare.BuildsWorkerBuildSettings? = nil) {
            self.autoBuild = autoBuild
            self.autoDelete = autoDelete
            self.branch = branch
            self.previewId = previewId
            self.settings = settings
        }
    }
}

extension Cloudflare {
    public enum BuildsCreateWorkerGitRepositoryInput: Hashable, Sendable, JSON.Coded {
        indirect case buildsCreateWorkerGitRepositoryFunfettiInput(Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput)
        indirect case buildsCreateWorkerGitRepositoryGrantInput(Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput)
        case other(JSON)
    }
}

extension Cloudflare.BuildsCreateWorkerGitRepositoryInput {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && (json["provider_type"] == .string("gitlab_internal") || json["provider_type"] == .string("origin")) {
                    return .buildsCreateWorkerGitRepositoryGrantInput(try Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput.coder.parse(json: json))
                }
                if json.isObject && (json["provider_type"] == .string("github") || json["provider_type"] == .string("gitlab")) {
                    return .buildsCreateWorkerGitRepositoryFunfettiInput(try Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .buildsCreateWorkerGitRepositoryFunfettiInput(let value): try Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput.coder.json(value)
                case .buildsCreateWorkerGitRepositoryGrantInput(let value): try Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsWorkerResponse: Hashable, Sendable, JSON.Coded {
        public var gitRepository: Cloudflare.BuildsWorkerGitRepository?
        public var previewsBaseConfig: Cloudflare.BuildsWorkerBuildSettings?
        public var previewsEnabled: Bool?
        public var productionSettings: Cloudflare.BuildsWorkerBuildSettings?
        public var scriptTag: String?

        public init(
            gitRepository: Cloudflare.BuildsWorkerGitRepository? = nil,
            previewsBaseConfig: Cloudflare.BuildsWorkerBuildSettings? = nil,
            previewsEnabled: Bool? = nil,
            productionSettings: Cloudflare.BuildsWorkerBuildSettings? = nil,
            scriptTag: String? = nil
        ) {
            self.gitRepository = gitRepository
            self.previewsBaseConfig = previewsBaseConfig
            self.previewsEnabled = previewsEnabled
            self.productionSettings = productionSettings
            self.scriptTag = scriptTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsSubscriptionV2: Hashable, Sendable, JSON.Coded {
        public var app: Cloudflare.BillSubsSubscriptionV2.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: Cloudflare.BillSubsSubscriptionV2.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: Cloudflare.BillSubsSubscriptionV2.State?
        public var zone: Cloudflare.BillSubsSubscriptionV2.Zone?

        public init(
            app: Cloudflare.BillSubsSubscriptionV2.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: Cloudflare.BillSubsSubscriptionV2.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: Cloudflare.BillSubsSubscriptionV2.State? = nil,
            zone: Cloudflare.BillSubsSubscriptionV2.Zone? = nil
        ) {
            self.app = app
            self.componentValues = componentValues
            self.currency = currency
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.frequency = frequency
            self.id = id
            self.price = price
            self.ratePlan = ratePlan
            self.state = state
            self.zone = zone
        }
    }
}

extension Cloudflare.BillSubsSubscriptionV2.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly": .weekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsSubscriptionV2.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Trial": .trial
            case "Provisioned": .provisioned
            case "Paid": .paid
            case "AwaitingPayment": .awaitingPayment
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "Expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trial: "Trial"
        case .provisioned: "Provisioned"
        case .paid: "Paid"
        case .awaitingPayment: "AwaitingPayment"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .expired: "Expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsSubscriptionV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension Cloudflare.BillSubsSubscriptionV2 {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension Cloudflare.BillSubsSubscriptionV2 {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trial
        case provisioned
        case paid
        case awaitingPayment
        case cancelled
        case failed
        case expired
        case other(String)
    }
}

extension Cloudflare.BillSubsSubscriptionV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zone: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteEventTagDeleteReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AigConfigDeleteGatewayLogsReply
        public var success: Bool

        public init(result: Cloudflare.AigConfigDeleteGatewayLogsReply, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}
