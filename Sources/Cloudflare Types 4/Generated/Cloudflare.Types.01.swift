public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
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
    public struct ResultInfo2: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo8: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?
        public var perPage: Int64?

        public init(count: Int64? = nil, cursor: String? = nil, perPage: Int64? = nil) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result9: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, name: String, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result11: Hashable, Sendable, JSON.Coded {
        public var accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var model: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var changedBy: String?
        public var costIn: Double?
        public var costOut: Double?
        public var costType: String?
        public var enable: Bool?
        public var modelRule: Cloudflare.Result11.ModelRule?
        public var tokenPricing: String?
        public var weight: Int64?

        public init(
            accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            model: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            changedBy: String? = nil,
            costIn: Double? = nil,
            costOut: Double? = nil,
            costType: String? = nil,
            enable: Bool? = nil,
            modelRule: Cloudflare.Result11.ModelRule? = nil,
            tokenPricing: String? = nil,
            weight: Int64? = nil
        ) {
            self.accountProviderId = accountProviderId
            self.createdAt = createdAt
            self.id = id
            self.model = model
            self.modifiedAt = modifiedAt
            self.changedBy = changedBy
            self.costIn = costIn
            self.costOut = costOut
            self.costType = costType
            self.enable = enable
            self.modelRule = modelRule
            self.tokenPricing = tokenPricing
            self.weight = weight
        }
    }
}

extension Cloudflare.Result11.ModelRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "starts-with": .startsWith
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .startsWith: "starts-with"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result11 {
    public enum ModelRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case contains
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result10: Hashable, Sendable, JSON.Coded {
        public var baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var slug: String
        public var beta: Bool?
        public var curlExample: String?
        public var description: String?
        public var enable: Bool?
        public var headers: String?
        public var jsExample: String?
        public var link: String?
        public var logo: String?
        public var position: Int64?

        public init(
            baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            slug: String,
            beta: Bool? = nil,
            curlExample: String? = nil,
            description: String? = nil,
            enable: Bool? = nil,
            headers: String? = nil,
            jsExample: String? = nil,
            link: String? = nil,
            logo: String? = nil,
            position: Int64? = nil
        ) {
            self.baseUrl = baseUrl
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.slug = slug
            self.beta = beta
            self.curlExample = curlExample
            self.description = description
            self.enable = enable
            self.headers = headers
            self.jsExample = jsExample
            self.link = link
            self.logo = logo
            self.position = position
        }
    }
}

extension Cloudflare.Result10: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "baseUrl": baseUrl as Any,
                "createdAt": createdAt as Any,
                "id": id as Any,
                "modifiedAt": modifiedAt as Any,
                "name": name as Any,
                "slug": slug as Any,
                "beta": beta as Any,
                "curlExample": curlExample as Any,
                "description": description as Any,
                "enable": enable as Any,
                "headers": headers.map { _ in "hidden" } as Any,
                "jsExample": jsExample as Any,
                "link": link as Any,
                "logo": logo as Any,
                "position": position as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo5: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Result13: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var gatewayId: String
        public var hostname: String
        public var modifiedAt: Int64
        public var status: Cloudflare.Result13.Status
        public var sslHostnameId: String?

        public init(createdAt: Int64, gatewayId: String, hostname: String, modifiedAt: Int64, status: Cloudflare.Result13.Status, sslHostnameId: String? = nil) {
            self.createdAt = createdAt
            self.gatewayId = gatewayId
            self.hostname = hostname
            self.modifiedAt = modifiedAt
            self.status = status
            self.sslHostnameId = sslHostnameId
        }
    }
}

