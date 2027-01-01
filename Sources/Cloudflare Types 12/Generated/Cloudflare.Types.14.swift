public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import JSON
public import JSON_Macros

extension Cloudflare {
    public enum SpectrumConfigUpdateAppConfig: Hashable, Sendable, JSON.Coded {
        indirect case spectrumConfigAppConfig(Cloudflare.SpectrumConfigAppConfig)
        indirect case spectrumConfigPaygoAppConfig(Cloudflare.SpectrumConfigPaygoAppConfig)
        case other(JSON)
    }
}

extension Cloudflare.SpectrumConfigUpdateAppConfig {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "created_on", "modified_on", "protocol", "dns", "traffic_type"]) {
                    return .spectrumConfigAppConfig(try Cloudflare.SpectrumConfigAppConfig.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id", "created_on", "modified_on", "protocol", "dns"]) {
                    return .spectrumConfigPaygoAppConfig(try Cloudflare.SpectrumConfigPaygoAppConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .spectrumConfigAppConfig(let value): try Cloudflare.SpectrumConfigAppConfig.coder.json(value)
                case .spectrumConfigPaygoAppConfig(let value): try Cloudflare.SpectrumConfigPaygoAppConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigAppConfigSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumConfigAppConfigSingle.Success
        public var result: Cloudflare.SpectrumConfigAppConfigSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SpectrumConfigAppConfigSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumConfigAppConfigSingle.Success,
            result: Cloudflare.SpectrumConfigAppConfigSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfigSingle.Success {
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

extension Cloudflare.SpectrumConfigAppConfigSingle.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "created_on", "modified_on", "protocol", "dns", "traffic_type"]) {
                    return .spectrumConfigAppConfig(try Cloudflare.SpectrumConfigAppConfig.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id", "created_on", "modified_on", "protocol", "dns"]) {
                    return .spectrumConfigPaygoAppConfig(try Cloudflare.SpectrumConfigPaygoAppConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .spectrumConfigAppConfig(let value): try Cloudflare.SpectrumConfigAppConfig.coder.json(value)
                case .spectrumConfigPaygoAppConfig(let value): try Cloudflare.SpectrumConfigPaygoAppConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpectrumConfigAppConfigSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SpectrumConfigAppConfigSingle {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case spectrumConfigAppConfig(Cloudflare.SpectrumConfigAppConfig)
        indirect case spectrumConfigPaygoAppConfig(Cloudflare.SpectrumConfigPaygoAppConfig)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumConfigApiResponseSingleId.Success
        public var result: Cloudflare.SpectrumConfigApiResponseSingleId.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SpectrumConfigApiResponseSingleId.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumConfigApiResponseSingleId.Success,
            result: Cloudflare.SpectrumConfigApiResponseSingleId.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.SpectrumConfigApiResponseSingleId.Success {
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

extension Cloudflare.SpectrumConfigApiResponseSingleId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SpectrumConfigApiResponseSingleId {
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
    public struct SpectrumConfigProtocolCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumConfigProtocolCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.SpectrumConfigAppProtocol]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.SpectrumConfigAppProtocol]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumConfigProtocolCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.SpectrumConfigAppProtocol]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.SpectrumConfigProtocolCollection.Success {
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

extension Cloudflare.SpectrumConfigProtocolCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateAnalyzeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePackQuotaResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var advanced: Cloudflare.TlsCertificatesAndHostnamesQuota?

        public init(advanced: Cloudflare.TlsCertificatesAndHostnamesQuota? = nil) {
            self.advanced = advanced
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePackResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCertificatePack]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesCertificatePack]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesCertificatePack]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePackResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificatePack?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificatePack? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificatePack?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificatePack?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificatePack? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificatePack?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle {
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
    public struct TlsCertificatesAndHostnamesSslUniversalSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesUniversal?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesUniversal? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesUniversal?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesSslVerificationResponseCollection: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.TlsCertificatesAndHostnamesVerification]?

        public init(result: [Cloudflare.TlsCertificatesAndHostnamesVerification]? = nil) {
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesSslValidationMethodResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result.ValidationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "cname": .cname
            case "txt": .txt
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .cname: "cname"
        case .txt: "txt"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case cname
        case txt
        case email
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var validationMethod: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result.ValidationMethod?

        public init(status: String? = nil, validationMethod: Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Result.ValidationMethod? = nil) {
            self.status = status
            self.validationMethod = validationMethod
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomPreviewResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomPreviewResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WaitingroomPreviewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var previewUrl: String?

        public init(previewUrl: String? = nil) {
            self.previewUrl = previewUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomZoneSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomZoneSettingsResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomZoneSettingsResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WaitingroomZoneSettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var searchEngineCrawlerBypass: Bool

        public init(searchEngineCrawlerBypass: Bool) {
            self.searchEngineCrawlerBypass = searchEngineCrawlerBypass
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomEventDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomEventDetailsResult
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomEventDetailsResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomEventResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WaitingroomEventResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.WaitingroomEventResult]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.WaitingroomEventResult]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.WaitingroomEventResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.WaitingroomEventResult]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.WaitingroomEventResponseCollection.Success {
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

extension Cloudflare.WaitingroomEventResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomEventResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomEventResult
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomEventResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomEventIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomEventIdResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomEventIdResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WaitingroomEventIdResponse {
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
    public struct WaitingroomRulesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WaitingroomRulesResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.WaitingroomRuleResult]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.WaitingroomRuleResult]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.WaitingroomRulesResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.WaitingroomRuleResult]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.WaitingroomRulesResponseCollection.Success {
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

extension Cloudflare.WaitingroomRulesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
