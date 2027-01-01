public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipCreateAppReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: Cloudflare.FlagshipApp
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: Cloudflare.FlagshipApp, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveConfigResponse: Hashable, Sendable, JSON.Coded {
        public var caching: Cloudflare.HyperdriveHyperdriveCachingResponse
        public var id: String
        public var name: String
        public var origin: Cloudflare.HyperdriveHyperdriveOriginFull
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var integration: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mtls: Cloudflare.HyperdriveHyperdriveMtls?
        public var originConnectionLimit: Int64?
        public var restartedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startupOptions: [String: String]?

        public init(
            caching: Cloudflare.HyperdriveHyperdriveCachingResponse,
            id: String,
            name: String,
            origin: Cloudflare.HyperdriveHyperdriveOriginFull,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            integration: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
            originConnectionLimit: Int64? = nil,
            restartedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startupOptions: [String: String]? = nil
        ) {
            self.caching = caching
            self.id = id
            self.name = name
            self.origin = origin
            self.createdOn = createdOn
            self.integration = integration
            self.modifiedOn = modifiedOn
            self.mtls = mtls
            self.originConnectionLimit = originConnectionLimit
            self.restartedOn = restartedOn
            self.startupOptions = startupOptions
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgres": .postgres
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgres: "postgres"
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveConfigResponse.Integration {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case planetscale
    }
}

extension Cloudflare.HyperdriveHyperdriveConfigResponse.Integration {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgres
        case postgresql
        case mysql
        case other(String)
    }
}

extension Cloudflare.HyperdriveHyperdriveConfigResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var databaseBranchName: String
        public var databaseName: String
        public var organizationName: String
        public let provider: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Provider
        public var scheme: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Scheme
        public var customDatabaseName: String?

        public init(
            databaseBranchName: String,
            databaseName: String,
            organizationName: String,
            scheme: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Scheme,
            customDatabaseName: String? = nil
        ) {
            self.databaseBranchName = databaseBranchName
            self.databaseName = databaseName
            self.organizationName = organizationName
            self.scheme = scheme
            self.customDatabaseName = customDatabaseName
            self.provider = .planetscale
        }

        private init(
            databaseBranchName: String,
            databaseName: String,
            organizationName: String,
            provider: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Provider,
            scheme: Cloudflare.HyperdriveHyperdriveConfigResponse.Integration.Scheme,
            customDatabaseName: String?
        ) {
            self.databaseBranchName = databaseBranchName
            self.databaseName = databaseName
            self.organizationName = organizationName
            self.provider = provider
            self.scheme = scheme
            self.customDatabaseName = customDatabaseName
        }
    }
}

extension Cloudflare {
    public enum HyperdriveHyperdriveCaching: Hashable, Sendable, JSON.Coded {
        indirect case hyperdriveHyperdriveCachingDisabled(Cloudflare.HyperdriveHyperdriveCachingDisabled)
        indirect case hyperdriveHyperdriveCachingEnabled(Cloudflare.HyperdriveHyperdriveCachingEnabled)
        case other(JSON)
    }
}