extension Cloudflare.Result13.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_dcv": .pendingDcv
            case "active": .active
            case "blocked": .blocked
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDcv: "pending_dcv"
        case .active: "active"
        case .blocked: "blocked"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result13 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDcv
        case active
        case blocked
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routing: Hashable, Sendable, JSON.Coded {
        public var algorithm: Cloudflare.Routing.Algorithm?
        public var mode: Cloudflare.Routing.Mode?

        public init(algorithm: Cloudflare.Routing.Algorithm? = nil, mode: Cloudflare.Routing.Mode? = nil) {
            self.algorithm = algorithm
            self.mode = mode
        }
    }
}

extension Cloudflare.Routing.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preferred": .preferred
            case "smart": .smart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferred: "preferred"
        case .smart: "smart"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Routing.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cost": .cost
            case "best": .best
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cost: "cost"
        case .best: "best"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Routing {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case smart
        case other(String)
    }
}

extension Cloudflare.Routing {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cost
        case best
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource4: Hashable, Sendable, JSON.Coded {
        public var models: [String]?
        public var providers: [String]?

        public init(models: [String]? = nil, providers: [String]? = nil) {
            self.models = models
            self.providers = providers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result19: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var defaultConfig: Bool
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var providerSlug: String
        public var secretId: String
        public var secretPreview: String
        public var awsRole: Cloudflare.Result19.AwsRole?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var rateLimit: Double?
        public var rateLimitPeriod: Double?
        public var secretName: String?

        public init(
            alias: String,
            defaultConfig: Bool,
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            providerSlug: String,
            secretId: String,
            secretPreview: String,
            awsRole: Cloudflare.Result19.AwsRole? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            rateLimit: Double? = nil,
            rateLimitPeriod: Double? = nil,
            secretName: String? = nil
        ) {
            self.alias = alias
            self.defaultConfig = defaultConfig
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.providerSlug = providerSlug
            self.secretId = secretId
            self.secretPreview = secretPreview
            self.awsRole = awsRole
            self.lastUsedAt = lastUsedAt
            self.rateLimit = rateLimit
            self.rateLimitPeriod = rateLimitPeriod
            self.secretName = secretName
        }
    }
}

extension Cloudflare.Result19.AwsRole.SourceIdentity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uuid": .uuid
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uuid: "uuid"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result19.AwsRole {
    public enum SourceIdentity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uuid
        case email
        case other(String)
    }
}

extension Cloudflare.Result19 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsRole: Hashable, Sendable, JSON.Coded {
        public var identityTracking: Bool
        public var oidcAudience: String
        public var oidcIssuer: String
        public var oidcSubject: String
        public var roleArn: String
        public var roleSessionName: String
        public var sourceIdentity: Cloudflare.Result19.AwsRole.SourceIdentity
        public var stsRegion: String

        public init(
            identityTracking: Bool,
            oidcAudience: String,
            oidcIssuer: String,
            oidcSubject: String,
            roleArn: String,
            roleSessionName: String,
            sourceIdentity: Cloudflare.Result19.AwsRole.SourceIdentity,
            stsRegion: String
        ) {
            self.identityTracking = identityTracking
            self.oidcAudience = oidcAudience
            self.oidcIssuer = oidcIssuer
            self.oidcSubject = oidcSubject
            self.roleArn = roleArn
            self.roleSessionName = roleSessionName
            self.sourceIdentity = sourceIdentity
            self.stsRegion = stsRegion
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stripe: Hashable, Sendable, JSON.Coded {
        public var authorization: String
        public var usageEvents: [Cloudflare.Stripe.UsageEvents]

        public init(authorization: String, usageEvents: [Cloudflare.Stripe.UsageEvents]) {
            self.authorization = authorization
            self.usageEvents = usageEvents
        }
    }
}

extension Cloudflare.Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageEvents: Hashable, Sendable, JSON.Coded {
        public var payload: String

