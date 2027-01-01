public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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
    public struct Result2: Hashable, Sendable, JSON.Coded {
        public var emails: [Cloudflare.AbuseReportsEmailListItem]

        public init(emails: [Cloudflare.AbuseReportsEmailListItem]) {
            self.emails = emails
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result7: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var id: String
        public var name: String
        public var servers: [Cloudflare.Result7.Servers]
        public var allowCodeMode: Bool?
        public var codeMode: Cloudflare.Result7.CodeMode?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var description: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: String?
        public var secureWebGateway: Bool?

        public init(
            hostname: String,
            id: String,
            name: String,
            servers: [Cloudflare.Result7.Servers],
            allowCodeMode: Bool? = nil,
            codeMode: Cloudflare.Result7.CodeMode? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: String? = nil,
            secureWebGateway: Bool? = nil
        ) {
            self.hostname = hostname
            self.id = id
            self.name = name
            self.servers = servers
            self.allowCodeMode = allowCodeMode
            self.codeMode = codeMode
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.secureWebGateway = secureWebGateway
        }
    }
}

extension Cloudflare.Result7.CodeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "opt_in": .optIn
            case "default_on": .defaultOn
            case "enforced": .enforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .optIn: "opt_in"
        case .defaultOn: "default_on"
        case .enforced: "enforced"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result7.Servers.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth": .oauth
            case "bearer": .bearer
            case "unauthenticated": .unauthenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth: "oauth"
        case .bearer: "bearer"
        case .unauthenticated: "unauthenticated"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result7.Servers.AuthenticationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_required": .notRequired
            case "required": .required
            case "connected": .connected
            case "stale": .stale
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRequired: "not_required"
        case .required: "required"
        case .connected: "connected"
        case .stale: "stale"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result7.Servers.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "waiting": .waiting
            case "ready": .ready
            case "stale": .stale
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waiting: "waiting"
        case .ready: "ready"
        case .stale: "stale"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result7.Servers.XaaMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "allow_unadvertised": .allowUnadvertised
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .allowUnadvertised: "allow_unadvertised"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result7.Servers.XaaSupport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "advertised": .advertised
            case "not_advertised": .notAdvertised
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .advertised: "advertised"
        case .notAdvertised: "not_advertised"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result7.Servers {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case bearer
        case unauthenticated
        case other(String)
    }
}

extension Cloudflare.Result7.Servers {
    public enum AuthenticationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRequired
        case required
        case connected
        case stale
        case manual
        case other(String)
    }
}

extension Cloudflare.Result7.Servers {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waiting
        case ready
        case stale
        case error
        case other(String)
    }
}

extension Cloudflare.Result7.Servers {
    public enum XaaMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case allowUnadvertised
        case off
        case other(String)
    }
}

extension Cloudflare.Result7.Servers {
    public enum XaaSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case advertised
        case notAdvertised
        case other(String)
    }
}

extension Cloudflare.Result7 {
    public enum CodeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case optIn
        case defaultOn
        case enforced
        case other(String)
    }
}

extension Cloudflare.Result7 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Servers: Hashable, Sendable, JSON.Coded {
        public var authType: Cloudflare.Result7.Servers.AuthType
        public var hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: String
        public var name: String
        public var prompts: [JSON]
        public var serverId: String
        public var tools: [JSON]
        public var authConfigSummary: Cloudflare.AuthConfigSummary?
        public var authenticationStatus: Cloudflare.Result7.Servers.AuthenticationStatus?
        public var automaticXaaEnabled: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var defaultDisabled: Bool?
        public var description: String?
        public var error: String?
        public var errorDetails: Cloudflare.ErrorDetails?
        public var isSharedOauthCallbackEnabled: Bool?
        public var lastSuccessfulSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSynced: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: String?
        public var onBehalf: Bool?
        public var registeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var secureWebGateway: Bool?
        public var status: Cloudflare.Result7.Servers.Status?
        public var updatedPrompts: [Cloudflare.UpdatedPrompts]?
        public var updatedTools: [Cloudflare.UpdatedPrompts]?
        public var xaaLastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var xaaMode: Cloudflare.Result7.Servers.XaaMode?
        public var xaaSupport: Cloudflare.Result7.Servers.XaaSupport?

