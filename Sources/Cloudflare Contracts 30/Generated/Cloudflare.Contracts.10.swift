public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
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
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var dag: CloudflareContracts30.Accounts.Workflows.Versions.Dag { get }
            var graph: CloudflareContracts30.Accounts.Workflows.Versions.Graph { get }
            func list(
                accountId: String,
                workflowName: String,
                _ query: CloudflareContracts30.Accounts.Workflows.Versions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Reply.List
            func get(
                accountId: String,
                workflowName: String,
                versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workflows/concurrency/{}")
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "versions"
        HTTP.Query.form(CloudflareContracts30.Accounts.Workflows.Versions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Versions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Versions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "versions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: [Cloudflare.Result51]
        public let success: CloudflareContracts30.Accounts.Workflows.Versions.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: [Cloudflare.Result51], resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: [Cloudflare.Result51],
            success: CloudflareContracts30.Accounts.Workflows.Versions.Reply.List.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.Result51
        public let success: CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.Result51, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.Result51,
            success: CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Versions.Reply.List.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Versions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            var concurrency: CloudflareContracts30.Accounts.Workflows.Concurrency { get }
            var settings: CloudflareContracts30.Accounts.Workflows.Settings { get }
            var instances: CloudflareContracts30.Accounts.Workflows.Instances { get }
            var versions: CloudflareContracts30.Accounts.Workflows.Versions { get }
            func list(accountId: String, _ query: CloudflareContracts30.Accounts.Workflows.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Reply.List
            func get(accountId: String, workflowName: String) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Reply.Get
            func replace(
                accountId: String,
                workflowName: String,
                _ request: CloudflareContracts30.Accounts.Workflows.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Reply.Replace
            func delete(accountId: String, workflowName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteConcurrencyKeyReply
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows"
        HTTP.Query.form(CloudflareContracts30.Accounts.Workflows.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workflows/concurrency", "client/v4/accounts/{}/workflows/settings")
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorDeleteConcurrencyKeyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorDeleteConcurrencyKeyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var search: String?

        public init(perPage: Int64? = nil, page: Int64? = nil, search: String? = nil) {
            self.perPage = perPage
            self.page = page
            self.search = search
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var scriptName: String
        public var concurrency: Cloudflare.Concurrency?
        public var defaultRetention: Cloudflare.DefaultRetention2?
        public var jurisdiction: CloudflareContracts30.Accounts.Workflows.Request.Replace.Jurisdiction?
        public var limits: Cloudflare.Limits3?
        public var schedules: [CloudflareContracts30.Accounts.Workflows.Request.Replace.Schedules]?

        public init(
            className: String,
            scriptName: String,
            concurrency: Cloudflare.Concurrency? = nil,
            defaultRetention: Cloudflare.DefaultRetention2? = nil,
            jurisdiction: CloudflareContracts30.Accounts.Workflows.Request.Replace.Jurisdiction? = nil,
            limits: Cloudflare.Limits3? = nil,
            schedules: [CloudflareContracts30.Accounts.Workflows.Request.Replace.Schedules]? = nil
        ) {
            self.className = className
            self.scriptName = scriptName
            self.concurrency = concurrency
            self.defaultRetention = defaultRetention
            self.jurisdiction = jurisdiction
            self.limits = limits
            self.schedules = schedules
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: [Cloudflare.Result48]
        public let success: CloudflareContracts30.Accounts.Workflows.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: [Cloudflare.Result48], resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: [Cloudflare.Result48],
            success: CloudflareContracts30.Accounts.Workflows.Reply.List.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.Result48
        public let success: CloudflareContracts30.Accounts.Workflows.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.Result48, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.Result48,
            success: CloudflareContracts30.Accounts.Workflows.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result,
            success: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Reply.List.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Request.Replace.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Request.Replace {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedules: Hashable, Sendable, JSON.Coded {
        public var cron: String

        public init(cron: String) {
            self.cron = cron
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Workflows.Reply.Replace.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isDeleted: Double
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var scriptName: String
        public var terminatorRunning: Double
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var jurisdiction: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result.Jurisdiction?
        public var triggeredOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            className: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isDeleted: Double,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            scriptName: String,
            terminatorRunning: Double,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            jurisdiction: CloudflareContracts30.Accounts.Workflows.Reply.Replace.Result.Jurisdiction? = nil,
            triggeredOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.className = className
            self.createdOn = createdOn
            self.id = id
            self.isDeleted = isDeleted
            self.modifiedOn = modifiedOn
            self.name = name
            self.scriptName = scriptName
            self.terminatorRunning = terminatorRunning
            self.versionId = versionId
            self.jurisdiction = jurisdiction
            self.triggeredOn = triggeredOn
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
