public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    public struct McpPortalsApiPortalToolCallTimeseriesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result
        public var success: Bool

        public init(result: Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.ResponseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            case "cached": .cached
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .cached: "cached"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case other(String)
    }
}

extension Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result {
    public enum ResponseStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case cached
        case all
        case other(String)
    }
}

extension Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var day: String

        public init(count: Int64, day: String) {
            self.count = count
            self.day = day
        }
    }
}

extension Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var aggregate: Bool
        public var end: Int64
        public var granularity: Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.Granularity
        public var responseStatus: Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.ResponseStatus
        public var series: [Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.Series]
        public var start: Int64
        public var total: Int64
        public var tz: String

        public init(
            aggregate: Bool,
            end: Int64,
            granularity: Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.Granularity,
            responseStatus: Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.ResponseStatus,
            series: [Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Result.Series],
            start: Int64,
            total: Int64,
            tz: String
        ) {
            self.aggregate = aggregate
            self.end = end
            self.granularity = granularity
            self.responseStatus = responseStatus
            self.series = series
            self.start = start
            self.total = total
            self.tz = tz
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Models: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var providers: [String]?

        public init(model: String, providers: [String]? = nil) {
            self.model = model
            self.providers = providers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otel: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var authorization: String?
        public var contentType: Cloudflare.Otel.ContentType?

        public init(headers: [String: String], url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, authorization: String? = nil, contentType: Cloudflare.Otel.ContentType? = nil) {
            self.headers = headers
            self.url = url
            self.authorization = authorization
            self.contentType = contentType
        }
    }
}

extension Cloudflare.Otel.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "protobuf": .protobuf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .protobuf: "protobuf"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Otel {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case protobuf
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var content: Cloudflare.Messages.Content
        public var role: Cloudflare.Messages.Role
        @Rest
        public var additional: [String: JSON]

        public init(content: Cloudflare.Messages.Content, role: Cloudflare.Messages.Role, additional: [String: JSON] = [:]) {
            self.content = content
            self.role = role
            self.additional = additional
        }
    }
}

extension Cloudflare.Messages.Content.List.Text.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Messages.Content.List.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Cloudflare.Messages.Content.List.ImageUrl.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Messages.Content.List.ImageUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrlValue: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Cloudflare.Messages.Content.List.ImageUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension Cloudflare.Messages.Content.List.File.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Messages.Content.List.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileValue: Hashable, Sendable, JSON.Coded {
        public var filename: String
        public var fileData: String?
        public var fileId: String?

        public init(filename: String, fileData: String? = nil, fileId: String? = nil) {
            self.filename = filename
            self.fileData = fileData
            self.fileId = fileId
        }
    }
}

extension Cloudflare.Messages.Content.List.File {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Cloudflare.Messages.Content.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try Cloudflare.Messages.Content.List.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .imageUrl(try Cloudflare.Messages.Content.List.ImageUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .file(try Cloudflare.Messages.Content.List.File.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Cloudflare.Messages.Content.List.Text.coder.json(value)
                case .imageUrl(let value): try Cloudflare.Messages.Content.List.ImageUrl.coder.json(value)
                case .file(let value): try Cloudflare.Messages.Content.List.File.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Messages.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Cloudflare.Messages.Content.List.Text.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: Cloudflare.Messages.Content.List.Text.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Cloudflare.Messages.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var imageUrl: Cloudflare.Messages.Content.List.ImageUrl.ImageUrlValue
        public let type: Cloudflare.Messages.Content.List.ImageUrl.TypeValue

        public init(imageUrl: Cloudflare.Messages.Content.List.ImageUrl.ImageUrlValue) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: Cloudflare.Messages.Content.List.ImageUrl.ImageUrlValue, type: Cloudflare.Messages.Content.List.ImageUrl.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension Cloudflare.Messages.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var file: Cloudflare.Messages.Content.List.File.FileValue
        public let type: Cloudflare.Messages.Content.List.File.TypeValue

        public init(file: Cloudflare.Messages.Content.List.File.FileValue) {
            self.file = file
            self.type = .file
        }

        private init(file: Cloudflare.Messages.Content.List.File.FileValue, type: Cloudflare.Messages.Content.List.File.TypeValue) {
            self.file = file
            self.type = type
        }
    }
}

extension Cloudflare.Messages.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.Messages.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.Messages.Content.List.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Messages.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(Cloudflare.Messages.Content.List.Text)
        indirect case imageUrl(Cloudflare.Messages.Content.List.ImageUrl)
        indirect case file(Cloudflare.Messages.Content.List.File)
        case other(JSON)
    }
}

extension Cloudflare.Messages.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "developer": .developer
            case "user": .user
            case "assistant": .assistant
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .developer: "developer"
        case .user: "user"
        case .assistant: "assistant"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Messages {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cloudflare.Messages.Content.List])
        indirect case empty(String)
        case other(JSON)
    }
}