        @inline(never)
        public init(
            authType: Cloudflare.Result7.Servers.AuthType,
            hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: String,
            name: String,
            prompts: [JSON],
            serverId: String,
            tools: [JSON],
            authConfigSummary: Cloudflare.AuthConfigSummary? = nil,
            authenticationStatus: Cloudflare.Result7.Servers.AuthenticationStatus? = nil,
            automaticXaaEnabled: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            defaultDisabled: Bool? = nil,
            description: String? = nil,
            error: String? = nil,
            errorDetails: Cloudflare.ErrorDetails? = nil,
            isSharedOauthCallbackEnabled: Bool? = nil,
            lastSuccessfulSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSynced: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: String? = nil,
            onBehalf: Bool? = nil,
            registeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            secureWebGateway: Bool? = nil,
            status: Cloudflare.Result7.Servers.Status? = nil,
            updatedPrompts: [Cloudflare.UpdatedPrompts]? = nil,
            updatedTools: [Cloudflare.UpdatedPrompts]? = nil,
            xaaLastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            xaaMode: Cloudflare.Result7.Servers.XaaMode? = nil,
            xaaSupport: Cloudflare.Result7.Servers.XaaSupport? = nil
        ) {
            self.authType = authType
            self.hostname = hostname
            self.id = id
            self.name = name
            self.prompts = prompts
            self.serverId = serverId
            self.tools = tools
            self.authConfigSummary = authConfigSummary
            self.authenticationStatus = authenticationStatus
            self.automaticXaaEnabled = automaticXaaEnabled
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.defaultDisabled = defaultDisabled
            self.description = description
            self.error = error
            self.errorDetails = errorDetails
            self.isSharedOauthCallbackEnabled = isSharedOauthCallbackEnabled
            self.lastSuccessfulSync = lastSuccessfulSync
            self.lastSynced = lastSynced
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.onBehalf = onBehalf
            self.registeredAt = registeredAt
            self.secureWebGateway = secureWebGateway
            self.status = status
            self.updatedPrompts = updatedPrompts
            self.updatedTools = updatedTools
            self.xaaLastCheckedAt = xaaLastCheckedAt
            self.xaaMode = xaaMode
            self.xaaSupport = xaaSupport
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Servers: Hashable, Sendable, JSON.Coded {
        public var serverId: String
        public var defaultDisabled: Bool?
        public var onBehalf: Bool?
        public var updatedPrompts: [Cloudflare.UpdatedPrompts2]?
        public var updatedTools: [Cloudflare.UpdatedPrompts2]?

        public init(serverId: String, defaultDisabled: Bool? = nil, onBehalf: Bool? = nil, updatedPrompts: [Cloudflare.UpdatedPrompts2]? = nil, updatedTools: [Cloudflare.UpdatedPrompts2]? = nil) {
            self.serverId = serverId
            self.defaultDisabled = defaultDisabled
            self.onBehalf = onBehalf
            self.updatedPrompts = updatedPrompts
            self.updatedTools = updatedTools
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result8: Hashable, Sendable, JSON.Coded {
        public var authType: Cloudflare.Result8.AuthType
        public var hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: String
        public var name: String
        public var prompts: [JSON]
        public var tools: [JSON]
        public var authConfigSummary: Cloudflare.AuthConfigSummary?
        public var authenticationStatus: Cloudflare.Result8.AuthenticationStatus?
        public var automaticXaaEnabled: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var description: String?
        public var error: String?
        public var errorDetails: Cloudflare.ErrorDetails?
        public var isSharedOauthCallbackEnabled: Bool?
        public var lastSuccessfulSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSynced: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: String?
        public var registeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var secureWebGateway: Bool?
        public var status: Cloudflare.Result8.Status?
        public var updatedPrompts: [Cloudflare.UpdatedPrompts2]?
        public var updatedTools: [Cloudflare.UpdatedPrompts2]?
        public var xaaLastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var xaaMode: Cloudflare.Result8.XaaMode?
        public var xaaSupport: Cloudflare.Result8.XaaSupport?

        @inline(never)
        public init(
            authType: Cloudflare.Result8.AuthType,
            hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: String,
            name: String,
            prompts: [JSON],
            tools: [JSON],
            authConfigSummary: Cloudflare.AuthConfigSummary? = nil,
            authenticationStatus: Cloudflare.Result8.AuthenticationStatus? = nil,
            automaticXaaEnabled: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            error: String? = nil,
            errorDetails: Cloudflare.ErrorDetails? = nil,
            isSharedOauthCallbackEnabled: Bool? = nil,
            lastSuccessfulSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSynced: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: String? = nil,
            registeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            secureWebGateway: Bool? = nil,
            status: Cloudflare.Result8.Status? = nil,
            updatedPrompts: [Cloudflare.UpdatedPrompts2]? = nil,
            updatedTools: [Cloudflare.UpdatedPrompts2]? = nil,
            xaaLastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            xaaMode: Cloudflare.Result8.XaaMode? = nil,
            xaaSupport: Cloudflare.Result8.XaaSupport? = nil
        ) {
            self.authType = authType
            self.hostname = hostname
            self.id = id
            self.name = name
            self.prompts = prompts
            self.tools = tools
            self.authConfigSummary = authConfigSummary
            self.authenticationStatus = authenticationStatus
            self.automaticXaaEnabled = automaticXaaEnabled
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.error = error
            self.errorDetails = errorDetails
            self.isSharedOauthCallbackEnabled = isSharedOauthCallbackEnabled
            self.lastSuccessfulSync = lastSuccessfulSync
            self.lastSynced = lastSynced
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.registeredAt = registeredAt
            self.secureWebGateway = secureWebGateway
            self.status = status
            self.updatedPrompts = updatedPrompts
            self.updatedTools = updatedTools
            self.xaaLastCheckedAt = xaaLastCheckedAt
            self.xaaMode = xaaMode
            self.xaaSupport = xaaSupport
        }
    }
}

extension Cloudflare.Result8.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth": .oauth
            case "bearer": .bearer
            case "unauthenticated": .unauthenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth: "oauth"
        case .bearer: "bearer"
        case .unauthenticated: "unauthenticated"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result8.AuthenticationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_required": .notRequired
            case "required": .required
            case "connected": .connected
            case "stale": .stale
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRequired: "not_required"
        case .required: "required"
        case .connected: "connected"
        case .stale: "stale"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result8.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "waiting": .waiting
            case "ready": .ready
            case "stale": .stale
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waiting: "waiting"
        case .ready: "ready"
        case .stale: "stale"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result8.XaaMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "allow_unadvertised": .allowUnadvertised
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .allowUnadvertised: "allow_unadvertised"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result8.XaaSupport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "advertised": .advertised
            case "not_advertised": .notAdvertised
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .advertised: "advertised"
        case .notAdvertised: "not_advertised"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result8 {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case bearer
        case unauthenticated
        case other(String)
    }
}

extension Cloudflare.Result8 {
    public enum AuthenticationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRequired
        case required
        case connected
        case stale
        case manual
        case other(String)
    }
}

extension Cloudflare.Result8 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waiting
        case ready
        case stale
        case error
        case other(String)
    }
}

