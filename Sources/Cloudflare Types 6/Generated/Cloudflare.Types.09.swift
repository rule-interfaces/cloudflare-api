public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionBatchResult: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: Cloudflare.CacheSettingsOriginCloudRegionBatchResult.Id
        public var value: Cloudflare.CacheSettingsOriginCloudRegionBatchResult.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: Cloudflare.CacheSettingsOriginCloudRegionBatchResult.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originPublicCloudRegion
        }

        private init(
            editable: Bool,
            id: Cloudflare.CacheSettingsOriginCloudRegionBatchResult.Id,
            value: Cloudflare.CacheSettingsOriginCloudRegionBatchResult.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionBatchResult.Id {
    public var description: String { rawValue }
}

extension Cloudflare.CacheSettingsOriginCloudRegionBatchResult {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originPublicCloudRegion = "origin_public_cloud_region"
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionBatchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var failed: [Cloudflare.CacheSettingsOriginCloudRegionBatchItemResult]
        public var succeeded: [Cloudflare.CacheSettingsOriginCloudRegionBatchItemResult]

        public init(failed: [Cloudflare.CacheSettingsOriginCloudRegionBatchItemResult], succeeded: [Cloudflare.CacheSettingsOriginCloudRegionBatchItemResult]) {
            self.failed = failed
            self.succeeded = succeeded
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsSupportedCloudRegionsResult: Hashable, Sendable, JSON.Coded {
        public var obtainedCodes: Bool
        public var vendors: [String: [Cloudflare.CacheSettingsSupportedCloudRegion]]

        public init(obtainedCodes: Bool, vendors: [String: [Cloudflare.CacheSettingsSupportedCloudRegion]]) {
            self.obtainedCodes = obtainedCodes
            self.vendors = vendors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionsListResult: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: Cloudflare.CacheSettingsOriginCloudRegionsListResult.Id
        public var value: [Cloudflare.CacheSettingsOriginCloudRegionEntry]
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: [Cloudflare.CacheSettingsOriginCloudRegionEntry], modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originPublicCloudRegion
        }

        private init(
            editable: Bool,
            id: Cloudflare.CacheSettingsOriginCloudRegionsListResult.Id,
            value: [Cloudflare.CacheSettingsOriginCloudRegionEntry],
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionsListResult.Id {
    public var description: String { rawValue }
}

extension Cloudflare.CacheSettingsOriginCloudRegionsListResult {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originPublicCloudRegion = "origin_public_cloud_region"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionSingleResult: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: Cloudflare.CacheSettingsOriginCloudRegionSingleResult.Id
        public var value: Cloudflare.CacheSettingsOriginCloudRegionEntry
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: Cloudflare.CacheSettingsOriginCloudRegionEntry, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originPublicCloudRegion
        }

        private init(
            editable: Bool,
            id: Cloudflare.CacheSettingsOriginCloudRegionSingleResult.Id,
            value: Cloudflare.CacheSettingsOriginCloudRegionEntry,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionSingleResult.Id {
    public var description: String { rawValue }
}

extension Cloudflare.CacheSettingsOriginCloudRegionSingleResult {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originPublicCloudRegion = "origin_public_cloud_region"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.CachePurgeApiResponseSingleId.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.CachePurgeApiResponseSingleId.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CachePurgeApiResponseSingleId {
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
    public struct CacheSettingsOriginCloudRegionV2BatchResult: Hashable, Sendable, JSON.Coded {
        public var failed: [Cloudflare.CacheSettingsOriginCloudRegionV2BatchItemResult]
        public var succeeded: [Cloudflare.CacheSettingsOriginCloudRegionV2BatchItemResult]

        public init(failed: [Cloudflare.CacheSettingsOriginCloudRegionV2BatchItemResult], succeeded: [Cloudflare.CacheSettingsOriginCloudRegionV2BatchItemResult]) {
            self.failed = failed
            self.succeeded = succeeded
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityListZoneConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityListZoneConnectionsResponse.Success
        public var resultInfo: Cloudflare.ClientSideSecurityResultInfo
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?
        public var result: [Cloudflare.ClientSideSecurityConnection]?

        public init(
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            errors: [Cloudflare.CodedMessage]? = nil,
            messages: [Cloudflare.CodedMessage]? = nil,
            result: [Cloudflare.ClientSideSecurityConnection]? = nil
        ) {
            self.resultInfo = resultInfo
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityListZoneConnectionsResponse.Success,
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?,
            result: [Cloudflare.ClientSideSecurityConnection]?
        ) {
            self.success = success
            self.resultInfo = resultInfo
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare.ClientSideSecurityListZoneConnectionsResponse.Success {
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

extension Cloudflare.ClientSideSecurityListZoneConnectionsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityGetZoneConnectionResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityGetZoneConnectionResponse.Success
        public var result: Cloudflare.ClientSideSecurityConnection
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(result: Cloudflare.ClientSideSecurityConnection, errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityGetZoneConnectionResponse.Success,
            result: Cloudflare.ClientSideSecurityConnection,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityGetZoneConnectionResponse.Success {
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

extension Cloudflare.ClientSideSecurityGetZoneConnectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityListZoneCookiesResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityListZoneCookiesResponse.Success
        public var resultInfo: Cloudflare.ClientSideSecurityResultInfo
        public var result: [Cloudflare.ClientSideSecurityCookie]
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            result: [Cloudflare.ClientSideSecurityCookie],
            errors: [Cloudflare.CodedMessage]? = nil,
            messages: [Cloudflare.CodedMessage]? = nil
        ) {
            self.resultInfo = resultInfo
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityListZoneCookiesResponse.Success,
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            result: [Cloudflare.ClientSideSecurityCookie],
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityListZoneCookiesResponse.Success {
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

extension Cloudflare.ClientSideSecurityListZoneCookiesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityGetZoneCookieResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityGetZoneCookieResponse.Success
        public var result: Cloudflare.ClientSideSecurityCookie
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(result: Cloudflare.ClientSideSecurityCookie, errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityGetZoneCookieResponse.Success,
            result: Cloudflare.ClientSideSecurityCookie,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityGetZoneCookieResponse.Success {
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

extension Cloudflare.ClientSideSecurityGetZoneCookieResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityListZonePoliciesResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityListZonePoliciesResponse.Success
        public var resultInfo: Cloudflare.ClientSideSecurityResultInfo
        public var result: [Cloudflare.ClientSideSecurityPolicyWithId]
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            result: [Cloudflare.ClientSideSecurityPolicyWithId],
            errors: [Cloudflare.CodedMessage]? = nil,
            messages: [Cloudflare.CodedMessage]? = nil
        ) {
            self.resultInfo = resultInfo
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityListZonePoliciesResponse.Success,
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            result: [Cloudflare.ClientSideSecurityPolicyWithId],
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityListZonePoliciesResponse.Success {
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

extension Cloudflare.ClientSideSecurityListZonePoliciesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityGetZonePolicyResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityGetZonePolicyResponse.Success
        public var result: Cloudflare.ClientSideSecurityPolicyWithId
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(result: Cloudflare.ClientSideSecurityPolicyWithId, errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityGetZonePolicyResponse.Success,
            result: Cloudflare.ClientSideSecurityPolicyWithId,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityGetZonePolicyResponse.Success {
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

extension Cloudflare.ClientSideSecurityGetZonePolicyResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityListZoneScriptsResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityListZoneScriptsResponse.Success
        public var resultInfo: Cloudflare.ClientSideSecurityResultInfo
        public var result: [Cloudflare.ClientSideSecurityScript]
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            result: [Cloudflare.ClientSideSecurityScript],
            errors: [Cloudflare.CodedMessage]? = nil,
            messages: [Cloudflare.CodedMessage]? = nil
        ) {
            self.resultInfo = resultInfo
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityListZoneScriptsResponse.Success,
            resultInfo: Cloudflare.ClientSideSecurityResultInfo,
            result: [Cloudflare.ClientSideSecurityScript],
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityListZoneScriptsResponse.Success {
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

extension Cloudflare.ClientSideSecurityListZoneScriptsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityGetZoneScriptResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ClientSideSecurityGetZoneScriptResponse.Success
        public var result: Cloudflare.ClientSideSecurityGetZoneScriptResponse.Result
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?

        public init(result: Cloudflare.ClientSideSecurityGetZoneScriptResponse.Result, errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ClientSideSecurityGetZoneScriptResponse.Success,
            result: Cloudflare.ClientSideSecurityGetZoneScriptResponse.Result,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.ClientSideSecurityGetZoneScriptResponse.Success {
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

extension Cloudflare.ClientSideSecurityGetZoneScriptResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ClientSideSecurityGetZoneScriptResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var host: String
        public var id: String
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var urlContainsCdnCgiPath: Bool
        public var cryptominingScore: Int64?
        public var dataflowScore: Int64?
        public var domainReportedMalicious: Bool?
        public var fetchedAt: String?
        public var firstPageUrl: String?
        public var hash: String?
        public var jsIntegrityScore: Int64?
        public var magecartScore: Int64?
        public var maliciousDomainCategories: [String]?
        public var maliciousUrlCategories: [String]?
        public var malwareScore: Int64?
        public var obfuscationScore: Int64?
        public var pageUrls: [String]?
        public var urlReportedMalicious: Bool?
        public var versions: [Cloudflare.ClientSideSecurityVersion]?

        public init(
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            host: String,
            id: String,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            urlContainsCdnCgiPath: Bool,
            cryptominingScore: Int64? = nil,
            dataflowScore: Int64? = nil,
            domainReportedMalicious: Bool? = nil,
            fetchedAt: String? = nil,
            firstPageUrl: String? = nil,
            hash: String? = nil,
            jsIntegrityScore: Int64? = nil,
            magecartScore: Int64? = nil,
            maliciousDomainCategories: [String]? = nil,
            maliciousUrlCategories: [String]? = nil,
            malwareScore: Int64? = nil,
            obfuscationScore: Int64? = nil,
            pageUrls: [String]? = nil,
            urlReportedMalicious: Bool? = nil,
            versions: [Cloudflare.ClientSideSecurityVersion]? = nil
        ) {
            self.addedAt = addedAt
            self.firstSeenAt = firstSeenAt
            self.host = host
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.url = url
            self.urlContainsCdnCgiPath = urlContainsCdnCgiPath
            self.cryptominingScore = cryptominingScore
            self.dataflowScore = dataflowScore
            self.domainReportedMalicious = domainReportedMalicious
            self.fetchedAt = fetchedAt
            self.firstPageUrl = firstPageUrl
            self.hash = hash
            self.jsIntegrityScore = jsIntegrityScore
            self.magecartScore = magecartScore
            self.maliciousDomainCategories = maliciousDomainCategories
            self.maliciousUrlCategories = maliciousUrlCategories
            self.malwareScore = malwareScore
            self.obfuscationScore = obfuscationScore
            self.pageUrls = pageUrls
            self.urlReportedMalicious = urlReportedMalicious
            self.versions = versions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheAutoOriginTlsKexResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.CacheAutoOriginTlsKexResult
        public var success: Bool

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheAutoOriginTlsKexResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginH2MaxStreamsResponseValue: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.Success
        public var result: Cloudflare.CacheSettingsOriginH2MaxStreams?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginH2MaxStreams? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.Success,
            result: Cloudflare.CacheSettingsOriginH2MaxStreams?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.Success {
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

extension Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.CacheResult
        public var success: Bool

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    public enum ApiShieldCredentialsJWTKeyRequest: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldCredentialsJwtKeyRsa(Cloudflare.ApiShieldCredentialsJWTKeyRSA)
        indirect case apiShieldCredentialsJwtKeyEcEs256(Cloudflare.ApiShieldCredentialsJWTKeyECES256)
        indirect case apiShieldCredentialsJwtKeyEcEs384(Cloudflare.ApiShieldCredentialsJWTKeyECES384)
        indirect case apiShieldCredentialsJwtKeyOctRequest(Cloudflare.ApiShieldCredentialsJWTKeyOctRequest)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kty"] == .string("EC") && json["alg"] == .string("ES256") && json["crv"] == .string("P-256") {
                    return .apiShieldCredentialsJwtKeyEcEs256(try Cloudflare.ApiShieldCredentialsJWTKeyECES256.coder.parse(json: json))
                }
                if json.isObject && json["kty"] == .string("EC") && json["alg"] == .string("ES384") && json["crv"] == .string("P-384") {
                    return .apiShieldCredentialsJwtKeyEcEs384(try Cloudflare.ApiShieldCredentialsJWTKeyECES384.coder.parse(json: json))
                }
                if json.isObject && json["kty"] == .string("RSA") { return .apiShieldCredentialsJwtKeyRsa(try Cloudflare.ApiShieldCredentialsJWTKeyRSA.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("oct") { return .apiShieldCredentialsJwtKeyOctRequest(try Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldCredentialsJwtKeyRsa(let value): try Cloudflare.ApiShieldCredentialsJWTKeyRSA.coder.json(value)
                case .apiShieldCredentialsJwtKeyEcEs256(let value): try Cloudflare.ApiShieldCredentialsJWTKeyECES256.coder.json(value)
                case .apiShieldCredentialsJwtKeyEcEs384(let value): try Cloudflare.ApiShieldCredentialsJWTKeyECES384.coder.json(value)
                case .apiShieldCredentialsJwtKeyOctRequest(let value): try Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum ApiShieldCredentialsJWTKeyPatchRequest: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldCredentialsJwtKeyRsa(Cloudflare.ApiShieldCredentialsJWTKeyRSA)
        indirect case apiShieldCredentialsJwtKeyEcEs256(Cloudflare.ApiShieldCredentialsJWTKeyECES256)
        indirect case apiShieldCredentialsJwtKeyEcEs384(Cloudflare.ApiShieldCredentialsJWTKeyECES384)
        indirect case apiShieldCredentialsJwtKeyOctPatchRequest(Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyPatchRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kty"] == .string("EC") && json["alg"] == .string("ES256") && json["crv"] == .string("P-256") {
                    return .apiShieldCredentialsJwtKeyEcEs256(try Cloudflare.ApiShieldCredentialsJWTKeyECES256.coder.parse(json: json))
                }
                if json.isObject && json["kty"] == .string("EC") && json["alg"] == .string("ES384") && json["crv"] == .string("P-384") {
                    return .apiShieldCredentialsJwtKeyEcEs384(try Cloudflare.ApiShieldCredentialsJWTKeyECES384.coder.parse(json: json))
                }
                if json.isObject && json["kty"] == .string("RSA") { return .apiShieldCredentialsJwtKeyRsa(try Cloudflare.ApiShieldCredentialsJWTKeyRSA.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("oct") {
                    return .apiShieldCredentialsJwtKeyOctPatchRequest(try Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldCredentialsJwtKeyRsa(let value): try Cloudflare.ApiShieldCredentialsJWTKeyRSA.coder.json(value)
                case .apiShieldCredentialsJwtKeyEcEs256(let value): try Cloudflare.ApiShieldCredentialsJWTKeyECES256.coder.json(value)
                case .apiShieldCredentialsJwtKeyEcEs384(let value): try Cloudflare.ApiShieldCredentialsJWTKeyECES384.coder.json(value)
                case .apiShieldCredentialsJwtKeyOctPatchRequest(let value): try Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSelector: Hashable, Sendable, JSON.Coded {
        public var exclude: [Cloudflare.ApiShieldSelectorExclude]?
        public var include: [Cloudflare.ApiShieldSelectorInclude]?

        public init(exclude: [Cloudflare.ApiShieldSelectorExclude]? = nil, include: [Cloudflare.ApiShieldSelectorInclude]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Cloudflare {
    public enum ApiShieldPosition: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldIndex(Cloudflare.ApiShieldIndex)
        indirect case apiShieldBefore(Cloudflare.ApiShieldBefore)
        indirect case apiShieldAfter(Cloudflare.ApiShieldAfter)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldPosition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["index"]) { return .apiShieldIndex(try Cloudflare.ApiShieldIndex.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .apiShieldBefore(try Cloudflare.ApiShieldBefore.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .apiShieldAfter(try Cloudflare.ApiShieldAfter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldIndex(let value): try Cloudflare.ApiShieldIndex.coder.json(value)
                case .apiShieldBefore(let value): try Cloudflare.ApiShieldBefore.coder.json(value)
                case .apiShieldAfter(let value): try Cloudflare.ApiShieldAfter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
