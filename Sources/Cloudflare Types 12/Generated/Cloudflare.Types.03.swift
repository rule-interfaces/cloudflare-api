public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayGatewayAccountConfig: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Success
        public var result: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Result?

        @inline(never)
        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Success,
            result: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Success {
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

extension Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var activityLog: Cloudflare.ZeroTrustGatewayActivityLogSettings?
        public var antivirus: Cloudflare.ZeroTrustGatewayAntiVirusSettings?
        public var blockPage: Cloudflare.ZeroTrustGatewayBlockPageSettings?
        public var bodyScanning: Cloudflare.ZeroTrustGatewayBodyScanningSettings?
        public var browserIsolation: Cloudflare.ZeroTrustGatewayBrowserIsolationSettings?
        public var certificate: Cloudflare.ZeroTrustGatewayCertificateSettings?
        public var customCertificate: Cloudflare.ZeroTrustGatewayCustomCertificateSettings?
        public var extendedEmailMatching: Cloudflare.ZeroTrustGatewayExtendedEmailMatching?
        public var fips: Cloudflare.ZeroTrustGatewayFipsSettings?
        public var hostSelector: Cloudflare.ZeroTrustGatewayHostSelectorSettings?
        public var inspection: Cloudflare.ZeroTrustGatewayInspectionSettings?
        public var maxTtlSecs: Int64?
        public var protocolDetection: Cloudflare.ZeroTrustGatewayProtocolDetection?
        public var regions: [String: Cloudflare.ZeroTrustGatewayRegionSetting]?
        public var sandbox: Cloudflare.ZeroTrustGatewaySandbox?
        public var tlsDecrypt: Cloudflare.ZeroTrustGatewayTlsSettings?

        public init(
            activityLog: Cloudflare.ZeroTrustGatewayActivityLogSettings? = nil,
            antivirus: Cloudflare.ZeroTrustGatewayAntiVirusSettings? = nil,
            blockPage: Cloudflare.ZeroTrustGatewayBlockPageSettings? = nil,
            bodyScanning: Cloudflare.ZeroTrustGatewayBodyScanningSettings? = nil,
            browserIsolation: Cloudflare.ZeroTrustGatewayBrowserIsolationSettings? = nil,
            certificate: Cloudflare.ZeroTrustGatewayCertificateSettings? = nil,
            customCertificate: Cloudflare.ZeroTrustGatewayCustomCertificateSettings? = nil,
            extendedEmailMatching: Cloudflare.ZeroTrustGatewayExtendedEmailMatching? = nil,
            fips: Cloudflare.ZeroTrustGatewayFipsSettings? = nil,
            hostSelector: Cloudflare.ZeroTrustGatewayHostSelectorSettings? = nil,
            inspection: Cloudflare.ZeroTrustGatewayInspectionSettings? = nil,
            maxTtlSecs: Int64? = nil,
            protocolDetection: Cloudflare.ZeroTrustGatewayProtocolDetection? = nil,
            regions: [String: Cloudflare.ZeroTrustGatewayRegionSetting]? = nil,
            sandbox: Cloudflare.ZeroTrustGatewaySandbox? = nil,
            tlsDecrypt: Cloudflare.ZeroTrustGatewayTlsSettings? = nil
        ) {
            self.activityLog = activityLog
            self.antivirus = antivirus
            self.blockPage = blockPage
            self.bodyScanning = bodyScanning
            self.browserIsolation = browserIsolation
            self.certificate = certificate
            self.customCertificate = customCertificate
            self.extendedEmailMatching = extendedEmailMatching
            self.fips = fips
            self.hostSelector = hostSelector
            self.inspection = inspection
            self.maxTtlSecs = maxTtlSecs
            self.protocolDetection = protocolDetection
            self.regions = regions
            self.sandbox = sandbox
            self.tlsDecrypt = tlsDecrypt
        }
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccountConfig {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccountConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var settings: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Result.Settings?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            settings: Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Result.Settings? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.settings = settings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCsvOperationSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse.Success
        public var result: Cloudflare.ZeroTrustGatewayCsvOperation?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayCsvOperation? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse.Success,
            result: Cloudflare.ZeroTrustGatewayCsvOperation?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse.Success {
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

extension Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayEndpoints: Hashable, Sendable, JSON.Coded {
        public var doh: Cloudflare.ZeroTrustGatewayDohEndpoint
        public var dot: Cloudflare.ZeroTrustGatewayDotEndpoint
        public var ipv4: Cloudflare.ZeroTrustGatewayIpv4Endpoint
        public var ipv6: Cloudflare.ZeroTrustGatewayIpv6Endpoint

        public init(
            doh: Cloudflare.ZeroTrustGatewayDohEndpoint,
            dot: Cloudflare.ZeroTrustGatewayDotEndpoint,
            ipv4: Cloudflare.ZeroTrustGatewayIpv4Endpoint,
            ipv6: Cloudflare.ZeroTrustGatewayIpv6Endpoint
        ) {
            self.doh = doh
            self.dot = dot
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayGatewayAccountLoggingSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.Success
        public var result: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettings?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.Success,
            result: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettings?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.Success {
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

extension Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayResponseCollection11: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayResponseCollection11.Success
        public var result: [Cloudflare.ZeroTrustGatewayProfile]?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.ZeroTrustGatewayProfile]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayResponseCollection11.Success,
            result: [Cloudflare.ZeroTrustGatewayProfile]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayResponseCollection11.Success {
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

extension Cloudflare.ZeroTrustGatewayResponseCollection11 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySingleResponse8: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewaySingleResponse8.Success
        public var result: Cloudflare.ZeroTrustGatewayProfile?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ZeroTrustGatewaySingleResponse8.Success, result: Cloudflare.ZeroTrustGatewayProfile?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySingleResponse8.Success {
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

extension Cloudflare.ZeroTrustGatewaySingleResponse8 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayResponseCollection9: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayResponseCollection9.Success
        public var resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?
        public var result: [Cloudflare.ZeroTrustGatewayProxyEndpoints]?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo? = nil,
            result: [Cloudflare.ZeroTrustGatewayProxyEndpoints]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayResponseCollection9.Success,
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?,
            result: [Cloudflare.ZeroTrustGatewayProxyEndpoints]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayResponseCollection9.Success {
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

extension Cloudflare.ZeroTrustGatewayResponseCollection9 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySingleResponse5: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewaySingleResponse5.Success
        public var result: Cloudflare.ZeroTrustGatewayProxyEndpoints?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayProxyEndpoints? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewaySingleResponse5.Success,
            result: Cloudflare.ZeroTrustGatewayProxyEndpoints?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySingleResponse5.Success {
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

extension Cloudflare.ZeroTrustGatewaySingleResponse5 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterValueCountsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SecurityCenterValueCountsResponse.Success
        public var result: [Cloudflare.SecurityCenterValueCountsResponse.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.SecurityCenterValueCountsResponse.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SecurityCenterValueCountsResponse.Success,
            result: [Cloudflare.SecurityCenterValueCountsResponse.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.SecurityCenterValueCountsResponse.Success {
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

extension Cloudflare.SecurityCenterValueCountsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SecurityCenterValueCountsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var value: String?

        public init(count: Int64? = nil, value: String? = nil) {
            self.count = count
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SecurityCenterApiResponseSingle.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.SecurityCenterApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.SecurityCenterApiResponseSingle.Success {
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

extension Cloudflare.SecurityCenterApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamClipResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamClipResponseSingle.Success
        public var result: Cloudflare.StreamVideos?

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamVideos? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamClipResponseSingle.Success, result: Cloudflare.StreamVideos?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamClipResponseSingle.Success {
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

extension Cloudflare.StreamClipResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamVideoResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamVideoResponseSingle.Success
        public var result: Cloudflare.StreamVideos?

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamVideos? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamVideoResponseSingle.Success, result: Cloudflare.StreamVideos?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamVideoResponseSingle.Success {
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

extension Cloudflare.StreamVideoResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamDirectUploadResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamDirectUploadResponse.Success
        public var result: Cloudflare.StreamDirectUploadResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamDirectUploadResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamDirectUploadResponse.Success, result: Cloudflare.StreamDirectUploadResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamDirectUploadResponse.Success {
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

extension Cloudflare.StreamDirectUploadResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamDirectUploadResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("scheduledDeletion")
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uid: String?
        @Named("uploadURL")
        public var uploadUrl: String?
        public var watermark: Cloudflare.StreamWatermarks?

        public init(scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, uid: String? = nil, uploadUrl: String? = nil, watermark: Cloudflare.StreamWatermarks? = nil) {
            self.scheduledDeletion = scheduledDeletion
            self.uid = uid
            self.uploadUrl = uploadUrl
            self.watermark = watermark
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamKeyResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamKeyResponseCollection.Success
        public var result: [Cloudflare.StreamKeyResponseCollection.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.StreamKeyResponseCollection.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamKeyResponseCollection.Success, result: [Cloudflare.StreamKeyResponseCollection.Result]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamKeyResponseCollection.Success {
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

extension Cloudflare.StreamKeyResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamKeyResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var keyId: String?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, keyId: String? = nil) {
            self.created = created
            self.id = id
            self.keyId = keyId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamKeyGenerationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamKeyGenerationResponse.Success
        public var result: Cloudflare.StreamKeys?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamKeys? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamKeyGenerationResponse.Success, result: Cloudflare.StreamKeys?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamKeyGenerationResponse.Success {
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

extension Cloudflare.StreamKeyGenerationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamDeletedResponse.Success
        public var result: String?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamDeletedResponse.Success, result: String?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamDeletedResponse.Success {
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

extension Cloudflare.StreamDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOutputResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamOutputResponseCollection.Success
        public var result: [Cloudflare.StreamOutput]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.StreamOutput]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamOutputResponseCollection.Success, result: [Cloudflare.StreamOutput]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamOutputResponseCollection.Success {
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

extension Cloudflare.StreamOutputResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOutputResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamOutputResponseSingle.Success
        public var result: Cloudflare.StreamOutput?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamOutput? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamOutputResponseSingle.Success, result: Cloudflare.StreamOutput?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamOutputResponseSingle.Success {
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

extension Cloudflare.StreamOutputResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLiveInputResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamLiveInputResponseCollection.Success
        public var result: Cloudflare.StreamLiveInputResponseCollection.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamLiveInputResponseCollection.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.StreamLiveInputResponseCollection.Success,
            result: Cloudflare.StreamLiveInputResponseCollection.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamLiveInputResponseCollection.Success {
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

extension Cloudflare.StreamLiveInputResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamLiveInputResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("liveInputs")
        public var liveInputs: [Cloudflare.StreamLiveInputObjectWithoutUrl]?
        public var range: Int64?
        public var total: Int64?

        public init(liveInputs: [Cloudflare.StreamLiveInputObjectWithoutUrl]? = nil, range: Int64? = nil, total: Int64? = nil) {
            self.liveInputs = liveInputs
            self.range = range
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLiveInputResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamLiveInputResponseSingle.Success
        public var result: Cloudflare.StreamLiveInput2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamLiveInput2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamLiveInputResponseSingle.Success, result: Cloudflare.StreamLiveInput2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamLiveInputResponseSingle.Success {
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

extension Cloudflare.StreamLiveInputResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