extension Cloudflare.Result8 {
    public enum XaaMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case allowUnadvertised
        case off
        case other(String)
    }
}

extension Cloudflare.Result8 {
    public enum XaaSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case advertised
        case notAdvertised
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result14: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enable: Bool
        public var filters: [Cloudflare.Filters]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enable: Bool,
            filters: [Cloudflare.Filters],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String
        ) {
            self.createdAt = createdAt
            self.enable = enable
            self.filters = filters
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result15: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var datasets: [Cloudflare.Result15.Datasets]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var processed: Bool
        public var results: [Cloudflare.Result15.Results]
        public var totalLogs: Double

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            datasets: [Cloudflare.Result15.Datasets],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            processed: Bool,
            results: [Cloudflare.Result15.Results],
            totalLogs: Double
        ) {
            self.createdAt = createdAt
            self.datasets = datasets
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.processed = processed
            self.results = results
            self.totalLogs = totalLogs
        }
    }
}

extension Cloudflare.Result15 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var accountTag: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enable: Bool
        public var filters: [Cloudflare.Filters]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String

        public init(
            accountId: String,
            accountTag: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enable: Bool,
            filters: [Cloudflare.Filters],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String
        ) {
            self.accountId = accountId
            self.accountTag = accountTag
            self.createdAt = createdAt
            self.enable = enable
            self.filters = filters
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
        }
    }
}

