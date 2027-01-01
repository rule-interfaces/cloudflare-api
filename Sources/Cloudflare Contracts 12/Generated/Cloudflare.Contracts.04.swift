public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var chunks: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks { get }
            var download: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Download { get }
            var logs: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs { get }
            func list(
                accountId: String,
                namespace: String,
                id: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.List
            func create(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create
            func replace(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply
            func get(accountId: String, namespace: String, id: String, itemId: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply
            func update(
                accountId: String,
                namespace: String,
                id: String,
                itemId: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply
            func delete(
                accountId: String,
                namespace: String,
                id: String,
                itemId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        HTTP.Body.multipart(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        \.itemId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        \.itemId
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        \.itemId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var sortBy: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.SortBy?
        public var status: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.Status?
        public var source: String?
        public var metadataFilter: String?
        public var itemId: String?
        public var key: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            sortBy: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.SortBy? = nil,
            status: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.Status? = nil,
            source: String? = nil,
            metadataFilter: String? = nil,
            itemId: String? = nil,
            key: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.sortBy = sortBy
            self.status = status
            self.source = source
            self.metadataFilter = metadataFilter
            self.itemId = itemId
            self.key = key
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var metadata: String?
        public var waitForCompletion: Bool?

        public init(file: HTTP.Body.Multipart.File, metadata: String? = nil, waitForCompletion: Bool? = nil) {
            self.file = file
            self.metadata = metadata
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let nextAction: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace.NextAction
        public var waitForCompletion: Bool?

        public init(key: String, waitForCompletion: Bool? = nil) {
            self.key = key
            self.waitForCompletion = waitForCompletion
            self.nextAction = .index
        }

        private init(key: String, nextAction: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace.NextAction, waitForCompletion: Bool?) {
            self.key = key
            self.nextAction = nextAction
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let nextAction: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update.NextAction
        public var waitForCompletion: Bool?

        public init(waitForCompletion: Bool? = nil) {
            self.waitForCompletion = waitForCompletion
            self.nextAction = .index
        }

        private init(nextAction: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update.NextAction, waitForCompletion: Bool?) {
            self.nextAction = nextAction
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result22]
        public var resultInfo: Cloudflare.ResultInfo9
        public var success: Bool

        public init(result: [Cloudflare.Result22], resultInfo: Cloudflare.ResultInfo9, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case modifiedAt = "modified_at"
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case running
        case completed
        case error
        case skipped
        case outdated
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, metadata: values.metadata, waitForCompletion: values.waitForCompletion)
    }

    public var values: Values { .init(metadata: metadata, waitForCompletion: waitForCompletion) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: String?
        public var waitForCompletion: Bool?

        public init(metadata: String? = nil, waitForCompletion: Bool? = nil) {
            self.metadata = metadata
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.NextAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX": .index
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .index: "INDEX"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "completed": .completed
            case "error": .error
            case "skipped": .skipped
            case "outdated": .outdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .completed: "completed"
        case .error: "error"
        case .skipped: "skipped"
        case .outdated: "outdated"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.Code {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.ExpectedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "datetime": .datetime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .datetime: "datetime"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customMetadataValueNotIndexed = "custom_metadata_value_not_indexed"
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed {
    public enum ExpectedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case datetime
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable.Code {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customMetadataFieldNotFilterable = "custom_metadata_field_not_filterable"
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("custom_metadata_value_not_indexed") {
                    return .customMetadataValueNotIndexed(
                        try CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.coder.parse(json: json)
                    )
                }
                if json.isObject && json["code"] == .string("custom_metadata_field_not_filterable") {
                    return .customMetadataFieldNotFilterable(
                        try CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customMetadataValueNotIndexed(let value):
                    try CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.coder.json(value)

                case .customMetadataFieldNotFilterable(let value):
                    try CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomMetadataValueNotIndexed: Hashable, Sendable, JSON.Coded {
        public let code: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.Code
        public var expectedType: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.ExpectedType
        public var field: String

        public init(expectedType: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.ExpectedType, field: String) {
            self.expectedType = expectedType
            self.field = field
            self.code = .customMetadataValueNotIndexed
        }

        private init(
            code: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.Code,
            expectedType: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed.ExpectedType,
            field: String
        ) {
            self.code = code
            self.expectedType = expectedType
            self.field = field
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomMetadataFieldNotFilterable: Hashable, Sendable, JSON.Coded {
        public let code: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable.Code
        public var field: String

        public init(field: String) {
            self.field = field
            self.code = .customMetadataFieldNotFilterable
        }

        private init(code: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable.Code, field: String) {
            self.code = code
            self.field = field
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result {
    public enum NextAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case delete
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case completed
        case error
        case skipped
        case outdated
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result {
    public enum Warnings: Hashable, Sendable, JSON.Coded {
        indirect case customMetadataValueNotIndexed(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataValueNotIndexed)
        indirect case customMetadataFieldNotFilterable(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings.CustomMetadataFieldNotFilterable)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var checksum: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var key: String
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var namespace: String
        public var status: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Status
        public var chunksCount: Int64?
        public var error: String?
        public var fileSize: Double?
        public var metadata: [String: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Metadata]?
        public var nextAction: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.NextAction?
        public var sourceId: String?
        public var warnings: [CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings]?

        public init(
            checksum: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            key: String,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            namespace: String,
            status: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Status,
            chunksCount: Int64? = nil,
            error: String? = nil,
            fileSize: Double? = nil,
            metadata: [String: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Metadata]? = nil,
            nextAction: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.NextAction? = nil,
            sourceId: String? = nil,
            warnings: [CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create.Result.Warnings]? = nil
        ) {
            self.checksum = checksum
            self.createdAt = createdAt
            self.id = id
            self.key = key
            self.lastSeenAt = lastSeenAt
            self.namespace = namespace
            self.status = status
            self.chunksCount = chunksCount
            self.error = error
            self.fileSize = fileSize
            self.metadata = metadata
            self.nextAction = nextAction
            self.sourceId = sourceId
            self.warnings = warnings
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace.NextAction {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace {
    public enum NextAction: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case index = "INDEX"
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update.NextAction {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update {
    public enum NextAction: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case index = "INDEX"
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}
