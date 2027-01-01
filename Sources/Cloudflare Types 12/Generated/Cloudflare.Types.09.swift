public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesTotalTlsSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result.CertificateAuthority?
        public var enabled: Bool?
        public var validityPeriod: Int64?

        public init(certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Result.CertificateAuthority? = nil, enabled: Bool? = nil, validityPeriod: Int64? = nil) {
            self.certificateAuthority = certificateAuthority
            self.enabled = enabled
            self.validityPeriod = validityPeriod
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseCustomTopics: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.WadPublicCustomTopics
        public let success: Cloudflare.WadPublicResponseCustomTopics.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicCustomTopics) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicCustomTopics, success: Cloudflare.WadPublicResponseCustomTopics.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseCustomTopics.Success {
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

extension Cloudflare.WadPublicResponseCustomTopics {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiColoResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.ZoneAnalyticsApiColoResponse.Result]
        public let success: Cloudflare.ZoneAnalyticsApiColoResponse.Success
        public var query: Cloudflare.ZoneAnalyticsApiQueryResponse?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.ZoneAnalyticsApiColoResponse.Result],
            query: Cloudflare.ZoneAnalyticsApiQueryResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.query = query
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.ZoneAnalyticsApiColoResponse.Result],
            success: Cloudflare.ZoneAnalyticsApiColoResponse.Success,
            query: Cloudflare.ZoneAnalyticsApiQueryResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.query = query
        }
    }
}

extension Cloudflare.ZoneAnalyticsApiColoResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeseries: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Cloudflare.ZoneAnalyticsApiBandwidthByColo?
        public var requests: Cloudflare.ZoneAnalyticsApiRequestsByColo?
        public var since: Cloudflare.ZoneAnalyticsApiSince?
        public var threats: Cloudflare.ZoneAnalyticsApiThreats?
        public var until: Cloudflare.ZoneAnalyticsApiUntil?

        public init(
            bandwidth: Cloudflare.ZoneAnalyticsApiBandwidthByColo? = nil,
            requests: Cloudflare.ZoneAnalyticsApiRequestsByColo? = nil,
            since: Cloudflare.ZoneAnalyticsApiSince? = nil,
            threats: Cloudflare.ZoneAnalyticsApiThreats? = nil,
            until: Cloudflare.ZoneAnalyticsApiUntil? = nil
        ) {
            self.bandwidth = bandwidth
            self.requests = requests
            self.since = since
            self.threats = threats
            self.until = until
        }
    }
}

extension Cloudflare.ZoneAnalyticsApiColoResponse.Success {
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

extension Cloudflare.ZoneAnalyticsApiColoResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var coloId: String?
        public var timeseries: [Cloudflare.ZoneAnalyticsApiColoResponse.Result.Timeseries]?
        public var totals: Cloudflare.ZoneAnalyticsApiTotalsByColo?

        public init(coloId: String? = nil, timeseries: [Cloudflare.ZoneAnalyticsApiColoResponse.Result.Timeseries]? = nil, totals: Cloudflare.ZoneAnalyticsApiTotalsByColo? = nil) {
            self.coloId = coloId
            self.timeseries = timeseries
            self.totals = totals
        }
    }
}

extension Cloudflare.ZoneAnalyticsApiColoResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesHostnameAssociationsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var hostnames: [String]?

        public init(hostnames: [String]? = nil) {
            self.hostnames = hostnames
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesClientCertificateResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesClientCertificate]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesClientCertificate]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesClientCertificate]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesClientCertificateResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesClientCertificate?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesClientCertificate? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesClientCertificate?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var emails: [Coder::Coder.Text<Email::Email.Address>]?

        public init(enabled: Bool, emails: [Coder::Coder.Text<Email::Email.Address>]? = nil) {
            self.enabled = enabled
            self.emails = emails
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseIdOnly: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomCsrResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCustomCsr]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesCustomCsr]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesCustomCsr]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomCsrResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCustomCsr?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCustomCsr? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCustomCsr?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesFallbackOriginResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesFallbackorigin?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesFallbackorigin? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesFallbackorigin?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomHostnameQuotaResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [String]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuota?

        public init(errors: [Cloudflare.Message], messages: [String], result: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuota? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [String],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuota?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
