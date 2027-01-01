public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesVerification: Hashable, Sendable, JSON.Coded {
        public var certificateStatus: Cloudflare.TlsCertificatesAndHostnamesVerification.CertificateStatus
        public var brandCheck: Bool?
        public var certPackUuid: String?
        public var signature: Cloudflare.TlsCertificatesAndHostnamesVerification.Signature?
        public var validationMethod: Cloudflare.TlsCertificatesAndHostnamesVerification.ValidationMethod?
        public var verificationInfo: Cloudflare.TlsCertificatesAndHostnamesVerificationInfo?
        public var verificationStatus: Bool?
        public var verificationType: Cloudflare.TlsCertificatesAndHostnamesVerification.VerificationType?

        public init(
            certificateStatus: Cloudflare.TlsCertificatesAndHostnamesVerification.CertificateStatus,
            brandCheck: Bool? = nil,
            certPackUuid: String? = nil,
            signature: Cloudflare.TlsCertificatesAndHostnamesVerification.Signature? = nil,
            validationMethod: Cloudflare.TlsCertificatesAndHostnamesVerification.ValidationMethod? = nil,
            verificationInfo: Cloudflare.TlsCertificatesAndHostnamesVerificationInfo? = nil,
            verificationStatus: Bool? = nil,
            verificationType: Cloudflare.TlsCertificatesAndHostnamesVerification.VerificationType? = nil
        ) {
            self.certificateStatus = certificateStatus
            self.brandCheck = brandCheck
            self.certPackUuid = certPackUuid
            self.signature = signature
            self.validationMethod = validationMethod
            self.verificationInfo = verificationInfo
            self.verificationStatus = verificationStatus
            self.verificationType = verificationType
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification.CertificateStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "authorizing": .authorizing
            case "active": .active
            case "expired": .expired
            case "issuing": .issuing
            case "timing_out": .timingOut
            case "pending_deployment": .pendingDeployment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .authorizing: "authorizing"
        case .active: "active"
        case .expired: "expired"
        case .issuing: "issuing"
        case .timingOut: "timing_out"
        case .pendingDeployment: "pending_deployment"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification.Signature {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ECDSAWithSHA256": .ecdsaWithSha256
            case "SHA1WithRSA": .sha1WithRsa
            case "SHA256WithRSA": .sha256WithRsa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecdsaWithSha256: "ECDSAWithSHA256"
        case .sha1WithRsa: "SHA1WithRSA"
        case .sha256WithRsa: "SHA256WithRSA"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification.ValidationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "cname": .cname
            case "txt": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .cname: "cname"
        case .txt: "txt"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification.VerificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cname": .cname
            case "meta tag": .metaTag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "cname"
        case .metaTag: "meta tag"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification {
    public enum CertificateStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case authorizing
        case active
        case expired
        case issuing
        case timingOut
        case pendingDeployment
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification {
    public enum Signature: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecdsaWithSha256
        case sha1WithRsa
        case sha256WithRsa
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case cname
        case txt
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerification {
    public enum VerificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case metaTag
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessConnectionRulesInfra: Hashable, Sendable, JSON.Coded {
        public var ssh: Cloudflare.AccessConnectionRulesSsh?

        public init(ssh: Cloudflare.AccessConnectionRulesSsh? = nil) {
            self.ssh = ssh
        }
    }
}

extension Cloudflare {
    public enum WorkersBindingKindFederatedCredentialGcp: Hashable, Sendable, JSON.Coded {
        indirect case workersBindingKindFederatedCredentialGcpAccessToken(Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken)
        indirect case workersBindingKindFederatedCredentialGcpCloudRun(Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun)
        case other(JSON)
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcp {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gcp") && json["type"] == .string("federated_credential") {
                    do throws(JSON.Error) {
                        return .workersBindingKindFederatedCredentialGcpCloudRun(try Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["provider"] == .string("gcp") && json["type"] == .string("federated_credential") {
                    return .workersBindingKindFederatedCredentialGcpAccessToken(try Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersBindingKindFederatedCredentialGcpAccessToken(let value): try Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.coder.json(value)
                case .workersBindingKindFederatedCredentialGcpCloudRun(let value): try Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiUserPeriod: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Cloudflare.ZoneAnalyticsApiUserPeriodBandwidth?
        public var requests: Cloudflare.ZoneAnalyticsApiUserPeriodRequests?
        public var since: Cloudflare.ZoneAnalyticsApiSince?
        public var until: Cloudflare.ZoneAnalyticsApiUntil?

        public init(
            bandwidth: Cloudflare.ZoneAnalyticsApiUserPeriodBandwidth? = nil,
            requests: Cloudflare.ZoneAnalyticsApiUserPeriodRequests? = nil,
            since: Cloudflare.ZoneAnalyticsApiSince? = nil,
            until: Cloudflare.ZoneAnalyticsApiUntil? = nil
        ) {
            self.bandwidth = bandwidth
            self.requests = requests
            self.since = since
            self.until = until
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiBandwidth: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var cached: Int64?
        public var contentType: JSON?
        public var country: JSON?
        public var ssl: Cloudflare.Ssl?
        public var sslProtocols: Cloudflare.SslProtocols?
        public var uncached: Int64?

        public init(
            all: Int64? = nil,
            cached: Int64? = nil,
            contentType: JSON? = nil,
            country: JSON? = nil,
            ssl: Cloudflare.Ssl? = nil,
            sslProtocols: Cloudflare.SslProtocols? = nil,
            uncached: Int64? = nil
        ) {
            self.all = all
            self.cached = cached
            self.contentType = contentType
            self.country = country
            self.ssl = ssl
            self.sslProtocols = sslProtocols
            self.uncached = uncached
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiRequests: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var cached: Int64?
        public var contentType: JSON?
        public var country: JSON?
        public var httpStatus: JSON?
        public var ssl: Cloudflare.Ssl?
        public var sslProtocols: Cloudflare.SslProtocols?
        public var uncached: Int64?

        public init(
            all: Int64? = nil,
            cached: Int64? = nil,
            contentType: JSON? = nil,
            country: JSON? = nil,
            httpStatus: JSON? = nil,
            ssl: Cloudflare.Ssl? = nil,
            sslProtocols: Cloudflare.SslProtocols? = nil,
            uncached: Int64? = nil
        ) {
            self.all = all
            self.cached = cached
            self.contentType = contentType
            self.country = country
            self.httpStatus = httpStatus
            self.ssl = ssl
            self.sslProtocols = sslProtocols
            self.uncached = uncached
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct VulnScannerBolaTestAssertion: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var kind: Cloudflare.VulnScannerBolaTestAssertion.Kind
        public var outcome: Cloudflare.VulnScannerBolaTestAssertion.Outcome
        public var observed: Int64?

        public init(description: String, kind: Cloudflare.VulnScannerBolaTestAssertion.Kind, outcome: Cloudflare.VulnScannerBolaTestAssertion.Outcome, observed: Int64? = nil) {
            self.description = description
            self.kind = kind
            self.outcome = outcome
            self.observed = observed
        }
    }
}

extension Cloudflare.VulnScannerBolaTestAssertion.Kind.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerBolaTestAssertion.Kind {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpStatusWithinRange = "http_status_within_range"
    }
}

extension Cloudflare.VulnScannerBolaTestAssertion.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "fail": .fail
            case "inconclusive": .inconclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .fail: "fail"
        case .inconclusive: "inconclusive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerBolaTestAssertion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kind: Hashable, Sendable, JSON.Coded {
        public var parameters: Cloudflare.VulnScannerBolaHttpStatusRange
        public let type: Cloudflare.VulnScannerBolaTestAssertion.Kind.TypeValue

        public init(parameters: Cloudflare.VulnScannerBolaHttpStatusRange) {
            self.parameters = parameters
            self.type = .httpStatusWithinRange
        }

        private init(parameters: Cloudflare.VulnScannerBolaHttpStatusRange, type: Cloudflare.VulnScannerBolaTestAssertion.Kind.TypeValue) {
            self.parameters = parameters
            self.type = type
        }
    }
}

extension Cloudflare.VulnScannerBolaTestAssertion {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case fail
        case inconclusive
        case other(String)
    }
}

extension Cloudflare {
    public enum VulnScannerBolaBodyResponse: Hashable, Sendable, JSON.Coded {
        indirect case vulnScannerBolaBodyResponseNotFound(Cloudflare.VulnScannerBolaBodyResponseNotFound)
        indirect case vulnScannerBolaBodyResponseBytes(Cloudflare.VulnScannerBolaBodyResponseBytes)
        indirect case vulnScannerBolaBodyResponseText(Cloudflare.VulnScannerBolaBodyResponseText)
        indirect case vulnScannerBolaBodyResponseJson(Cloudflare.VulnScannerBolaBodyResponseJson)
        case other(JSON)
    }
}

extension Cloudflare.VulnScannerBolaBodyResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("bytes") { return .vulnScannerBolaBodyResponseBytes(try Cloudflare.VulnScannerBolaBodyResponseBytes.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("text") { return .vulnScannerBolaBodyResponseText(try Cloudflare.VulnScannerBolaBodyResponseText.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("json") { return .vulnScannerBolaBodyResponseJson(try Cloudflare.VulnScannerBolaBodyResponseJson.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("not_found") { return .vulnScannerBolaBodyResponseNotFound(try Cloudflare.VulnScannerBolaBodyResponseNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vulnScannerBolaBodyResponseNotFound(let value): try Cloudflare.VulnScannerBolaBodyResponseNotFound.coder.json(value)
                case .vulnScannerBolaBodyResponseBytes(let value): try Cloudflare.VulnScannerBolaBodyResponseBytes.coder.json(value)
                case .vulnScannerBolaBodyResponseText(let value): try Cloudflare.VulnScannerBolaBodyResponseText.coder.json(value)
                case .vulnScannerBolaBodyResponseJson(let value): try Cloudflare.VulnScannerBolaBodyResponseJson.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
