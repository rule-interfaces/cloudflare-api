public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsFirewallDnsFirewallSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsFirewallDnsFirewallSingleResponse.Success
        public var result: Cloudflare.DnsFirewallDnsFirewallClusterResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsFirewallDnsFirewallClusterResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsFirewallDnsFirewallSingleResponse.Success,
            result: Cloudflare.DnsFirewallDnsFirewallClusterResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsFirewallDnsFirewallSingleResponse.Success {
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

extension Cloudflare.DnsFirewallDnsFirewallSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseAccountUsage: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseAccountUsage.Success
        public var result: Cloudflare.DnsRecordsDnsResponseAccountUsage.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsRecordsDnsResponseAccountUsage.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsRecordsDnsResponseAccountUsage.Success,
            result: Cloudflare.DnsRecordsDnsResponseAccountUsage.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseAccountUsage.Success {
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

extension Cloudflare.DnsRecordsDnsResponseAccountUsage {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DnsRecordsDnsResponseAccountUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var recordUsage: Int64
        public var internalRecordQuota: Int64?
        public var internalRecordUsage: Int64?
        public var recordQuota: Int64?

        public init(recordUsage: Int64, internalRecordQuota: Int64? = nil, internalRecordUsage: Int64? = nil, recordQuota: Int64? = nil) {
            self.recordUsage = recordUsage
            self.internalRecordQuota = internalRecordQuota
            self.internalRecordUsage = internalRecordUsage
            self.recordQuota = recordQuota
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsNameserverSetDeleteResponse.Success
        public var result: Cloudflare.DnsSettingsNameserverSetDeleteResponse.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsSettingsNameserverSetDeleteResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsSettingsNameserverSetDeleteResponse.Success,
            result: Cloudflare.DnsSettingsNameserverSetDeleteResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetDeleteResponse.Success {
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

extension Cloudflare.DnsSettingsNameserverSetDeleteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DnsSettingsNameserverSetDeleteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsViewResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsDnsViewResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DnsSettingsDnsViewResponse]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DnsSettingsDnsViewResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsSettingsDnsViewResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DnsSettingsDnsViewResponse]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsDnsViewResponseCollection.Success {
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

extension Cloudflare.DnsSettingsDnsViewResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsViewResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsDnsViewResponseSingle.Success
        public var result: Cloudflare.DnsSettingsDnsViewResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsSettingsDnsViewResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnsSettingsDnsViewResponseSingle.Success, result: Cloudflare.DnsSettingsDnsViewResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsDnsViewResponseSingle.Success {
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

extension Cloudflare.DnsSettingsDnsViewResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsPermissionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsPermissionsResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsPermissionsUpdate?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsPermissionsUpdate? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsPermissionsResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsPermissionsUpdate?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsPermissionsResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsPermissionsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsCreateProviderResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsCreateProviderResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsCreateProviderResult?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsCreateProviderResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsCreateProviderResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsCreateProviderResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsCreateProviderResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsCreateProviderResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsPermissionListItemResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsPermissionListItemResponse.Success
        public var result: [Cloudflare.CustomIndicatorFeedsPermissionListItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CustomIndicatorFeedsPermissionListItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsPermissionListItemResponse.Success,
            result: [Cloudflare.CustomIndicatorFeedsPermissionListItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsPermissionListItemResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsPermissionListItemResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsUpdateFeedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsUpdateFeed?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsUpdateFeed? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsUpdateFeed?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsUpdateFeedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsEnqueueUploadResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsEnqueueUpload?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsEnqueueUpload? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsEnqueueUpload?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsUploadStatusResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsUploadStatusResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsUploadStatus?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsUploadStatus? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsUploadStatusResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsUploadStatus?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsUploadStatusResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsUploadStatusResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsIndicatorFeedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse.Success
        public var result: [Cloudflare.CustomIndicatorFeedsIndicatorFeedItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CustomIndicatorFeedsIndicatorFeedItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse.Success,
            result: [Cloudflare.CustomIndicatorFeedsIndicatorFeedItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsCreateFeedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsCreateFeedResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsIndicatorFeedItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsIndicatorFeedItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsCreateFeedResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsIndicatorFeedItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsCreateFeedResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsCreateFeedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsIndicatorFeedMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsUpdatePublicFieldResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse.Success
        public var result: Cloudflare.CustomIndicatorFeedsIndicatorFeedItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomIndicatorFeedsIndicatorFeedItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse.Success,
            result: Cloudflare.CustomIndicatorFeedsIndicatorFeedItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse.Success {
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

extension Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneWhoisSchemasSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CloudforceOneWhoisSchemasSingleResponse.Success
        public var result: Cloudflare.CloudforceOneWhoisWhois?

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneWhoisWhois? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CloudforceOneWhoisSchemasSingleResponse.Success, result: Cloudflare.CloudforceOneWhoisWhois?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CloudforceOneWhoisSchemasSingleResponse.Success {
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

extension Cloudflare.CloudforceOneWhoisSchemasSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2MonitoredSubscriptionListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse.Messages]
        public var result: [Cloudflare.CloudflareK2K2MonitoredSubscription]
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse.Messages],
            result: [Cloudflare.CloudflareK2K2MonitoredSubscription],
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionDnsProtectionRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AdvancedDdosProtectionDnsProtectionRule]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AdvancedDdosProtectionDnsProtectionRule]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AdvancedDdosProtectionDnsProtectionRule]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionDnsProtectionRuleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionDnsProtectionRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionDnsProtectionRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.Success,
            result: Cloudflare.AdvancedDdosProtectionDnsProtectionRule?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AdvancedDdosProtectionApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionApiResponseCommon.Success {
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

extension Cloudflare.AdvancedDdosProtectionApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionInfraPrefixListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AdvancedDdosProtectionInfraPrefix]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AdvancedDdosProtectionInfraPrefix]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AdvancedDdosProtectionInfraPrefix]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionInfraPrefixResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionInfraPrefix?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionInfraPrefix? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.Success,
            result: Cloudflare.AdvancedDdosProtectionInfraPrefix?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionInfraPrefixResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