        public init(payload: String) {
            self.payload = payload
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrievalOptions: Hashable, Sendable, JSON.Coded {
        public var boostBy: [Cloudflare.RetrievalOptions.BoostBy]?
        public var keywordMatchMode: Cloudflare.RetrievalOptions.KeywordMatchMode?

        public init(boostBy: [Cloudflare.RetrievalOptions.BoostBy]? = nil, keywordMatchMode: Cloudflare.RetrievalOptions.KeywordMatchMode? = nil) {
            self.boostBy = boostBy
            self.keywordMatchMode = keywordMatchMode
        }
    }
}

extension Cloudflare.RetrievalOptions.BoostBy.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            case "exists": .exists
            case "not_exists": .notExists
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .exists: "exists"
        case .notExists: "not_exists"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RetrievalOptions.BoostBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case exists
        case notExists
        case other(String)
    }
}

extension Cloudflare.RetrievalOptions.KeywordMatchMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RetrievalOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoostBy: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var direction: Cloudflare.RetrievalOptions.BoostBy.Direction?

        public init(field: String, direction: Cloudflare.RetrievalOptions.BoostBy.Direction? = nil) {
            self.field = field
            self.direction = direction
        }
    }
}

extension Cloudflare.RetrievalOptions {
    public enum KeywordMatchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchForAgents: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var zoneId: String
        public var zoneName: String

        public init(hostname: String, zoneId: String, zoneName: String) {
            self.hostname = hostname
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result22: Hashable, Sendable, JSON.Coded {
        public var checksum: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var key: String
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var namespace: String
        public var status: Cloudflare.Result22.Status
        public var chunksCount: Int64?
        public var error: String?
        public var fileSize: Double?
        public var metadata: [String: Cloudflare.Result22.Metadata]?
        public var nextAction: Cloudflare.Result22.NextAction?
        public var sourceId: String?

        public init(
            checksum: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            key: String,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            namespace: String,
            status: Cloudflare.Result22.Status,
            chunksCount: Int64? = nil,
            error: String? = nil,
            fileSize: Double? = nil,
            metadata: [String: Cloudflare.Result22.Metadata]? = nil,
            nextAction: Cloudflare.Result22.NextAction? = nil,
            sourceId: String? = nil
        ) {
            self.checksum = checksum
            self.createdAt = createdAt
            self.id = id
            self.key = key
            self.lastSeenAt = lastSeenAt
            self.namespace = namespace
            self.status = status
            self.chunksCount = chunksCount
            self.error = error
            self.fileSize = fileSize
            self.metadata = metadata
            self.nextAction = nextAction
            self.sourceId = sourceId
        }
    }
}

extension Cloudflare.Result22.Metadata {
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

extension Cloudflare.Result22.NextAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX": .index
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .index: "INDEX"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result22.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "completed": .completed
            case "error": .error
            case "skipped": .skipped
            case "outdated": .outdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .completed: "completed"
        case .error: "error"
        case .skipped: "skipped"
        case .outdated: "outdated"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result22 {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.Result22 {
    public enum NextAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case delete
        case other(String)
    }
}

extension Cloudflare.Result22 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case completed
        case error
        case skipped
        case outdated
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo9: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var totalCount: Int64
        public var perPage: Int64?

        public init(count: Int64, page: Int64, totalCount: Int64, perPage: Int64? = nil) {
            self.count = count
            self.page = page
            self.totalCount = totalCount
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var periodMs: Int64?
        public var requests: Int64?
        public var technique: Cloudflare.RateLimit.Technique?

        public init(periodMs: Int64? = nil, requests: Int64? = nil, technique: Cloudflare.RateLimit.Technique? = nil) {
            self.periodMs = periodMs
            self.requests = requests
            self.technique = technique
        }
    }
}

extension Cloudflare.RateLimit.Technique {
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

extension Cloudflare.RateLimit {
    public enum Technique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result23: Hashable, Sendable, JSON.Coded {
        public var cfApiId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var createdBy: String?
        public var enabled: Bool?
        public var legacy: Bool?
        public var modifiedBy: String?

