public import Cloudflare_Namespace
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsThreatReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsThreatReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var hostNotification: Cloudflare.AbuseReportsThreatReport.HostNotification
        public var justification: String
        public var ownerNotification: Cloudflare.AbuseReportsThreatReport.OwnerNotification
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsThreatReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsThreatReport.OwnerNotification,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.act = .abuseThreat
        }

        private init(
            act: Cloudflare.AbuseReportsThreatReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsThreatReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsThreatReport.OwnerNotification,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
        }
    }
}

extension Cloudflare.AbuseReportsThreatReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsThreatReport.HostNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsThreatReport.OwnerNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsThreatReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseThreat = "abuse_threat"
    }
}

extension Cloudflare.AbuseReportsThreatReport {
    public enum HostNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare.AbuseReportsThreatReport {
    public enum OwnerNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsNCSEIReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsNCSEIReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var hostNotification: Cloudflare.AbuseReportsNCSEIReport.HostNotification
        public var ncseiSubjectRepresentation: Bool
        public var ownerNotification: Cloudflare.AbuseReportsNCSEIReport.OwnerNotification
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?
        public var country: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsNCSEIReport.HostNotification,
            ncseiSubjectRepresentation: Bool,
            ownerNotification: Cloudflare.AbuseReportsNCSEIReport.OwnerNotification,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil,
            country: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.ncseiSubjectRepresentation = ncseiSubjectRepresentation
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.country = country
            self.act = .abuseNcsei
        }

        private init(
            act: Cloudflare.AbuseReportsNCSEIReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsNCSEIReport.HostNotification,
            ncseiSubjectRepresentation: Bool,
            ownerNotification: Cloudflare.AbuseReportsNCSEIReport.OwnerNotification,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?,
            country: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.ncseiSubjectRepresentation = ncseiSubjectRepresentation
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.country = country
        }
    }
}

extension Cloudflare.AbuseReportsNCSEIReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsNCSEIReport.HostNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsNCSEIReport.OwnerNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsNCSEIReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseNcsei = "abuse_ncsei"
    }
}

extension Cloudflare.AbuseReportsNCSEIReport {
    public enum HostNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare.AbuseReportsNCSEIReport {
    public enum OwnerNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthConfigSummary: Hashable, Sendable, JSON.Coded {
        public var authMode: Cloudflare.AuthConfigSummary.AuthMode?
        public var clientSecretVersion: Double?
        public var config: Cloudflare.AuthConfigSummary.Config?
        public var hasClientSecret: Bool?
        public var registrationInfo: Cloudflare.AuthConfigSummary.RegistrationInfo?

        public init(
            authMode: Cloudflare.AuthConfigSummary.AuthMode? = nil,
            clientSecretVersion: Double? = nil,
            config: Cloudflare.AuthConfigSummary.Config? = nil,
            hasClientSecret: Bool? = nil,
            registrationInfo: Cloudflare.AuthConfigSummary.RegistrationInfo? = nil
        ) {
            self.authMode = authMode
            self.clientSecretVersion = clientSecretVersion
            self.config = config
            self.hasClientSecret = hasClientSecret
            self.registrationInfo = registrationInfo
        }
    }
}

extension Cloudflare.AuthConfigSummary.AuthMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dcr": .dcr
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dcr: "dcr"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AuthConfigSummary {
    public enum AuthMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dcr
        case manual
        case other(String)
    }
}

extension Cloudflare.AuthConfigSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var authorizationEndpoint: String?
        public var issuer: String?
        public var resource: String?
        public var revocationEndpoint: String?
        public var tokenEndpoint: String?

        public init(authorizationEndpoint: String? = nil, issuer: String? = nil, resource: String? = nil, revocationEndpoint: String? = nil, tokenEndpoint: String? = nil) {
            self.authorizationEndpoint = authorizationEndpoint
            self.issuer = issuer
            self.resource = resource
            self.revocationEndpoint = revocationEndpoint
            self.tokenEndpoint = tokenEndpoint
        }
    }
}

