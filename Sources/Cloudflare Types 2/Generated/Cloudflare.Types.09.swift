public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveDatabaseSignatureResponse: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var signature: String
        public var timestamp: String

        public init(accountId: String, signature: String, timestamp: String) {
            self.accountId = accountId
            self.signature = signature
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveDatabaseSignatureResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountId": accountId as Any,
                "signature": "hidden",
                "timestamp": timestamp as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveMtlsCertificateBindingResponse: Hashable, Sendable, JSON.Coded {
        public var bindingStatus: Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse.BindingStatus
        public var id: String
        public var mtlsCertificateId: String

        public init(bindingStatus: Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse.BindingStatus, id: String, mtlsCertificateId: String) {
            self.bindingStatus = bindingStatus
            self.id = id
            self.mtlsCertificateId = mtlsCertificateId
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse.BindingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse {
    public enum BindingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pendingDeployment
        case pendingDeletion
        case deleted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCreateMemberWithRoles: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var roles: [String]
        public var status: Cloudflare.IamCreateMemberWithRoles.Status?

        public init(email: String, roles: [String], status: Cloudflare.IamCreateMemberWithRoles.Status? = nil) {
            self.email = email
            self.roles = roles
            self.status = status
        }
    }
}

extension Cloudflare.IamCreateMemberWithRoles.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamCreateMemberWithRoles {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors4: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var message: String?

        public init(code: Int64? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config5: Hashable, Sendable, JSON.Coded {
        public var invocationLogs: Bool?
        public var redactQueryString: Bool?

        public init(invocationLogs: Bool? = nil, redactQueryString: Bool? = nil) {
            self.invocationLogs = invocationLogs
            self.redactQueryString = redactQueryString
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply: Hashable, Sendable, JSON.Coded {
        public var result: JSON
        public var success: Bool

        public init(result: JSON, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cors: Hashable, Sendable, JSON.Coded {
        public var origins: [String]?

        public init(origins: [String]? = nil) {
            self.origins = origins
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compression: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.Compression.TypeValue?

        public init(type: Cloudflare.Compression.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare.Compression.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "gzip": .gzip
            case "deflate": .deflate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .gzip: "gzip"
        case .deflate: "deflate"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Compression {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case deflate
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String
        public var endpoint: String
        public var secretAccessKey: String

        public init(accessKeyId: String, endpoint: String, secretAccessKey: String) {
            self.accessKeyId = accessKeyId
            self.endpoint = endpoint
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesWorkersPipelinesBindingSource: Hashable, Sendable, JSON.Coded {
        public let format: Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.Format
        public var type: String

        public init(type: String) {
            self.type = type
            self.format = .json
        }

        private init(format: Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.Format, type: String) {
            self.format = format
            self.type = type
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.Format {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors10: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data4: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data5: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors3: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String

        public init(code: Double, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content2: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var superCategoryId: Int64?

        public init(id: Int64, name: String, superCategoryId: Int64? = nil) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var dnssecValid: Bool
        public var name: String
        public var type: String

        public init(address: String, dnssecValid: Bool, name: String, type: String) {
            self.address = address
            self.dnssecValid = dnssecValid
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers2: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSignals: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var details: JSON?
        @Named("durationMs")
        public var durationMs: Double?
        public var evidence: [Cloudflare.ContentSignals.Evidence]?
        public var message: String?
        @Named("messageRef")
        public var messageRef: Cloudflare.ContentSignals.MessageRef?

        public init(
            status: String,
            details: JSON? = nil,
            durationMs: Double? = nil,
            evidence: [Cloudflare.ContentSignals.Evidence]? = nil,
            message: String? = nil,
            messageRef: Cloudflare.ContentSignals.MessageRef? = nil
        ) {
            self.status = status
            self.details = details
            self.durationMs = durationMs
            self.evidence = evidence
            self.message = message
            self.messageRef = messageRef
        }
    }
}

extension Cloudflare.ContentSignals.Evidence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Finding: Hashable, Sendable, JSON.Coded {
        public var outcome: String
        public var summary: String

        public init(outcome: String, summary: String) {
            self.outcome = outcome
            self.summary = summary
        }
    }
}

extension Cloudflare.ContentSignals.Evidence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var url: String
        public var headers: JSON?

        public init(method: String, url: String, headers: JSON? = nil) {
            self.method = method
            self.url = url
            self.headers = headers
        }
    }
}

extension Cloudflare.ContentSignals.Evidence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var status: Int64
        @Named("statusText")
        public var statusText: String
        @Named("bodyPreview")
        public var bodyPreview: String?
        @Named("bodySize")
        public var bodySize: Int64?
        public var headers: JSON?
        @Named("redirectedTo")
        public var redirectedTo: String?

        public init(status: Int64, statusText: String, bodyPreview: String? = nil, bodySize: Int64? = nil, headers: JSON? = nil, redirectedTo: String? = nil) {
            self.status = status
            self.statusText = statusText
            self.bodyPreview = bodyPreview
            self.bodySize = bodySize
            self.headers = headers
            self.redirectedTo = redirectedTo
        }
    }
}

extension Cloudflare.ContentSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evidence: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var label: String
        public var finding: Cloudflare.ContentSignals.Evidence.Finding?
        public var request: Cloudflare.ContentSignals.Evidence.Request?
        public var response: Cloudflare.ContentSignals.Evidence.Response?

        public init(
            action: String,
            label: String,
            finding: Cloudflare.ContentSignals.Evidence.Finding? = nil,
            request: Cloudflare.ContentSignals.Evidence.Request? = nil,
            response: Cloudflare.ContentSignals.Evidence.Response? = nil
        ) {
            self.action = action
            self.label = label
            self.finding = finding
            self.request = request
            self.response = response
        }
    }
}

extension Cloudflare.ContentSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageRef: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var params: JSON?

        public init(code: String, params: JSON? = nil) {
            self.code = code
            self.params = params
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geoip: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var country: String
        public var countryName: String
        public var ll: [Double]
        public var region: String

        public init(city: String, country: String, countryName: String, ll: [Double], region: String) {
            self.city = city
            self.country = country
            self.countryName = countryName
            self.ll = ll
            self.region = region
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Cursors: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config4: Hashable, Sendable, JSON.Coded {
        public var basePath: String?
        public var htmlHandling: Cloudflare.Config4.HtmlHandling?
        public var notFoundHandling: Cloudflare.Config4.NotFoundHandling?
        public var runWorkerFirst: Cloudflare.Config4.RunWorkerFirst?

        public init(
            basePath: String? = nil,
            htmlHandling: Cloudflare.Config4.HtmlHandling? = nil,
            notFoundHandling: Cloudflare.Config4.NotFoundHandling? = nil,
            runWorkerFirst: Cloudflare.Config4.RunWorkerFirst? = nil
        ) {
            self.basePath = basePath
            self.htmlHandling = htmlHandling
            self.notFoundHandling = notFoundHandling
            self.runWorkerFirst = runWorkerFirst
        }
    }
}

extension Cloudflare.Config4.HtmlHandling {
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

extension Cloudflare.Config4.NotFoundHandling {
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

extension Cloudflare.Config4.RunWorkerFirst {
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

extension Cloudflare.Config4 {
    public enum HtmlHandling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoTrailingSlash
        case forceTrailingSlash
        case dropTrailingSlash
        case none
        case other(String)
    }
}

extension Cloudflare.Config4 {
    public enum NotFoundHandling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case _404Page
        case singlePageApplication
        case other(String)
    }
}

extension Cloudflare.Config4 {
    public enum RunWorkerFirst: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DispatchNamespaceOutbounds: Hashable, Sendable, JSON.Coded {
        public var namespaceId: String
        public var namespaceName: String
        public var workerId: String
        public var workerName: String

        public init(namespaceId: String, namespaceName: String, workerId: String, workerName: String) {
            self.namespaceId = namespaceId
            self.namespaceName = namespaceName
            self.workerId = workerId
            self.workerName = workerName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultRetention2: Hashable, Sendable, JSON.Coded {
        public var errorRetention: Cloudflare.DefaultRetention2.ErrorRetention?
        public var successRetention: Cloudflare.DefaultRetention2.SuccessRetention?

        public init(errorRetention: Cloudflare.DefaultRetention2.ErrorRetention? = nil, successRetention: Cloudflare.DefaultRetention2.SuccessRetention? = nil) {
            self.errorRetention = errorRetention
            self.successRetention = successRetention
        }
    }
}

extension Cloudflare.DefaultRetention2.ErrorRetention {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DefaultRetention2.SuccessRetention {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DefaultRetention2 {
    public enum ErrorRetention: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.DefaultRetention2 {
    public enum SuccessRetention: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error3: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var name: String

        public init(message: String, name: String) {
            self.message = message
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions2: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var nodes: [JSON]
        public let type: Cloudflare.Functions2.TypeValue

        public init(name: String, nodes: [JSON]) {
            self.name = name
            self.nodes = nodes
            self.type = .functionDef
        }

        private init(name: String, nodes: [JSON], type: Cloudflare.Functions2.TypeValue) {
            self.name = name
            self.nodes = nodes
            self.type = type
        }
    }
}

extension Cloudflare.Functions2.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Functions2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionDef = "function_def"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config6: Hashable, Sendable, JSON.Coded {
        public var retries: Cloudflare.Config6.Retries
        public var timeout: Cloudflare.Config6.Timeout

        public init(retries: Cloudflare.Config6.Retries, timeout: Cloudflare.Config6.Timeout) {
            self.retries = retries
            self.timeout = timeout
        }
    }
}

extension Cloudflare.Config6.Retries.Backoff {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "constant": .constant
            case "linear": .linear
            case "exponential": .exponential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .constant: "constant"
        case .linear: "linear"
        case .exponential: "exponential"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Config6.Retries.Delay {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Config6.Retries {
    public enum Backoff: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case constant
        case linear
        case exponential
        case other(String)
    }
}

extension Cloudflare.Config6.Retries {
    public enum Delay: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.Config6.Timeout {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Config6 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retries: Hashable, Sendable, JSON.Coded {
        public var backoff: Cloudflare.Config6.Retries.Backoff
        public var delay: Cloudflare.Config6.Retries.Delay
        public var limit: Int64

        public init(backoff: Cloudflare.Config6.Retries.Backoff, delay: Cloudflare.Config6.Retries.Delay, limit: Int64) {
            self.backoff = backoff
            self.delay = delay
            self.limit = limit
        }
    }
}

extension Cloudflare.Config6 {
    public enum Timeout: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Concurrency: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpRiskScoreIntegration: Hashable, Sendable, JSON.Coded {
        public var accountTag: String
        public var active: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let integrationType: Cloudflare.DlpRiskScoreIntegration.IntegrationType
        public var referenceId: String
        public var tenantUrl: String
        public var wellKnownUrl: String

        public init(
            accountTag: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            referenceId: String,
            tenantUrl: String,
            wellKnownUrl: String
        ) {
            self.accountTag = accountTag
            self.active = active
            self.createdAt = createdAt
            self.id = id
            self.referenceId = referenceId
            self.tenantUrl = tenantUrl
            self.wellKnownUrl = wellKnownUrl
            self.integrationType = .okta
        }

        private init(
            accountTag: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationType: Cloudflare.DlpRiskScoreIntegration.IntegrationType,
            referenceId: String,
            tenantUrl: String,
            wellKnownUrl: String
        ) {
            self.accountTag = accountTag
            self.active = active
            self.createdAt = createdAt
            self.id = id
            self.integrationType = integrationType
            self.referenceId = referenceId
            self.tenantUrl = tenantUrl
            self.wellKnownUrl = wellKnownUrl
        }
    }
}

extension Cloudflare.DlpRiskScoreIntegration.IntegrationType {
    public var description: String { rawValue }
}

extension Cloudflare.DlpRiskScoreIntegration {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "Okta"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackFeedbackDiagnosis: Hashable, Sendable, JSON.Coded {
        public var instructions: String
        public var promptVersion: String
        public var schemaVersion: Int64
        public var submit: Cloudflare.FeedbackFeedbackDiagnosis.Submit

        public init(instructions: String, promptVersion: String, schemaVersion: Int64, submit: Cloudflare.FeedbackFeedbackDiagnosis.Submit) {
            self.instructions = instructions
            self.promptVersion = promptVersion
            self.schemaVersion = schemaVersion
            self.submit = submit
        }
    }
}

extension Cloudflare.FeedbackFeedbackDiagnosis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var notes: String
        public var path: String
        public var schemaVersion: Int64
        public var type: String

        public init(method: String, notes: String, path: String, schemaVersion: Int64, type: String) {
            self.method = method
            self.notes = notes
            self.path = path
            self.schemaVersion = schemaVersion
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackFeedbackAgent: Hashable, Sendable, JSON.Coded {
        public var commands: [Cloudflare.FeedbackFeedbackAgent.Commands]?
        public var docsUrls: [String]?
        public var errors: [Cloudflare.FeedbackFeedbackAgent.Errors]?
        public var model: String?
        public var name: String?
        public var reproSteps: [String]?
        public var stats: Cloudflare.FeedbackFeedbackAgent.Stats?
        public var version: String?

        public init(
            commands: [Cloudflare.FeedbackFeedbackAgent.Commands]? = nil,
            docsUrls: [String]? = nil,
            errors: [Cloudflare.FeedbackFeedbackAgent.Errors]? = nil,
            model: String? = nil,
            name: String? = nil,
            reproSteps: [String]? = nil,
            stats: Cloudflare.FeedbackFeedbackAgent.Stats? = nil,
            version: String? = nil
        ) {
            self.commands = commands
            self.docsUrls = docsUrls
            self.errors = errors
            self.model = model
            self.name = name
            self.reproSteps = reproSteps
            self.stats = stats
            self.version = version
        }
    }
}

extension Cloudflare.FeedbackFeedbackAgent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var durationMs: Int64?
        public var exitCode: Int64?
        public var flags: [String]?

        public init(command: String, durationMs: Int64? = nil, exitCode: Int64? = nil, flags: [String]? = nil) {
            self.command = command
            self.durationMs = durationMs
            self.exitCode = exitCode
            self.flags = flags
        }
    }
}

extension Cloudflare.FeedbackFeedbackAgent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: String?
        public var command: String?

        public init(message: String, code: String? = nil, command: String? = nil) {
            self.message = message
            self.code = code
            self.command = command
        }
    }
}

extension Cloudflare.FeedbackFeedbackAgent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var durationMs: Int64?
        public var retries: Int64?
        public var toolCalls: Int64?
        public var turns: Int64?

        public init(durationMs: Int64? = nil, retries: Int64? = nil, toolCalls: Int64? = nil, turns: Int64? = nil) {
            self.durationMs = durationMs
            self.retries = retries
            self.toolCalls = toolCalls
            self.turns = turns
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackFeedbackClient: Hashable, Sendable, JSON.Coded {
        public var agentDetected: String?
        public var agentModelDetected: String?
        public var arch: String?
        public var cliDelegated: Bool?
        public var cliMode: Cloudflare.FeedbackFeedbackClient.CliMode?
        public var cliVersion: String?
        public var error: Cloudflare.FeedbackFeedbackClient.Error?
        public var isCi: Bool?
        public var isInteractive: Bool?
        public var lastCommand: Cloudflare.FeedbackFeedbackClient.LastCommand?
        public var nodeMajor: Int64?
        public var os: String?
        public var osRelease: String?
        public var packageManager: Cloudflare.FeedbackFeedbackClient.PackageManager?
        public var telemetryEnabled: Bool?

        public init(
            agentDetected: String? = nil,
            agentModelDetected: String? = nil,
            arch: String? = nil,
            cliDelegated: Bool? = nil,
            cliMode: Cloudflare.FeedbackFeedbackClient.CliMode? = nil,
            cliVersion: String? = nil,
            error: Cloudflare.FeedbackFeedbackClient.Error? = nil,
            isCi: Bool? = nil,
            isInteractive: Bool? = nil,
            lastCommand: Cloudflare.FeedbackFeedbackClient.LastCommand? = nil,
            nodeMajor: Int64? = nil,
            os: String? = nil,
            osRelease: String? = nil,
            packageManager: Cloudflare.FeedbackFeedbackClient.PackageManager? = nil,
            telemetryEnabled: Bool? = nil
        ) {
            self.agentDetected = agentDetected
            self.agentModelDetected = agentModelDetected
            self.arch = arch
            self.cliDelegated = cliDelegated
            self.cliMode = cliMode
            self.cliVersion = cliVersion
            self.error = error
            self.isCi = isCi
            self.isInteractive = isInteractive
            self.lastCommand = lastCommand
            self.nodeMajor = nodeMajor
            self.os = os
            self.osRelease = osRelease
            self.packageManager = packageManager
            self.telemetryEnabled = telemetryEnabled
        }
    }
}

extension Cloudflare.FeedbackFeedbackClient.CliMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ci": .ci
            case "interactive": .interactive
            case "non-interactive": .nonInteractive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ci: "ci"
        case .interactive: "interactive"
        case .nonInteractive: "non-interactive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FeedbackFeedbackClient.LastCommand.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FeedbackFeedbackClient.LastCommand {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case cancelled
        case other(String)
    }
}

extension Cloudflare.FeedbackFeedbackClient.PackageManager {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "npm": .npm
            case "pnpm": .pnpm
            case "yarn": .yarn
            case "bun": .bun
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .npm: "npm"
        case .pnpm: "pnpm"
        case .yarn: "yarn"
        case .bun: "bun"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FeedbackFeedbackClient {
    public enum CliMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ci
        case interactive
        case nonInteractive
        case other(String)
    }
}

extension Cloudflare.FeedbackFeedbackClient {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var stack: String?
        public var telemetryMessage: String?

        public init(message: String? = nil, stack: String? = nil, telemetryMessage: String? = nil) {
            self.message = message
            self.stack = stack
            self.telemetryMessage = telemetryMessage
        }
    }
}

extension Cloudflare.FeedbackFeedbackClient {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastCommand: Hashable, Sendable, JSON.Coded {
        public var argsUsed: [String]?
        public var command: String?
        public var errorCodes: [Int64]?
        public var errorType: String?
        public var exitCode: Int64?
        public var httpStatus: Int64?
        public var outcome: Cloudflare.FeedbackFeedbackClient.LastCommand.Outcome?

        public init(
            argsUsed: [String]? = nil,
            command: String? = nil,
            errorCodes: [Int64]? = nil,
            errorType: String? = nil,
            exitCode: Int64? = nil,
            httpStatus: Int64? = nil,
            outcome: Cloudflare.FeedbackFeedbackClient.LastCommand.Outcome? = nil
        ) {
            self.argsUsed = argsUsed
            self.command = command
            self.errorCodes = errorCodes
            self.errorType = errorType
            self.exitCode = exitCode
            self.httpStatus = httpStatus
            self.outcome = outcome
        }
    }
}

extension Cloudflare.FeedbackFeedbackClient {
    public enum PackageManager: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case npm
        case pnpm
        case yarn
        case bun
        case unknown
        case other(String)
    }
}