        public init(
            cfApiId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            createdBy: String? = nil,
            enabled: Bool? = nil,
            legacy: Bool? = nil,
            modifiedBy: String? = nil
        ) {
            self.cfApiId = cfApiId
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.createdBy = createdBy
            self.enabled = enabled
            self.legacy = legacy
            self.modifiedBy = modifiedBy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result24: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var model: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var `public`: Bool
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            model: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            public: Bool,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.model = model
            self.modifiedAt = modifiedAt
            self.name = name
            self.`public` = `public`
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormat: Hashable, Sendable, JSON.Coded {
        public var jsonSchema: JSON?
        public var type: Cloudflare.ResponseFormat.TypeValue?

        public init(jsonSchema: JSON? = nil, type: Cloudflare.ResponseFormat.TypeValue? = nil) {
            self.jsonSchema = jsonSchema
            self.type = type
        }
    }
}

extension Cloudflare.ResponseFormat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json_object": .jsonObject
            case "json_schema": .jsonSchema
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jsonObject: "json_object"
        case .jsonSchema: "json_schema"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResponseFormat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jsonObject
        case jsonSchema
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result25: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var score: Double?

        public init(label: String? = nil, score: Double? = nil) {
            self.label = label
            self.score = score
        }
    }
}

extension Cloudflare {
    public enum ResultInfo10: Hashable, Sendable, JSON.Coded {
        indirect case cursor(Cloudflare.ResultInfo10.Cursor)
        indirect case page(Cloudflare.ResultInfo10.Page)
        case other(JSON)
    }
}

extension Cloudflare.ResultInfo10 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["page", "per_page", "total_pages", "count", "total_count"]) { return .page(try Cloudflare.ResultInfo10.Page.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["cursor", "per_page", "count"]) { return .cursor(try Cloudflare.ResultInfo10.Cursor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cursor(let value): try Cloudflare.ResultInfo10.Cursor.coder.json(value)
                case .page(let value): try Cloudflare.ResultInfo10.Page.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ResultInfo10 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String
        public var perPage: Int64

        public init(count: Int64, cursor: String, perPage: Int64) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare.ResultInfo10 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo11: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var cursor: String?

        public init(count: Int64, perPage: Int64, cursor: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Result27: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var defaultBranch: String
        public var id: String
        public var name: String
        public var readOnly: Bool
        public var remote: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var lastPushAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            defaultBranch: String,
            id: String,
            name: String,
            readOnly: Bool,
            remote: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            lastPushAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: String? = nil
        ) {
            self.createdAt = createdAt
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.readOnly = readOnly
            self.remote = remote
            self.updatedAt = updatedAt
            self.description = description
            self.lastPushAt = lastPushAt
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result26: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var jurisdiction: Cloudflare.Result26.Jurisdiction
        public var namespace: String
        public var repoCount: Int64
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            jurisdiction: Cloudflare.Result26.Jurisdiction,
            namespace: String,
            repoCount: Int64,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdAt = createdAt
            self.jurisdiction = jurisdiction
            self.namespace = namespace
            self.repoCount = repoCount
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.Result26.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unrestricted": .unrestricted
            case "us": .us
            case "eu": .eu
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrestricted: "unrestricted"
        case .us: "us"
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result26 {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrestricted
        case us
        case eu
        case fedramp
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result29: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: Cloudflare.Result29.Source
        public var endReason: String?
        public var endedAt: String?
        public var lastSeenAt: String?
        public var startedAt: String?

        public init(id: String, source: Cloudflare.Result29.Source, endReason: String? = nil, endedAt: String? = nil, lastSeenAt: String? = nil, startedAt: String? = nil) {
            self.id = id
            self.source = source
            self.endReason = endReason
            self.endedAt = endedAt
            self.lastSeenAt = lastSeenAt
            self.startedAt = startedAt
        }
    }
}

extension Cloudflare.Result29.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "schedule": .schedule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .schedule: "schedule"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result29 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case schedule
        case other(String)
    }
}