extension Cloudflare.HyperdriveHyperdriveCaching {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hyperdriveHyperdriveCachingDisabled(try Cloudflare.HyperdriveHyperdriveCachingDisabled.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .hyperdriveHyperdriveCachingEnabled(try Cloudflare.HyperdriveHyperdriveCachingEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hyperdriveHyperdriveCachingDisabled(let value): try Cloudflare.HyperdriveHyperdriveCachingDisabled.coder.json(value)
                case .hyperdriveHyperdriveCachingEnabled(let value): try Cloudflare.HyperdriveHyperdriveCachingEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCreateScope: Hashable, Sendable, JSON.Coded {
        public var key: JSON
        public var objects: [Cloudflare.IamCreateResourceGroupScopeScopeObject]

        public init(key: JSON, objects: [Cloudflare.IamCreateResourceGroupScopeScopeObject]) {
            self.key = key
            self.objects = objects
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImagesConfig
        public let success: Cloudflare.ImagesImagesConfigResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImagesConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImagesConfig, success: Cloudflare.ImagesImagesConfigResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImagesConfigResponse.Success {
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

extension Cloudflare.ImagesImagesConfigResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageDirectUploadResponseV1: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImageDirectUploadResponseV1.Result
        public let success: Cloudflare.ImagesImageDirectUploadResponseV1.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImageDirectUploadResponseV1.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImageDirectUploadResponseV1.Result,
            success: Cloudflare.ImagesImageDirectUploadResponseV1.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageDirectUploadResponseV1.Success {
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

extension Cloudflare.ImagesImageDirectUploadResponseV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("uploadURL")
        public var uploadUrl: String?

        public init(id: String? = nil, uploadUrl: String? = nil) {
            self.id = id
            self.uploadUrl = uploadUrl
        }
    }
}

extension Cloudflare.ImagesImageDirectUploadResponseV1 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: JSON
        public let success: Cloudflare.ImagesDeletedResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: JSON, success: Cloudflare.ImagesDeletedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesDeletedResponse.Success {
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

extension Cloudflare.ImagesDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImage
        public let success: Cloudflare.ImagesImageResponseSingle.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImage) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImage, success: Cloudflare.ImagesImageResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageResponseSingle.Success {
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

extension Cloudflare.ImagesImageResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageDirectUploadResponseV2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImageDirectUploadResponseV2.Result
        public let success: Cloudflare.ImagesImageDirectUploadResponseV2.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImageDirectUploadResponseV2.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImageDirectUploadResponseV2.Result,
            success: Cloudflare.ImagesImageDirectUploadResponseV2.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageDirectUploadResponseV2.Success {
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

extension Cloudflare.ImagesImageDirectUploadResponseV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("uploadURL")
        public var uploadUrl: String?

        public init(id: String? = nil, uploadUrl: String? = nil) {
            self.id = id
            self.uploadUrl = uploadUrl
        }
    }
}

extension Cloudflare.ImagesImageDirectUploadResponseV2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesMetadataKeysResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesMetadataKeysResponse.Result
        public let success: Cloudflare.ImagesMetadataKeysResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesMetadataKeysResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesMetadataKeysResponse.Result,
            success: Cloudflare.ImagesMetadataKeysResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesMetadataKeysResponse.Success {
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

extension Cloudflare.ImagesMetadataKeysResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var keys: [String]
        public var truncated: Bool

        public init(keys: [String], truncated: Bool) {
            self.keys = keys
            self.truncated = truncated
        }
    }
}

extension Cloudflare.ImagesMetadataKeysResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigrationSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitMigration
        public let success: Cloudflare.ImagesSourcingkitMigrationSingleResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitMigration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitMigration,
            success: Cloudflare.ImagesSourcingkitMigrationSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationSingleResponse.Success {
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

extension Cloudflare.ImagesSourcingkitMigrationSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigrationProgressResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result
        public let success: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result,
            success: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "success": .success
            case "error": .error
            case "aborted": .aborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .success: "success"
        case .error: "error"
        case .aborted: "aborted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case success
        case error
        case aborted
        case other(String)
    }
}

extension Cloudflare.ImagesSourcingkitMigrationProgressResponse.Success {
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

extension Cloudflare.ImagesSourcingkitMigrationProgressResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("endedAt")
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("importErrorsCount")
        public var importErrorsCount: Int64?
        @Named("importSuccessCount")
        public var importSuccessCount: Int64?
        @Named("isAccurate")
        public var isAccurate: Bool?
        @Named("scannedCount")
        public var scannedCount: Int64?
        @Named("skippedConflictCount")
        public var skippedConflictCount: Int64?
        @Named("skippedExcludedContentTypeCount")
        public var skippedExcludedContentTypeCount: Int64?
        @Named("skippedInvalidMediaCount")
        public var skippedInvalidMediaCount: Int64?
        @Named("skippedInvalidNameCount")
        public var skippedInvalidNameCount: Int64?
        @Named("skippedOversizeCount")
        public var skippedOversizeCount: Int64?
        @Named("skippedStorageClassCount")
        public var skippedStorageClassCount: Int64?
        @Named("skippedUnsupportedContentTypeCount")
        public var skippedUnsupportedContentTypeCount: Int64?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result.Status?

        public init(
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            importErrorsCount: Int64? = nil,
            importSuccessCount: Int64? = nil,
            isAccurate: Bool? = nil,
            scannedCount: Int64? = nil,
            skippedConflictCount: Int64? = nil,
            skippedExcludedContentTypeCount: Int64? = nil,
            skippedInvalidMediaCount: Int64? = nil,
            skippedInvalidNameCount: Int64? = nil,
            skippedOversizeCount: Int64? = nil,
            skippedStorageClassCount: Int64? = nil,
            skippedUnsupportedContentTypeCount: Int64? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.ImagesSourcingkitMigrationProgressResponse.Result.Status? = nil
        ) {
            self.endedAt = endedAt
            self.importErrorsCount = importErrorsCount
            self.importSuccessCount = importSuccessCount
            self.isAccurate = isAccurate
            self.scannedCount = scannedCount
            self.skippedConflictCount = skippedConflictCount
            self.skippedExcludedContentTypeCount = skippedExcludedContentTypeCount
            self.skippedInvalidMediaCount = skippedInvalidMediaCount
            self.skippedInvalidNameCount = skippedInvalidNameCount
            self.skippedOversizeCount = skippedOversizeCount
            self.skippedStorageClassCount = skippedStorageClassCount
            self.skippedUnsupportedContentTypeCount = skippedUnsupportedContentTypeCount
            self.startedAt = startedAt
            self.status = status
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationProgressResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigrationLogListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitMigrationLogListResponse.Result
        public let success: Cloudflare.ImagesSourcingkitMigrationLogListResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitMigrationLogListResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitMigrationLogListResponse.Result,
            success: Cloudflare.ImagesSourcingkitMigrationLogListResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationLogListResponse.Success {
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

extension Cloudflare.ImagesSourcingkitMigrationLogListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var logs: [Cloudflare.ImagesSourcingkitMigrationLog]?

        public init(logs: [Cloudflare.ImagesSourcingkitMigrationLog]? = nil) {
            self.logs = logs
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationLogListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigrationListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitMigrationListResponse.Result
        public let success: Cloudflare.ImagesSourcingkitMigrationListResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitMigrationListResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitMigrationListResponse.Result,
            success: Cloudflare.ImagesSourcingkitMigrationListResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationListResponse.Success {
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

extension Cloudflare.ImagesSourcingkitMigrationListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var migrations: [Cloudflare.ImagesSourcingkitMigration]?

        public init(migrations: [Cloudflare.ImagesSourcingkitMigration]? = nil) {
            self.migrations = migrations
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigrationCreateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitMigration
        public let success: Cloudflare.ImagesSourcingkitMigrationCreateResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitMigration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitMigration,
            success: Cloudflare.ImagesSourcingkitMigrationCreateResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationCreateResponse.Success {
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

extension Cloudflare.ImagesSourcingkitMigrationCreateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitConnectivityCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result
        public let success: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result,
            success: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result.ConnectivityStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result {
    public enum ConnectivityStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case error
        case other(String)
    }
}

extension Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Success {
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

extension Cloudflare.ImagesSourcingkitConnectivityCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var code: String?
        @Named("connectivityStatus")
        public var connectivityStatus: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result.ConnectivityStatus?
        public var reason: String?

        public init(code: String? = nil, connectivityStatus: Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Result.ConnectivityStatus? = nil, reason: String? = nil) {
            self.code = code
            self.connectivityStatus = connectivityStatus
            self.reason = reason
        }
    }
}

extension Cloudflare.ImagesSourcingkitConnectivityCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitSourceListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitSourceListResponse.Result
        public let success: Cloudflare.ImagesSourcingkitSourceListResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitSourceListResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitSourceListResponse.Result,
            success: Cloudflare.ImagesSourcingkitSourceListResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitSourceListResponse.Success {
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

extension Cloudflare.ImagesSourcingkitSourceListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var sources: [Cloudflare.ImagesSourcingkitSource]?

        public init(sources: [Cloudflare.ImagesSourcingkitSource]? = nil) {
            self.sources = sources
        }
    }
}

extension Cloudflare.ImagesSourcingkitSourceListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
