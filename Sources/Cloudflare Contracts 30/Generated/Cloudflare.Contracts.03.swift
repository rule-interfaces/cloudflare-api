public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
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

extension CloudflareContracts30.Accounts.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Concurrency: Concurrency.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts30.Accounts.Workflows.Concurrency.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List
            func create(accountId: String, _ request: CloudflareContracts30.Accounts.Workflows.Concurrency.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.WorCreateConcurrencyKeyReply
            func get(accountId: String, keyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get
            func update(
                accountId: String,
                keyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.Workflows.Concurrency.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorCreateConcurrencyKeyReply
            func delete(accountId: String, keyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteConcurrencyKeyReply
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows/concurrency"
        HTTP.Query.form(CloudflareContracts30.Accounts.Workflows.Concurrency.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workflows/concurrency"
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Concurrency.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorCreateConcurrencyKeyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorCreateConcurrencyKeyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows/concurrency"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workflows/concurrency"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Concurrency.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorCreateConcurrencyKeyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorCreateConcurrencyKeyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workflows/concurrency"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorDeleteConcurrencyKeyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorDeleteConcurrencyKeyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Request {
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

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var name: String
        public var grouped: Bool?

        public init(limit: Int64, name: String, grouped: Bool? = nil) {
            self.limit = limit
            self.name = name
            self.grouped = grouped
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var limit: Int64

        public init(limit: Int64) {
            self.limit = limit
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: [Cloudflare.Result49]
        public let success: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: [Cloudflare.Result49], resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: [Cloudflare.Result49],
            success: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Result,
            success: CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencingWorkflows: Hashable, Sendable, JSON.Coded {
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workflowName: String

        public init(versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workflowName: String) {
            self.versionId = versionId
            self.workflowName = workflowName
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var grouped: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var limit: Int64
        public var name: String
        public var referencingWorkflows: [CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Result.ReferencingWorkflows]

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            grouped: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            limit: Int64,
            name: String,
            referencingWorkflows: [CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get.Result.ReferencingWorkflows]
        ) {
            self.createdOn = createdOn
            self.grouped = grouped
            self.id = id
            self.limit = limit
            self.name = name
            self.referencingWorkflows = referencingWorkflows
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorGetWorkflowSettingsReply
            func update(accountId: String, _ request: CloudflareContracts30.Accounts.Workflows.Settings.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.WorGetWorkflowSettingsReply
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Settings: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workflows/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorGetWorkflowSettingsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorGetWorkflowSettingsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workflows/settings"
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorGetWorkflowSettingsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorGetWorkflowSettingsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Settings {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultRetention: Cloudflare.DefaultRetention2?

        public init(defaultRetention: Cloudflare.DefaultRetention2? = nil) {
            self.defaultRetention = defaultRetention
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                workflowName: String,
                _ request: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workflows"
        \.workflowName
        "instances/batch/delete"
        HTTP.Body.json(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var instances: [String]

        public init(instances: [String]) {
            self.instances = instances
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Result
        public let success: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Result,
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
            result: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Result,
            success: CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Success,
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var id: String
        public var message: String

        public init(code: Double, id: String, message: String) {
            self.code = code
            self.id = id
            self.message = message
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Success {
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

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: [Cloudflare.Result18]
        public var errors: [CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Result.Errors]

        public init(deleted: [Cloudflare.Result18], errors: [CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create.Result.Errors]) {
            self.deleted = deleted
            self.errors = errors
        }
    }
}

extension CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