extension Cloudflare.AuthConfigSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationInfo: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var redirectUris: [String]?
        public var scope: String?
        public var tokenEndpointAuthMethod: String?

        public init(clientId: String? = nil, redirectUris: [String]? = nil, scope: String? = nil, tokenEndpointAuthMethod: String? = nil) {
            self.clientId = clientId
            self.redirectUris = redirectUris
            self.scope = scope
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCa: Hashable, Sendable, JSON.Coded {
        public var aud: String?
        public var id: String?
        public var publicKey: String?

        public init(aud: String? = nil, id: String? = nil, publicKey: String? = nil) {
            self.aud = aud
            self.id = id
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var allowIframe: Bool?
        public var skipInterstitial: Bool?

        public init(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) {
            self.allowIframe = allowIframe
            self.skipInterstitial = skipInterstitial
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEndUserPublicDestination: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var overrides: [Cloudflare.AccessEndUserPublicDestination.Overrides]?
        public var type: String?

        public init(uri: String, overrides: [Cloudflare.AccessEndUserPublicDestination.Overrides]? = nil, type: String? = nil) {
            self.uri = uri
            self.overrides = overrides
            self.type = type
        }
    }
}

extension Cloudflare.AccessEndUserPublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserPublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessEndUserPublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessEndUserPublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessEndUserPublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEndUserWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessEndUserWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessEndUserWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessEndUserWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(type: Cloudflare.AccessEndUserWorkerDestination.TypeValue, workerId: String, overrides: [Cloudflare.AccessEndUserWorkerDestination.Overrides]?) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessEndUserWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessEndUserWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessEndUserWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessEndUserWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessEndUserWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEndUserPreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessEndUserPreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(type: Cloudflare.AccessEndUserPreviewWorkerDestination.TypeValue, workerId: String, overrides: [Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides]?) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessEndUserPreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserPreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessEndUserPreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessEndUserPreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEndUserAllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessEndUserAllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessEndUserAllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessEndUserAllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(type: Cloudflare.AccessEndUserAllWorkersDestination.TypeValue, overrides: [Cloudflare.AccessEndUserAllWorkersDestination.Overrides]?) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessEndUserAllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserAllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessEndUserAllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserAllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessEndUserAllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessEndUserAllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessEndUserAllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEndUserAllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessEndUserAllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(type: Cloudflare.AccessEndUserAllPreviewWorkersDestination.TypeValue, overrides: [Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides]?) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessEndUserAllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessEndUserAllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessEndUserAllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessEndUserAllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEndUserOauthConfiguration: Hashable, Sendable, JSON.Coded {
        @Absent(Cloudflare.AccessEndUserOauthConfiguration.Enabled.`true`)
        public let enabled: Cloudflare.AccessEndUserOauthConfiguration.Enabled
        public var deviceAuthorization: Cloudflare.AccessEndUserOauthConfiguration.DeviceAuthorization?
        public var dynamicClientRegistration: Cloudflare.AccessEndUserOauthConfiguration.DynamicClientRegistration?
        public var grant: Cloudflare.AccessEndUserOauthConfiguration.Grant?

        public init(
            deviceAuthorization: Cloudflare.AccessEndUserOauthConfiguration.DeviceAuthorization? = nil,
            dynamicClientRegistration: Cloudflare.AccessEndUserOauthConfiguration.DynamicClientRegistration? = nil,
            grant: Cloudflare.AccessEndUserOauthConfiguration.Grant? = nil
        ) {
            self.deviceAuthorization = deviceAuthorization
            self.dynamicClientRegistration = dynamicClientRegistration
            self.grant = grant
            self.enabled = .`true`
        }

        private init(
            enabled: Cloudflare.AccessEndUserOauthConfiguration.Enabled,
            deviceAuthorization: Cloudflare.AccessEndUserOauthConfiguration.DeviceAuthorization?,
            dynamicClientRegistration: Cloudflare.AccessEndUserOauthConfiguration.DynamicClientRegistration?,
            grant: Cloudflare.AccessEndUserOauthConfiguration.Grant?
        ) {
            self.enabled = enabled
            self.deviceAuthorization = deviceAuthorization
            self.dynamicClientRegistration = dynamicClientRegistration
            self.grant = grant
        }
    }
}

extension Cloudflare.AccessEndUserOauthConfiguration.Enabled {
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

extension Cloudflare.AccessEndUserOauthConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAuthorization: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare.AccessEndUserOauthConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicClientRegistration: Hashable, Sendable, JSON.Coded {
        public var allowAnyOnLocalhost: Bool?
        public var allowAnyOnLoopback: Bool?
        public var allowedUris: [String]?
        public var enabled: Bool?

        public init(allowAnyOnLocalhost: Bool? = nil, allowAnyOnLoopback: Bool? = nil, allowedUris: [String]? = nil, enabled: Bool? = nil) {
            self.allowAnyOnLocalhost = allowAnyOnLocalhost
            self.allowAnyOnLoopback = allowAnyOnLoopback
            self.allowedUris = allowedUris
            self.enabled = enabled
        }
    }
}

extension Cloudflare.AccessEndUserOauthConfiguration {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessEndUserOauthConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grant: Hashable, Sendable, JSON.Coded {
        public var accessTokenLifetime: String?
        public var sessionDuration: String?

        public init(accessTokenLifetime: String? = nil, sessionDuration: String? = nil) {
            self.accessTokenLifetime = accessTokenLifetime
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCorsHeaders: Hashable, Sendable, JSON.Coded {
        public var allowAllHeaders: Bool?
        public var allowAllMethods: Bool?
        public var allowAllOrigins: Bool?
        public var allowCredentials: Bool?
        public var allowedHeaders: [String]?
        public var allowedMethods: [Cloudflare.AccessCorsHeaders.AllowedMethods]?
        public var allowedOrigins: [String]?
        public var maxAge: Int64?

        public init(
            allowAllHeaders: Bool? = nil,
            allowAllMethods: Bool? = nil,
            allowAllOrigins: Bool? = nil,
            allowCredentials: Bool? = nil,
            allowedHeaders: [String]? = nil,
            allowedMethods: [Cloudflare.AccessCorsHeaders.AllowedMethods]? = nil,
            allowedOrigins: [String]? = nil,
            maxAge: Int64? = nil
        ) {
            self.allowAllHeaders = allowAllHeaders
            self.allowAllMethods = allowAllMethods
            self.allowAllOrigins = allowAllOrigins
            self.allowCredentials = allowCredentials
            self.allowedHeaders = allowedHeaders
            self.allowedMethods = allowedMethods
            self.allowedOrigins = allowedOrigins
            self.maxAge = maxAge
        }
    }
}

extension Cloudflare.AccessCorsHeaders.AllowedMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "OPTIONS": .options
            case "TRACE": .trace
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .options: "OPTIONS"
        case .trace: "TRACE"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessCorsHeaders {
    public enum AllowedMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case put
        case delete
        case connect
        case options
        case trace
        case patch
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOauthConfiguration: Hashable, Sendable, JSON.Coded {
        public var deviceAuthorization: Cloudflare.AccessOauthConfiguration.DeviceAuthorization?
        public var dynamicClientRegistration: Cloudflare.AccessOauthConfiguration.DynamicClientRegistration?
        public var enabled: Bool?
        public var grant: Cloudflare.AccessOauthConfiguration.Grant?

        public init(
            deviceAuthorization: Cloudflare.AccessOauthConfiguration.DeviceAuthorization? = nil,
            dynamicClientRegistration: Cloudflare.AccessOauthConfiguration.DynamicClientRegistration? = nil,
            enabled: Bool? = nil,
            grant: Cloudflare.AccessOauthConfiguration.Grant? = nil
        ) {
            self.deviceAuthorization = deviceAuthorization
            self.dynamicClientRegistration = dynamicClientRegistration
            self.enabled = enabled
            self.grant = grant
        }
    }
}

extension Cloudflare.AccessOauthConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAuthorization: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare.AccessOauthConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicClientRegistration: Hashable, Sendable, JSON.Coded {
        public var allowAnyOnLocalhost: Bool?
        public var allowAnyOnLoopback: Bool?
        public var allowedUris: [String]?
        public var enabled: Bool?

        public init(allowAnyOnLocalhost: Bool? = nil, allowAnyOnLoopback: Bool? = nil, allowedUris: [String]? = nil, enabled: Bool? = nil) {
            self.allowAnyOnLocalhost = allowAnyOnLocalhost
            self.allowAnyOnLoopback = allowAnyOnLoopback
            self.allowedUris = allowedUris
            self.enabled = enabled
        }
    }
}

extension Cloudflare.AccessOauthConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grant: Hashable, Sendable, JSON.Coded {
        public var accessTokenLifetime: String?
        public var sessionDuration: String?

        public init(accessTokenLifetime: String? = nil, sessionDuration: String? = nil) {
            self.accessTokenLifetime = accessTokenLifetime
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyLink: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var id: String?
        public var precedence: Int64?

        public init(accountId: String? = nil, id: String? = nil, precedence: Int64? = nil) {
            self.accountId = accountId
            self.id = id
            self.precedence = precedence
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLandingPageDesign: Hashable, Sendable, JSON.Coded {
        public var buttonColor: String?
        public var buttonTextColor: String?
        public var imageUrl: String?
        public var message: String?
        public var title: String?

        public init(buttonColor: String? = nil, buttonTextColor: String? = nil, imageUrl: String? = nil, message: String? = nil, title: String? = nil) {
            self.buttonColor = buttonColor
            self.buttonTextColor = buttonTextColor
            self.imageUrl = imageUrl
            self.message = message
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessInfraMfaConfig: Hashable, Sendable, JSON.Coded {
        public var allowedAuthenticators: [Cloudflare.AccessInfraMfaConfig.AllowedAuthenticators]?
        public var mfaDisabled: Bool?
        public var sessionDuration: String?

        public init(allowedAuthenticators: [Cloudflare.AccessInfraMfaConfig.AllowedAuthenticators]? = nil, mfaDisabled: Bool? = nil, sessionDuration: String? = nil) {
            self.allowedAuthenticators = allowedAuthenticators
            self.mfaDisabled = mfaDisabled
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare.AccessInfraMfaConfig.AllowedAuthenticators {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "piv_key": .pivKey
            case "ssh_fido2_key": .sshFido2Key
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pivKey: "piv_key"
        case .sshFido2Key: "ssh_fido2_key"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessInfraMfaConfig {
    public enum AllowedAuthenticators: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pivKey
        case sshFido2Key
        case other(String)
    }
}