extension Cloudflare.Result15 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var evaluationId: String
        public var evaluationTypeId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var result: String
        public var status: Double
        public var statusDescription: String
        public var totalLogs: Double

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            evaluationId: String,
            evaluationTypeId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            result: String,
            status: Double,
            statusDescription: String,
            totalLogs: Double
        ) {
            self.createdAt = createdAt
            self.evaluationId = evaluationId
            self.evaluationTypeId = evaluationTypeId
            self.id = id
            self.modifiedAt = modifiedAt
            self.result = result
            self.status = status
            self.statusDescription = statusDescription
            self.totalLogs = totalLogs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result16: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var gatewayId: String
        public var id: String
        public var models: [Cloudflare.Models]
        public var name: String
        public var updatedAt: Int64
        public var routing: Cloudflare.Routing?

        public init(createdAt: Int64, gatewayId: String, id: String, models: [Cloudflare.Models], name: String, updatedAt: Int64, routing: Cloudflare.Routing? = nil) {
            self.createdAt = createdAt
            self.gatewayId = gatewayId
            self.id = id
            self.models = models
            self.name = name
            self.updatedAt = updatedAt
            self.routing = routing
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result17: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.Action
        public var actor: String
        public var condition: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var resource: Cloudflare.Resource4

        public init(
            action: Cloudflare.Action,
            actor: String,
            condition: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            resource: Cloudflare.Resource4
        ) {
            self.action = action
            self.actor = actor
            self.condition = condition
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.resource = resource
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimits: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var rules: [Cloudflare.SpendLimits.Rules]?

        public init(enabled: Bool? = nil, rules: [Cloudflare.SpendLimits.Rules]? = nil) {
            self.enabled = enabled
            self.rules = rules
        }
    }
}

extension Cloudflare.SpendLimits.Rules.LimitType {
    public var description: String { rawValue }
}

extension Cloudflare.SpendLimits.Rules.Metadata.Partition.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.SpendLimits.Rules.Metadata.Partition {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case partition
    }
}

extension Cloudflare.SpendLimits.Rules.Metadata.Filter.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.SpendLimits.Rules.Metadata.Filter {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filter
    }
}

extension Cloudflare.SpendLimits.Rules.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("filter") { return .filter(try Cloudflare.SpendLimits.Rules.Metadata.Filter.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("partition") { return .partition(try Cloudflare.SpendLimits.Rules.Metadata.Partition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .partition(let value): try Cloudflare.SpendLimits.Rules.Metadata.Partition.coder.json(value)
                case .filter(let value): try Cloudflare.SpendLimits.Rules.Metadata.Filter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpendLimits.Rules.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Partition: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.SpendLimits.Rules.Metadata.Partition.Mode

        public init() {
            self.mode = .partition
        }

        private init(mode: Cloudflare.SpendLimits.Rules.Metadata.Partition.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.SpendLimits.Rules.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.SpendLimits.Rules.Metadata.Filter.Mode
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.mode = .filter
        }

        private init(mode: Cloudflare.SpendLimits.Rules.Metadata.Filter.Mode, values: [String]) {
            self.mode = mode
            self.values = values
        }
    }
}

extension Cloudflare.SpendLimits.Rules.Technique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpendLimits.Rules {
    public enum LimitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cost
    }
}

extension Cloudflare.SpendLimits.Rules {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case partition(Cloudflare.SpendLimits.Rules.Metadata.Partition)
        indirect case filter(Cloudflare.SpendLimits.Rules.Metadata.Filter)
        case other(JSON)
    }
}

