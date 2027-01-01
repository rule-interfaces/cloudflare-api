public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts17.Accounts.D1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Database: Database.Interface, Sendable {
        public protocol Interface {
            var timeTravel: CloudflareContracts17.Accounts.D1.Database.TimeTravel { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.D1.Database.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.D1.Database.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Create
            func get(
                accountId: String,
                databaseId: String,
                _ query: CloudflareContracts17.Accounts.D1.Database.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Get
            func replace(
                accountId: String,
                databaseId: String,
                _ request: CloudflareContracts17.Accounts.D1.Database.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Replace
            func update(
                accountId: String,
                databaseId: String,
                _ request: CloudflareContracts17.Accounts.D1.Database.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Update
            func delete(accountId: String, databaseId: String) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Delete
            func export(
                accountId: String,
                databaseId: String,
                _ request: CloudflareContracts17.Accounts.D1.Database.Request.Export
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply>
            func `import`(
                accountId: String,
                databaseId: String,
                _ request: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply>
            func query(accountId: String, databaseId: String, _ request: Cloudflare.D1BatchQuery) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Query
            func raw(accountId: String, databaseId: String, _ request: Cloudflare.D1BatchQuery) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Raw
            func undelete(
                accountId: String,
                databaseId: String,
                _ request: CloudflareContracts17.Accounts.D1.Database.Request.Undelete
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Undelete
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Database.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/database"
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Database.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Database.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Database.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Database.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Database.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "export"
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Database.Request.Export.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "import"
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "query"
        HTTP.Body.json(Cloudflare.D1BatchQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Query.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Query.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Raw: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "raw"
        HTTP.Body.json(Cloudflare.D1BatchQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Raw.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Raw.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Undelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "undelete"
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Database.Request.Undelete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.Reply.Undelete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Undelete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var page: Int64?
        public var perPage: Int64?
        public var fields: Cloudflare.Joined<CloudflareContracts17.Accounts.D1.Database.Request.ListQuery.FieldsValue>?

        public init(name: String? = nil, page: Int64? = nil, perPage: Int64? = nil, fields: Cloudflare.Joined<CloudflareContracts17.Accounts.D1.Database.Request.ListQuery.FieldsValue>? = nil) {
            self.name = name
            self.page = page
            self.perPage = perPage
            self.fields = fields
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var jurisdiction: CloudflareContracts17.Accounts.D1.Database.Request.Create.Jurisdiction?
        public var primaryLocationHint: CloudflareContracts17.Accounts.D1.Database.Request.Create.PrimaryLocationHint?
        public var readReplication: Cloudflare.D1ReadReplicationDetailsForRequest?

        public init(
            name: String,
            jurisdiction: CloudflareContracts17.Accounts.D1.Database.Request.Create.Jurisdiction? = nil,
            primaryLocationHint: CloudflareContracts17.Accounts.D1.Database.Request.Create.PrimaryLocationHint? = nil,
            readReplication: Cloudflare.D1ReadReplicationDetailsForRequest? = nil
        ) {
            self.name = name
            self.jurisdiction = jurisdiction
            self.primaryLocationHint = primaryLocationHint
            self.readReplication = readReplication
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Cloudflare.Joined<CloudflareContracts17.Accounts.D1.Database.Request.GetQuery.FieldsValue>?

        public init(fields: Cloudflare.Joined<CloudflareContracts17.Accounts.D1.Database.Request.GetQuery.FieldsValue>? = nil) {
            self.fields = fields
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var readReplication: Cloudflare.D1ReadReplicationDetailsForRequest

        public init(readReplication: Cloudflare.D1ReadReplicationDetailsForRequest) {
            self.readReplication = readReplication
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var readReplication: Cloudflare.D1ReadReplicationDetailsForRequest?

        public init(readReplication: Cloudflare.D1ReadReplicationDetailsForRequest? = nil) {
            self.readReplication = readReplication
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        public let outputFormat: CloudflareContracts17.Accounts.D1.Database.Request.Export.OutputFormat
        public var currentBookmark: String?
        public var dumpOptions: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions?

        public init(currentBookmark: String? = nil, dumpOptions: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions? = nil) {
            self.currentBookmark = currentBookmark
            self.dumpOptions = dumpOptions
            self.outputFormat = .polling
        }

        private init(
            outputFormat: CloudflareContracts17.Accounts.D1.Database.Request.Export.OutputFormat,
            currentBookmark: String?,
            dumpOptions: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions?
        ) {
            self.outputFormat = outputFormat
            self.currentBookmark = currentBookmark
            self.dumpOptions = dumpOptions
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    public enum ImportBody: Hashable, Sendable, JSON.Coded {
        indirect case `init`(CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init)
        indirect case ingest(CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest)
        indirect case poll(CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll)
        case other(JSON)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Undelete: Hashable, Sendable, JSON.Coded {
        public var newName: String?

        public init(newName: String? = nil) {
            self.newName = newName
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.List.Success
        public var result: [Cloudflare.D1DatabaseResponse]
        public var resultInfo: Cloudflare.ResultInfo3?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.D1DatabaseResponse], resultInfo: Cloudflare.ResultInfo3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.List.Success,
            result: [Cloudflare.D1DatabaseResponse],
            resultInfo: Cloudflare.ResultInfo3?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Create.Success
        public var result: Cloudflare.D1DatabaseDetailsResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1DatabaseDetailsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Create.Success,
            result: Cloudflare.D1DatabaseDetailsResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Get.Success
        public var result: Cloudflare.D1DatabaseDetailsResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1DatabaseDetailsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Get.Success,
            result: Cloudflare.D1DatabaseDetailsResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Replace.Success
        public var result: Cloudflare.D1DatabaseDetailsResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1DatabaseDetailsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Replace.Success,
            result: Cloudflare.D1DatabaseDetailsResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Update.Success
        public var result: Cloudflare.D1DatabaseDetailsResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1DatabaseDetailsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Update.Success,
            result: Cloudflare.D1DatabaseDetailsResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: CloudflareContracts17.Accounts.D1.Database.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Success
        public var result: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Success,
            result: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportAccepted: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.Success
        public var result: CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.Success,
            result: CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    public enum ExportReply: Hashable, Sendable {
        case ok(CloudflareContracts17.Accounts.D1.Database.Reply.Export)
        case accepted(CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Success
        public var result: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Success,
            result: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportAccepted: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.Success
        public var result: CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.Success,
            result: CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    public enum ImportReply: Hashable, Sendable {
        case ok(CloudflareContracts17.Accounts.D1.Database.Reply.Import)
        case accepted(CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Query.Success
        public var result: [Cloudflare.D1QueryResultResponse]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.D1QueryResultResponse]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Query.Success,
            result: [Cloudflare.D1QueryResultResponse]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raw: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Raw.Success
        public var result: [Cloudflare.D1RawResultResponse]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.D1RawResultResponse]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Raw.Success,
            result: [Cloudflare.D1RawResultResponse]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Undelete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.Reply.Undelete.Success
        public var result: Cloudflare.D1DatabaseDetailsResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1DatabaseDetailsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.Reply.Undelete.Success,
            result: Cloudflare.D1DatabaseDetailsResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ListQuery.FieldsValue {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ListQuery {
    public enum FieldsValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case uuid
        case name
        case createdAt = "created_at"
        case version
        case jurisdiction
        case numTables = "num_tables"
        case fileSize = "file_size"
        case recommendationCount = "recommendation_count"
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.List.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Create.Jurisdiction {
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

extension CloudflareContracts17.Accounts.D1.Database.Request.Create.PrimaryLocationHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wnam": .wnam
            case "enam": .enam
            case "weur": .weur
            case "eeur": .eeur
            case "apac": .apac
            case "oc": .oc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "wnam"
        case .enam: "enam"
        case .weur: "weur"
        case .eeur: "eeur"
        case .apac: "apac"
        case .oc: "oc"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Create {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Create {
    public enum PrimaryLocationHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weur
        case eeur
        case apac
        case oc
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Create.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.GetQuery.FieldsValue {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.GetQuery {
    public enum FieldsValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case uuid
        case name
        case createdAt = "created_at"
        case version
        case jurisdiction
        case numTables = "num_tables"
        case fileSize = "file_size"
        case runningInRegion = "running_in_region"
        case readReplication = "read_replication"
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Get.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Replace.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Update.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Delete.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions.Compatibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "d1": .d1
            case "sqlite3_cli_only": .sqlite3CliOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .d1: "d1"
        case .sqlite3CliOnly: "sqlite3_cli_only"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions {
    public enum Compatibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case d1
        case sqlite3CliOnly
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Export.OutputFormat {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Export {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DumpOptions: Hashable, Sendable, JSON.Coded {
        public var compatibility: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions.Compatibility?
        public var noData: Bool?
        public var noSchema: Bool?
        public var tables: [String]?

        public init(compatibility: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions.Compatibility? = nil, noData: Bool? = nil, noSchema: Bool? = nil, tables: [String]? = nil) {
            self.compatibility = compatibility
            self.noData = noData
            self.noSchema = noSchema
            self.tables = tables
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.Export {
    public enum OutputFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case polling
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Export.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultValue: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        public var signedUrl: String?

        public init(filename: String? = nil, signedUrl: String? = nil) {
            self.filename = filename
            self.signedUrl = signedUrl
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case error
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Export {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Export {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var atBookmark: String?
        public var error: String?
        public var messages: [String]?
        public var result: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result.ResultValue?
        public var status: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result.Status?
        public var success: Bool?
        public var type: String?

        public init(
            atBookmark: String? = nil,
            error: String? = nil,
            messages: [String]? = nil,
            result: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result.ResultValue? = nil,
            status: CloudflareContracts17.Accounts.D1.Database.Reply.Export.Result.Status? = nil,
            success: Bool? = nil,
            type: String? = nil
        ) {
            self.atBookmark = atBookmark
            self.error = error
            self.messages = messages
            self.result = result
            self.status = status
            self.success = success
            self.type = type
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var atBookmark: String?
        public var messages: [String]?
        public var status: String?
        public var success: Bool?
        public var type: String?

        public init(atBookmark: String? = nil, messages: [String]? = nil, status: String? = nil, success: Bool? = nil, type: String? = nil) {
            self.atBookmark = atBookmark
            self.messages = messages
            self.status = status
            self.success = success
            self.type = type
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Export.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Export.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.ExportAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `init`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ingest
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("ingest") { return .ingest(try CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("init") { return .`init`(try CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("poll") { return .poll(try CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`init`(let value): try CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init.coder.json(value)
                case .ingest(let value): try CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest.coder.json(value)
                case .poll(let value): try CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Init: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init.Action
        public var etag: String

        public init(etag: String) {
            self.etag = etag
            self.action = .`init`
        }

        private init(action: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Init.Action, etag: String) {
            self.action = action
            self.etag = etag
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ingest: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest.Action
        public var etag: String
        public var filename: String

        public init(etag: String, filename: String) {
            self.etag = etag
            self.filename = filename
            self.action = .ingest
        }

        private init(action: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Ingest.Action, etag: String, filename: String) {
            self.action = action
            self.etag = etag
            self.filename = filename
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Request.ImportBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Poll: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll.Action
        public var currentBookmark: String

        public init(currentBookmark: String) {
            self.currentBookmark = currentBookmark
            self.action = .poll
        }

        private init(action: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody.Poll.Action, currentBookmark: String) {
            self.action = action
            self.currentBookmark = currentBookmark
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Import.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultValue: Hashable, Sendable, JSON.Coded {
        public var finalBookmark: String?
        public var meta: Cloudflare.D1QueryMeta?
        public var numQueries: Double?

        public init(finalBookmark: String? = nil, meta: Cloudflare.D1QueryMeta? = nil, numQueries: Double? = nil) {
            self.finalBookmark = finalBookmark
            self.meta = meta
            self.numQueries = numQueries
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case error
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Import {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Import {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var atBookmark: String?
        public var error: String?
        public var filename: String?
        public var messages: [String]?
        public var result: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result.ResultValue?
        public var status: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result.Status?
        public var success: Bool?
        public var type: String?
        public var uploadUrl: String?

        public init(
            atBookmark: String? = nil,
            error: String? = nil,
            filename: String? = nil,
            messages: [String]? = nil,
            result: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result.ResultValue? = nil,
            status: CloudflareContracts17.Accounts.D1.Database.Reply.Import.Result.Status? = nil,
            success: Bool? = nil,
            type: String? = nil,
            uploadUrl: String? = nil
        ) {
            self.atBookmark = atBookmark
            self.error = error
            self.filename = filename
            self.messages = messages
            self.result = result
            self.status = status
            self.success = success
            self.type = type
            self.uploadUrl = uploadUrl
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var atBookmark: String?
        public var messages: [String]?
        public var status: String?
        public var success: Bool?
        public var type: String?

        public init(atBookmark: String? = nil, messages: [String]? = nil, status: String? = nil, success: Bool? = nil, type: String? = nil) {
            self.atBookmark = atBookmark
            self.messages = messages
            self.status = status
            self.success = success
            self.type = type
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Import.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.Import.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.Reply.ImportAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Query.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Query {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Raw.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Raw {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.Reply.Undelete.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.Reply.Undelete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
