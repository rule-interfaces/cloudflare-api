public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var indicators: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators { get }
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TargetIndustries: TargetIndustries.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.TargetIndustries: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.TargetIndustries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "targetIndustries"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dataset: Dataset.Interface, Sendable {
        public protocol Interface {
            var empty: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty { get }
            var create: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create { get }
            var events: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Events { get }
            var indicatorTypes: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes { get }
            var indicators: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators { get }
            var permissions: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions { get }
            var tags: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags { get }
            var targetIndustries: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.TargetIndustries { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.List]
            func get(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply
            func update(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply
            func updateDatasetId(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.UpdateDatasetId
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply
            func delete(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Delete
            func copy(
                accountId: String,
                datasetId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.CopyQuery,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Copy
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Copy
            func move(
                accountId: String,
                datasetId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.MoveQuery,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Move
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Move
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.ListQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/dataset/create")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Update.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.UpdateDatasetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.UpdateDatasetId.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "copy"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.CopyQuery.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Copy.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "move"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.MoveQuery.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Move.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeDeleted")
        public var includeDeleted: Bool?

        public init(includeDeleted: Bool? = nil) {
            self.includeDeleted = includeDeleted
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("isPublic")
        public var isPublic: Bool
        public var name: String

        public init(isPublic: Bool, name: String) {
            self.isPublic = isPublic
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDatasetId: Hashable, Sendable, JSON.Coded {
        @Named("isPublic")
        public var isPublic: Bool
        public var name: String

        public init(isPublic: Bool, name: String) {
            self.isPublic = isPublic
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        @Named("keepRawData")
        public var keepRawData: Bool?

        public init(keepRawData: Bool? = nil) {
            self.keepRawData = keepRawData
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        @Named("destDatasetId")
        public var destDatasetId: String
        @Named("eventIds")
        public var eventIds: [String]

        public init(destDatasetId: String, eventIds: [String]) {
            self.destDatasetId = destDatasetId
            self.eventIds = eventIds
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MoveQuery: Hashable, Sendable, Form.Coded {
        @Named("keepRawData")
        public var keepRawData: Bool?

        public init(keepRawData: Bool? = nil) {
            self.keepRawData = keepRawData
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        @Named("destDatasetId")
        public var destDatasetId: String
        @Named("eventIds")
        public var eventIds: [String]

        public init(destDatasetId: String, eventIds: [String]) {
            self.destDatasetId = destDatasetId
            self.eventIds = eventIds
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("indicatorWriteMode")
        public var indicatorWriteMode: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.List.IndicatorWriteMode
        @Named("isAnalytics")
        public var isAnalytics: Bool
        @Named("isPublic")
        public var isPublic: Bool
        public var name: String
        public var uuid: String
        @Named("deletedAt")
        public var deletedAt: String?

        public init(
            indicatorWriteMode: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.List.IndicatorWriteMode,
            isAnalytics: Bool,
            isPublic: Bool,
            name: String,
            uuid: String,
            deletedAt: String? = nil
        ) {
            self.indicatorWriteMode = indicatorWriteMode
            self.isAnalytics = isAnalytics
            self.isPublic = isPublic
            self.name = name
            self.uuid = uuid
            self.deletedAt = deletedAt
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uuid: String

        public init(name: String, uuid: String) {
            self.name = name
            self.uuid = uuid
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        public var copied: Double
        @Named("indicatorsCopied")
        public var indicatorsCopied: Double
        @Named("relationshipsCopied")
        public var relationshipsCopied: Double
        @Named("insertFailures")
        public var insertFailures: [Cloudflare.InsertFailures]?

        public init(copied: Double, indicatorsCopied: Double, relationshipsCopied: Double, insertFailures: [Cloudflare.InsertFailures]? = nil) {
            self.copied = copied
            self.indicatorsCopied = indicatorsCopied
            self.relationshipsCopied = relationshipsCopied
            self.insertFailures = insertFailures
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        @Named("indicatorsCopied")
        public var indicatorsCopied: Double
        public var moved: Double
        @Named("relationshipsCopied")
        public var relationshipsCopied: Double
        @Named("deletionFailures")
        public var deletionFailures: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Move.DeletionFailures]?
        @Named("insertFailures")
        public var insertFailures: [Cloudflare.InsertFailures]?

        public init(
            indicatorsCopied: Double,
            moved: Double,
            relationshipsCopied: Double,
            deletionFailures: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Move.DeletionFailures]? = nil,
            insertFailures: [Cloudflare.InsertFailures]? = nil
        ) {
            self.indicatorsCopied = indicatorsCopied
            self.moved = moved
            self.relationshipsCopied = relationshipsCopied
            self.deletionFailures = deletionFailures
            self.insertFailures = insertFailures
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.List.IndicatorWriteMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read_only": .readOnly
            case "create_only": .createOnly
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readOnly: "read_only"
        case .createOnly: "create_only"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.List {
    public enum IndicatorWriteMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readOnly
        case createOnly
        case full
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Move {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletionFailures: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        public var reason: String

        public init(datasetId: String, reason: String) {
            self.datasetId = datasetId
            self.reason = reason
        }
    }
}
