public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import Form
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersTailConsumersScript: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var environment: String?
        public var namespace: String?

        public init(service: String, environment: String? = nil, namespace: String? = nil) {
            self.service = service
            self.environment = environment
            self.namespace = namespace
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersSubdomain: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var previewsEnabled: Bool

        public init(enabled: Bool, previewsEnabled: Bool) {
            self.enabled = enabled
            self.previewsEnabled = previewsEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersTail: Hashable, Sendable, JSON.Coded {
        public var expiresAt: String
        public var id: String
        public var url: String

        public init(expiresAt: String, id: String, url: String) {
            self.expiresAt = expiresAt
            self.id = id
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersUserLimits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?

        public init(cpuMs: Int64? = nil) {
            self.cpuMs = cpuMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersCacheOptions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var crossVersionCache: Bool?

        public init(enabled: Bool, crossVersionCache: Bool? = nil) {
            self.enabled = enabled
            self.crossVersionCache = crossVersionCache
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersAssets2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.WorkersAssets2.Config?
        public var jwt: String?

        public init(config: Cloudflare.WorkersAssets2.Config? = nil, jwt: String? = nil) {
            self.config = config
            self.jwt = jwt
        }
    }
}

extension Cloudflare.WorkersAssets2.Config.HtmlHandling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-trailing-slash": .autoTrailingSlash
            case "force-trailing-slash": .forceTrailingSlash
            case "drop-trailing-slash": .dropTrailingSlash
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoTrailingSlash: "auto-trailing-slash"
        case .forceTrailingSlash: "force-trailing-slash"
        case .dropTrailingSlash: "drop-trailing-slash"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersAssets2.Config.NotFoundHandling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "404-page": ._404Page
            case "single-page-application": .singlePageApplication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case ._404Page: "404-page"
        case .singlePageApplication: "single-page-application"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersAssets2.Config.RunWorkerFirst {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersAssets2.Config {
    public enum HtmlHandling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoTrailingSlash
        case forceTrailingSlash
        case dropTrailingSlash
        case none
        case other(String)
    }
}

extension Cloudflare.WorkersAssets2.Config {
    public enum NotFoundHandling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case _404Page
        case singlePageApplication
        case other(String)
    }
}

extension Cloudflare.WorkersAssets2.Config {
    public enum RunWorkerFirst: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.WorkersAssets2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("_headers")
        public var headers: String?
        @Named("_redirects")
        public var redirects: String?
        public var basePath: String?
        public var htmlHandling: Cloudflare.WorkersAssets2.Config.HtmlHandling?
        public var notFoundHandling: Cloudflare.WorkersAssets2.Config.NotFoundHandling?
        public var runWorkerFirst: Cloudflare.WorkersAssets2.Config.RunWorkerFirst?
        public var serveDirectly: Bool?

        public init(
            headers: String? = nil,
            redirects: String? = nil,
            basePath: String? = nil,
            htmlHandling: Cloudflare.WorkersAssets2.Config.HtmlHandling? = nil,
            notFoundHandling: Cloudflare.WorkersAssets2.Config.NotFoundHandling? = nil,
            runWorkerFirst: Cloudflare.WorkersAssets2.Config.RunWorkerFirst? = nil,
            serveDirectly: Bool? = nil
        ) {
            self.headers = headers
            self.redirects = redirects
            self.basePath = basePath
            self.htmlHandling = htmlHandling
            self.notFoundHandling = notFoundHandling
            self.runWorkerFirst = runWorkerFirst
            self.serveDirectly = serveDirectly
        }
    }
}

extension Cloudflare.WorkersAssets2: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "config": config as Any,
                "jwt": jwt.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersLimits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?
        public var subrequests: Int64?

        public init(cpuMs: Int64? = nil, subrequests: Int64? = nil) {
            self.cpuMs = cpuMs
            self.subrequests = subrequests
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersSingleStepMigrations: Hashable, Sendable, JSON.Coded {
        public var newTag: String?
        public var oldTag: String?
        public var deletedClasses: [String]?
        public var newClasses: [String]?
        public var newSqliteClasses: [String]?
        public var renamedClasses: [Cloudflare.WorkersSingleStepMigrations.RenamedClasses]?
        public var transferredClasses: [Cloudflare.WorkersSingleStepMigrations.TransferredClasses]?

        public init(
            newTag: String? = nil,
            oldTag: String? = nil,
            deletedClasses: [String]? = nil,
            newClasses: [String]? = nil,
            newSqliteClasses: [String]? = nil,
            renamedClasses: [Cloudflare.WorkersSingleStepMigrations.RenamedClasses]? = nil,
            transferredClasses: [Cloudflare.WorkersSingleStepMigrations.TransferredClasses]? = nil
        ) {
            self.newTag = newTag
            self.oldTag = oldTag
            self.deletedClasses = deletedClasses
            self.newClasses = newClasses
            self.newSqliteClasses = newSqliteClasses
            self.renamedClasses = renamedClasses
            self.transferredClasses = transferredClasses
        }
    }
}

extension Cloudflare.WorkersSingleStepMigrations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenamedClasses: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var to: String?

        public init(from: String? = nil, to: String? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare.WorkersSingleStepMigrations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferredClasses: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var fromScript: String?
        public var to: String?

        public init(from: String? = nil, fromScript: String? = nil, to: String? = nil) {
            self.from = from
            self.fromScript = fromScript
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservability2: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var headSamplingRate: Double?
        public var issues: Cloudflare.WorkersObservability2.Issues?
        public var logs: Cloudflare.WorkersObservability2.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.WorkersObservability2.Traces?

        public init(
            enabled: Bool,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.WorkersObservability2.Issues? = nil,
            logs: Cloudflare.WorkersObservability2.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.WorkersObservability2.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension Cloudflare.WorkersObservability2.Traces.PropagationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated": .authenticated
            case "accept": .accept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticated: "authenticated"
        case .accept: "accept"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservability2.Traces {
    public enum PropagationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticated
        case accept
        case other(String)
    }
}

extension Cloudflare.WorkersObservability2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare.WorkersObservability2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var invocationLogs: Bool
        public var destinations: [String]?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(enabled: Bool, invocationLogs: Bool, destinations: [String]? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.enabled = enabled
            self.invocationLogs = invocationLogs
            self.destinations = destinations
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension Cloudflare.WorkersObservability2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?
        public var propagationPolicy: Cloudflare.WorkersObservability2.Traces.PropagationPolicy?

        public init(
            destinations: [String]? = nil,
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            persist: Bool? = nil,
            propagationPolicy: Cloudflare.WorkersObservability2.Traces.PropagationPolicy? = nil
        ) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
            self.propagationPolicy = propagationPolicy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersSubdomain2: Hashable, Sendable, JSON.Coded {
        public var subdomain: String

        public init(subdomain: String) {
            self.subdomain = subdomain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersContainerItem: Hashable, Sendable, JSON.Coded {
        public var className: String

        public init(className: String) {
            self.className = className
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersEnvBindingItem: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?
        public var propagationPolicy: Cloudflare.Traces.PropagationPolicy?

        public init(destinations: [String]? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil, propagationPolicy: Cloudflare.Traces.PropagationPolicy? = nil) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
            self.propagationPolicy = propagationPolicy
        }
    }
}

extension Cloudflare.Traces.PropagationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated": .authenticated
            case "accept": .accept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticated: "authenticated"
        case .accept: "accept"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Traces {
    public enum PropagationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticated
        case accept
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Votes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var source: Cloudflare.Trigger.Source
        public var event: Cloudflare.Trigger.Event?

        public init(source: Cloudflare.Trigger.Source, event: Cloudflare.Trigger.Event? = nil) {
            self.source = source
            self.event = event
        }
    }
}

extension Cloudflare.Trigger.Event.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Trigger.Event {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.Trigger.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "api": .api
            case "binding": .binding
            case "event": .event
            case "cron": .cron
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .api: "api"
        case .binding: "binding"
        case .event: "event"
        case .cron: "cron"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var source: [String: Cloudflare.Trigger.Event.Source]
        public var type: String

        public init(source: [String: Cloudflare.Trigger.Event.Source], type: String) {
            self.source = source
            self.type = type
        }
    }
}

extension Cloudflare.Trigger {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case api
        case binding
        case event
        case cron
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelZeroTrustConnectivitySettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Errors]
        public var messages: [Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Messages]
        public var result: Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Result
        public let success: Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Success

        public init(
            errors: [Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Errors],
            messages: [Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Messages],
            result: Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Errors],
            messages: [Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Messages],
            result: Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Result,
            success: Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Success {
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

extension Cloudflare.TunnelZeroTrustConnectivitySettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelZeroTrustConnectivitySettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelZeroTrustConnectivitySettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var icmpProxyEnabled: Bool?
        public var offrampWarpEnabled: Bool?

        public init(icmpProxyEnabled: Bool? = nil, offrampWarpEnabled: Bool? = nil) {
            self.icmpProxyEnabled = icmpProxyEnabled
            self.offrampWarpEnabled = offrampWarpEnabled
        }
    }
}

extension Cloudflare.TunnelZeroTrustConnectivitySettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateRevokeResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificateRevokeResponse.Result?

        public init(result: Cloudflare.TlsCertificatesAndHostnamesCertificateRevokeResponse.Result? = nil) {
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateRevokeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String? = nil, revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.revokedAt = revokedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tlds: Hashable, Sendable, JSON.Coded {
        public var manager: String
        public var tld: String
        public var type: String

        public init(manager: String, tld: String, type: String) {
            self.manager = manager
            self.tld = tld
            self.type = type
        }
    }
}

extension Cloudflare {
    public indirect enum ZoneAnalyticsApiSinceForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension Cloudflare.ZoneAnalyticsApiSinceForm {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Int64.fields, node) { return .integer(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension Cloudflare {
    public indirect enum ZoneAnalyticsApiUntilForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension Cloudflare.ZoneAnalyticsApiUntilForm {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Int64.fields, node) { return .integer(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicCustomTopic: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var topic: String

        public init(label: String, topic: String) {
            self.label = label
            self.topic = topic
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesGeoRestrictions: Hashable, Sendable, JSON.Coded {
        public var label: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions.Label?

        public init(label: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions.Label? = nil) {
            self.label = label
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions.Label {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            case "highest_security": .highestSecurity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .highestSecurity: "highest_security"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions {
    public enum Label: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case highestSecurity
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomCertAndKey: Hashable, Sendable, JSON.Coded {
        public var customCertificate: String
        public var customKey: String

        public init(customCertificate: String, customKey: String) {
            self.customCertificate = customCertificate
            self.customKey = customKey
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCertAndKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "customCertificate": customCertificate as Any,
                "customKey": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesSslsettings: Hashable, Sendable, JSON.Coded {
        public var ciphers: [String]?
        public var earlyHints: Cloudflare.TlsCertificatesAndHostnamesSslsettings.EarlyHints?
        public var http2: Cloudflare.TlsCertificatesAndHostnamesSslsettings.Http2?
        public var minTlsVersion: Cloudflare.TlsCertificatesAndHostnamesSslsettings.MinTlsVersion?
        @Named("tls_1_3")
        public var tls13: Cloudflare.TlsCertificatesAndHostnamesSslsettings.Tls13?

        public init(
            ciphers: [String]? = nil,
            earlyHints: Cloudflare.TlsCertificatesAndHostnamesSslsettings.EarlyHints? = nil,
            http2: Cloudflare.TlsCertificatesAndHostnamesSslsettings.Http2? = nil,
            minTlsVersion: Cloudflare.TlsCertificatesAndHostnamesSslsettings.MinTlsVersion? = nil,
            tls13: Cloudflare.TlsCertificatesAndHostnamesSslsettings.Tls13? = nil
        ) {
            self.ciphers = ciphers
            self.earlyHints = earlyHints
            self.http2 = http2
            self.minTlsVersion = minTlsVersion
            self.tls13 = tls13
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings.EarlyHints {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings.Http2 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings.MinTlsVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0": ._10
            case "1.1": ._11
            case "1.2": ._12
            case "1.3": ._13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10: "1.0"
        case ._11: "1.1"
        case ._12: "1.2"
        case ._13: "1.3"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings.Tls13 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings {
    public enum EarlyHints: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings {
    public enum Http2: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings {
    public enum MinTlsVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesSslsettings {
    public enum Tls13: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesAnomalyRule: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var group: Cloudflare.WafManagedRulesAnomalyRule.Group
        public var id: String
        public var packageId: String
        public var priority: String
        public var allowedModes: [Cloudflare.WafManagedRulesAnomalyRule.AllowedModes]
        public var mode: Cloudflare.WafManagedRulesAnomalyRule.Mode

        public init(
            description: String,
            group: Cloudflare.WafManagedRulesAnomalyRule.Group,
            id: String,
            packageId: String,
            priority: String,
            allowedModes: [Cloudflare.WafManagedRulesAnomalyRule.AllowedModes],
            mode: Cloudflare.WafManagedRulesAnomalyRule.Mode
        ) {
            self.description = description
            self.group = group
            self.id = id
            self.packageId = packageId
            self.priority = priority
            self.allowedModes = allowedModes
            self.mode = mode
        }
    }
}

extension Cloudflare.WafManagedRulesAnomalyRule.AllowedModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WafManagedRulesAnomalyRule.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WafManagedRulesAnomalyRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.WafManagedRulesAnomalyRule {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.WafManagedRulesAnomalyRule {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