extension Cloudflare.Messages {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case developer
        case user
        case assistant
        case tool
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexMethod: Hashable, Sendable, JSON.Coded {
        public var keyword: Bool
        public var vector: Bool

        public init(keyword: Bool, vector: Bool) {
            self.keyword = keyword
            self.vector = vector
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexingOptions: Hashable, Sendable, JSON.Coded {
        public var fileSummary: Bool?
        public var keywordTokenizer: Cloudflare.IndexingOptions.KeywordTokenizer?
        public var useOcr: Bool?

        public init(fileSummary: Bool? = nil, keywordTokenizer: Cloudflare.IndexingOptions.KeywordTokenizer? = nil, useOcr: Bool? = nil) {
            self.fileSummary = fileSummary
            self.keywordTokenizer = keywordTokenizer
            self.useOcr = useOcr
        }
    }
}

extension Cloudflare.IndexingOptions.KeywordTokenizer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "porter": .porter
            case "trigram": .trigram
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .porter: "porter"
        case .trigram: "trigram"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IndexingOptions {
    public enum KeywordTokenizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case porter
        case trigram
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var metadata: JSON?
        public var timestamp: Double?

        public init(key: String, metadata: JSON? = nil, timestamp: Double? = nil) {
            self.key = key
            self.metadata = metadata
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mcp: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var disabled: Bool?

        public init(description: String? = nil, disabled: Bool? = nil) {
            self.description = description
            self.disabled = disabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input2: Hashable, Sendable, JSON.Coded {
        @Named("additionalProperties")
        public var additionalProperties: Bool
        public var description: String
        public var type: String

        public init(additionalProperties: Bool, description: String, type: String) {
            self.additionalProperties = additionalProperties
            self.description = description
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCompactionUpdateParams: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.R2DataCatalogCompactionUpdateParams.State?
        public var targetSizeMb: Cloudflare.R2DataCatalogCompactionUpdateParams.TargetSizeMb?

        public init(state: Cloudflare.R2DataCatalogCompactionUpdateParams.State? = nil, targetSizeMb: Cloudflare.R2DataCatalogCompactionUpdateParams.TargetSizeMb? = nil) {
            self.state = state
            self.targetSizeMb = targetSizeMb
        }
    }
}

extension Cloudflare.R2DataCatalogCompactionUpdateParams.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCompactionUpdateParams.TargetSizeMb {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "64": ._64
            case "128": ._128
            case "256": ._256
            case "512": ._512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._64: "64"
        case ._128: "128"
        case ._256: "256"
        case ._512: "512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCompactionUpdateParams {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogCompactionUpdateParams {
    public enum TargetSizeMb: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _64
        case _128
        case _256
        case _512
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogSnapshotExpirationUpdateParams: Hashable, Sendable, JSON.Coded {
        public var maxSnapshotAge: String?
        public var minSnapshotsToKeep: Int64?
        public var state: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams.State?

        public init(maxSnapshotAge: String? = nil, minSnapshotsToKeep: Int64? = nil, state: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams.State? = nil) {
            self.maxSnapshotAge = maxSnapshotAge
            self.minSnapshotsToKeep = minSnapshotsToKeep
            self.state = state
        }
    }
}

extension Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogTableCompactionUpdateParams: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.R2DataCatalogTableCompactionUpdateParams.State?
        public var targetSizeMb: Cloudflare.R2DataCatalogTableCompactionUpdateParams.TargetSizeMb?

        public init(state: Cloudflare.R2DataCatalogTableCompactionUpdateParams.State? = nil, targetSizeMb: Cloudflare.R2DataCatalogTableCompactionUpdateParams.TargetSizeMb? = nil) {
            self.state = state
            self.targetSizeMb = targetSizeMb
        }
    }
}

extension Cloudflare.R2DataCatalogTableCompactionUpdateParams.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogTableCompactionUpdateParams.TargetSizeMb {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "64": ._64
            case "128": ._128
            case "256": ._256
            case "512": ._512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._64: "64"
        case ._128: "128"
        case ._256: "256"
        case ._512: "512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogTableCompactionUpdateParams {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogTableCompactionUpdateParams {
    public enum TargetSizeMb: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _64
        case _128
        case _256
        case _512
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogQueueMaintenanceResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var queued: Bool
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(message: String, queued: Bool, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.message = message
            self.queued = queued
            self.requestId = requestId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalogCredentialRequest: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension Cloudflare.R2DataCatalogCatalogCredentialRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalogActivationResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var catalogUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, catalogUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.name = name
            self.catalogUri = catalogUri
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options2: Hashable, Sendable, JSON.Coded {
        @Named("excludePatterns")
        public var excludePatterns: [String]?
        @Named("includeExternalLinks")
        public var includeExternalLinks: Bool?
        @Named("includePatterns")
        public var includePatterns: [String]?
        @Named("includeSubdomains")
        public var includeSubdomains: Bool?

        public init(excludePatterns: [String]? = nil, includeExternalLinks: Bool? = nil, includePatterns: [String]? = nil, includeSubdomains: Bool? = nil) {
            self.excludePatterns = excludePatterns
            self.includeExternalLinks = includeExternalLinks
            self.includePatterns = includePatterns
            self.includeSubdomains = includeSubdomains
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indicators: Hashable, Sendable, JSON.Coded {
        @Named("indicatorType")
        public var indicatorType: String
        public var value: String

        public init(indicatorType: String, value: String) {
            self.indicatorType = indicatorType
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var uuid: String
        @Named("accountTag")
        public var accountTag: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountId: String,
            uuid: String,
            accountTag: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountId = accountId
            self.uuid = uuid
            self.accountTag = accountTag
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDatasetCreateReply: Hashable, Sendable, JSON.Coded {
        @Named("isAnalytics")
        public var isAnalytics: Bool
        @Named("isPublic")
        public var isPublic: Bool
        public var name: String
        public var uuid: String

        public init(isAnalytics: Bool, isPublic: Bool, name: String, uuid: String) {
            self.isAnalytics = isAnalytics
            self.isPublic = isPublic
            self.name = name
            self.uuid = uuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        @Named("pageSize")
        public var pageSize: Int64
        @Named("totalCount")
        public var totalCount: Double
        @Named("totalPages")
        public var totalPages: Double

        public init(page: Int64, pageSize: Int64, totalCount: Double, totalPages: Double) {
            self.page = page
            self.pageSize = pageSize
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertFailures: Hashable, Sendable, JSON.Coded {
        public var index: Double
        public var reason: String

        public init(index: Double, reason: String) {
            self.index = index
            self.reason = reason
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEventGraphQLReply: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var errors: [JSON]?

        public init(data: JSON? = nil, errors: [JSON]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties2: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var type: String

        public init(description: String, type: String) {
            self.description = description
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEventRawUpdateReply: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        public var id: String

        public init(data: JSON, id: String) {
            self.data = data
            self.id = id
        }
    }
}

extension Cloudflare {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case object(Cloudflare.Priority.Object)
        case other(JSON)
    }
}

extension Cloudflare.Priority {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["value"]) { return .object(try Cloudflare.Priority.Object.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .object(let value): try Cloudflare.Priority.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Priority {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var confidence: Int64?
        public var tlp: String?

        public init(value: Double, confidence: Int64? = nil, tlp: String? = nil) {
            self.value = value
            self.confidence = confidence
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostInsertDomainQueryReply: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var success: Bool
        public var queryId: Int64?

        public init(message: String, success: Bool, queryId: Int64? = nil) {
            self.message = message
            self.success = success
            self.queryId = queryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Notice: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var id: Double
        public var status: Cloudflare.Notice.Status
        @Named("createdAt")
        public var createdAt: String?
        @Named("matchId")
        public var matchId: Double?
        @Named("matchType")
        public var matchType: Cloudflare.Notice.MatchType?
        @Named("queryId")
        public var queryId: Double?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            domain: String,
            id: Double,
            status: Cloudflare.Notice.Status,
            createdAt: String? = nil,
            matchId: Double? = nil,
            matchType: Cloudflare.Notice.MatchType? = nil,
            queryId: Double? = nil,
            updatedAt: String? = nil
        ) {
            self.domain = domain
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.matchId = matchId
            self.matchType = matchType
            self.queryId = queryId
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.Notice.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logo": .logo
            case "domain": .domain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logo: "logo"
        case .domain: "domain"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Notice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "sent": .sent
            case "resolved": .resolved
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .sent: "sent"
        case .resolved: "resolved"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Notice {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logo
        case domain
        case other(String)
    }
}

extension Cloudflare.Notice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case sent
        case resolved
        case expired
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PostLetterTemplateCreateReply: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var category: String
        public var id: String
        public var name: String
        public var source: Cloudflare.PostLetterTemplateCreateReply.Source
        @Named("createdAt")
        public var createdAt: String?
        public var description: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            body: String,
            category: String,
            id: String,
            name: String,
            source: Cloudflare.PostLetterTemplateCreateReply.Source,
            createdAt: String? = nil,
            description: String? = nil,
            updatedAt: String? = nil
        ) {
            self.body = body
            self.category = category
            self.id = id
            self.name = name
            self.source = source
            self.createdAt = createdAt
            self.description = description
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.PostLetterTemplateCreateReply.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostLetterTemplateCreateReply {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDismissMatchReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PostDismissMatchReply.Result
        public var success: Bool

        public init(result: Cloudflare.PostDismissMatchReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.PostDismissMatchReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var dismissed: Bool
        public var domainId: Int64
        public var queryId: Int64

        public init(dismissed: Bool, domainId: Int64, queryId: Int64) {
            self.dismissed = dismissed
            self.domainId = domainId
            self.queryId = queryId
        }
    }
}