extension Cloudflare.SpendLimits.Rules {
    public enum Technique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension Cloudflare.SpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        @Named("limitType")
        public let limitType: Cloudflare.SpendLimits.Rules.LimitType
        public var window: Int64
        public var enabled: Bool?
        public var id: String?
        public var metadata: [String: Cloudflare.SpendLimits.Rules.Metadata]?
        public var model: Cloudflare.Model?
        public var provider: Cloudflare.Model?
        public var technique: Cloudflare.SpendLimits.Rules.Technique?

        public init(
            limit: Int64,
            window: Int64,
            enabled: Bool? = nil,
            id: String? = nil,
            metadata: [String: Cloudflare.SpendLimits.Rules.Metadata]? = nil,
            model: Cloudflare.Model? = nil,
            provider: Cloudflare.Model? = nil,
            technique: Cloudflare.SpendLimits.Rules.Technique? = nil
        ) {
            self.limit = limit
            self.window = window
            self.enabled = enabled
            self.id = id
            self.metadata = metadata
            self.model = model
            self.provider = provider
            self.technique = technique
            self.limitType = .cost
        }

        private init(
            limit: Int64,
            limitType: Cloudflare.SpendLimits.Rules.LimitType,
            window: Int64,
            enabled: Bool?,
            id: String?,
            metadata: [String: Cloudflare.SpendLimits.Rules.Metadata]?,
            model: Cloudflare.Model?,
            provider: Cloudflare.Model?,
            technique: Cloudflare.SpendLimits.Rules.Technique?
        ) {
            self.limit = limit
            self.limitType = limitType
            self.window = window
            self.enabled = enabled
            self.id = id
            self.metadata = metadata
            self.model = model
            self.provider = provider
            self.technique = technique
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEndpointParams: Hashable, Sendable, JSON.Coded {
        public var authorizedHosts: [String]?
        public var chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2?
        public var customDomains: [String]?
        public var defaultDomainEnabled: Bool?
        public var enabled: Bool?
        public var mcp: Cloudflare.PublicEndpointParams.Mcp?
        public var rateLimit: Cloudflare.PublicEndpointParams.RateLimit?
        public var searchEndpoint: Cloudflare.ChatCompletionsEndpoint2?

        public init(
            authorizedHosts: [String]? = nil,
            chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil,
            customDomains: [String]? = nil,
            defaultDomainEnabled: Bool? = nil,
            enabled: Bool? = nil,
            mcp: Cloudflare.PublicEndpointParams.Mcp? = nil,
            rateLimit: Cloudflare.PublicEndpointParams.RateLimit? = nil,
            searchEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil
        ) {
            self.authorizedHosts = authorizedHosts
            self.chatCompletionsEndpoint = chatCompletionsEndpoint
            self.customDomains = customDomains
            self.defaultDomainEnabled = defaultDomainEnabled
            self.enabled = enabled
            self.mcp = mcp
            self.rateLimit = rateLimit
            self.searchEndpoint = searchEndpoint
        }
    }
}

extension Cloudflare.PublicEndpointParams.RateLimit.Technique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PublicEndpointParams.RateLimit {
    public enum Technique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension Cloudflare.PublicEndpointParams {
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

extension Cloudflare.PublicEndpointParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var periodMs: Int64?
        public var requests: Int64?
        public var technique: Cloudflare.PublicEndpointParams.RateLimit.Technique?

        public init(periodMs: Int64? = nil, requests: Int64? = nil, technique: Cloudflare.PublicEndpointParams.RateLimit.Technique? = nil) {
            self.periodMs = periodMs
            self.requests = requests
            self.technique = technique
        }
    }
}
