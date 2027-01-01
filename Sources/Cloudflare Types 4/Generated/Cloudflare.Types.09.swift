public import Cloudflare_Namespace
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
    public struct SmartshieldHttpConfig: Hashable, Sendable, JSON.Coded {
        public var allowInsecure: Bool?
        public var expectedBody: String?
        public var expectedCodes: [String]?
        public var followRedirects: Bool?
        public var header: [String: [String]]?
        public var method: Cloudflare.SmartshieldHttpConfig.Method?
        public var path: String?
        public var port: Int64?

        public init(
            allowInsecure: Bool? = nil,
            expectedBody: String? = nil,
            expectedCodes: [String]? = nil,
            followRedirects: Bool? = nil,
            header: [String: [String]]? = nil,
            method: Cloudflare.SmartshieldHttpConfig.Method? = nil,
            path: String? = nil,
            port: Int64? = nil
        ) {
            self.allowInsecure = allowInsecure
            self.expectedBody = expectedBody
            self.expectedCodes = expectedCodes
            self.followRedirects = followRedirects
            self.header = header
            self.method = method
            self.path = path
            self.port = port
        }
    }
}

extension Cloudflare.SmartshieldHttpConfig.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "HEAD": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .head: "HEAD"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SmartshieldHttpConfig {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case head
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldTcpConfig: Hashable, Sendable, JSON.Coded {
        @Absent(Cloudflare.SmartshieldTcpConfig.Method.connectionEstablished)
        public let method: Cloudflare.SmartshieldTcpConfig.Method
        public var port: Int64?

        public init(port: Int64? = nil) {
            self.port = port
            self.method = .connectionEstablished
        }

        private init(method: Cloudflare.SmartshieldTcpConfig.Method, port: Int64?) {
            self.method = method
            self.port = port
        }
    }
}

extension Cloudflare.SmartshieldTcpConfig.Method {
    public var description: String { rawValue }
}

extension Cloudflare.SmartshieldTcpConfig {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionEstablished = "connection_established"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnippetsMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnippetsSnippet: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var snippetName: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, snippetName: String, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdOn = createdOn
            self.snippetName = snippetName
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnippetsResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var act: String

        public init(act: String) {
            self.act = act
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result3: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result4: Hashable, Sendable, JSON.Coded {
        public var appState: Cloudflare.Result4.AppState?
        public var userIdentity: Cloudflare.Result4.UserIdentity?

        public init(appState: Cloudflare.Result4.AppState? = nil, userIdentity: Cloudflare.Result4.UserIdentity? = nil) {
            self.appState = appState
            self.userIdentity = userIdentity
        }
    }
}

extension Cloudflare.Result4.UserIdentity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geo: Hashable, Sendable, JSON.Coded {
        public var country: String?

        public init(country: String? = nil) {
            self.country = country
        }
    }
}

extension Cloudflare.Result4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppState: Hashable, Sendable, JSON.Coded {
        public var appUid: String?
        public var aud: String?
        public var hostname: String?
        public var name: String?
        public var policies: [JSON]?
        public var status: String?

        public init(appUid: String? = nil, aud: String? = nil, hostname: String? = nil, name: String? = nil, policies: [JSON]? = nil, status: String? = nil) {
            self.appUid = appUid
            self.aud = aud
            self.hostname = hostname
            self.name = name
            self.policies = policies
            self.status = status
        }
    }
}

extension Cloudflare.Result4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserIdentity: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var deviceSessions: JSON?
        public var email: String?
        public var geo: Cloudflare.Result4.UserIdentity.Geo?
        public var iat: Int64?
        public var id: String?
        public var isGateway: Bool?
        public var isWarp: Bool?
        public var name: String?
        public var userUuid: String?
        public var version: Int64?

        public init(
            accountId: String? = nil,
            deviceSessions: JSON? = nil,
            email: String? = nil,
            geo: Cloudflare.Result4.UserIdentity.Geo? = nil,
            iat: Int64? = nil,
            id: String? = nil,
            isGateway: Bool? = nil,
            isWarp: Bool? = nil,
            name: String? = nil,
            userUuid: String? = nil,
            version: Int64? = nil
        ) {
            self.accountId = accountId
            self.deviceSessions = deviceSessions
            self.email = email
            self.geo = geo
            self.iat = iat
            self.id = id
            self.isGateway = isGateway
            self.isWarp = isWarp
            self.name = name
            self.userUuid = userUuid
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reranking: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var matchThreshold: Double?
        public var model: String?

        public init(enabled: Bool? = nil, matchThreshold: Double? = nil, model: String? = nil) {
            self.enabled = enabled
            self.matchThreshold = matchThreshold
            self.model = model
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieval: Hashable, Sendable, JSON.Coded {
        public var boostBy: [Cloudflare.Retrieval.BoostBy]?
        public var contextExpansion: Int64?
        public var filters: JSON?
        public var fusionMethod: Cloudflare.Retrieval.FusionMethod?
        public var keywordMatchMode: Cloudflare.Retrieval.KeywordMatchMode?
        public var matchThreshold: Double?
        public var maxNumResults: Int64?
        public var retrievalType: Cloudflare.Retrieval.RetrievalType?
        public var returnOnFailure: Bool?

        public init(
            boostBy: [Cloudflare.Retrieval.BoostBy]? = nil,
            contextExpansion: Int64? = nil,
            filters: JSON? = nil,
            fusionMethod: Cloudflare.Retrieval.FusionMethod? = nil,
            keywordMatchMode: Cloudflare.Retrieval.KeywordMatchMode? = nil,
            matchThreshold: Double? = nil,
            maxNumResults: Int64? = nil,
            retrievalType: Cloudflare.Retrieval.RetrievalType? = nil,
            returnOnFailure: Bool? = nil
        ) {
            self.boostBy = boostBy
            self.contextExpansion = contextExpansion
            self.filters = filters
            self.fusionMethod = fusionMethod
            self.keywordMatchMode = keywordMatchMode
            self.matchThreshold = matchThreshold
            self.maxNumResults = maxNumResults
            self.retrievalType = retrievalType
            self.returnOnFailure = returnOnFailure
        }
    }
}

extension Cloudflare.Retrieval.BoostBy.Direction {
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

extension Cloudflare.Retrieval.BoostBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case exists
        case notExists
        case other(String)
    }
}

extension Cloudflare.Retrieval.FusionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "rrf": .rrf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .rrf: "rrf"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Retrieval.KeywordMatchMode {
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

extension Cloudflare.Retrieval.RetrievalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "vector": .vector
            case "keyword": .keyword
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vector: "vector"
        case .keyword: "keyword"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Retrieval {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoostBy: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var direction: Cloudflare.Retrieval.BoostBy.Direction?

        public init(field: String, direction: Cloudflare.Retrieval.BoostBy.Direction? = nil) {
            self.field = field
            self.direction = direction
        }
    }
}

extension Cloudflare.Retrieval {
    public enum FusionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case rrf
        case other(String)
    }
}

extension Cloudflare.Retrieval {
    public enum KeywordMatchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare.Retrieval {
    public enum RetrievalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vector
        case keyword
        case hybrid
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result20: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: Cloudflare.Result20.Source
        public var description: String?
        public var endReason: String?
        public var endedAt: String?
        public var lastSeenAt: String?
        public var startedAt: String?

        public init(id: String, source: Cloudflare.Result20.Source, description: String? = nil, endReason: String? = nil, endedAt: String? = nil, lastSeenAt: String? = nil, startedAt: String? = nil) {
            self.id = id
            self.source = source
            self.description = description
            self.endReason = endReason
            self.endedAt = endedAt
            self.lastSeenAt = lastSeenAt
            self.startedAt = startedAt
        }
    }
}

extension Cloudflare.Result20.Source {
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

extension Cloudflare.Result20 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case schedule
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoringDetails: Hashable, Sendable, JSON.Coded {
        public var fusionMethod: Cloudflare.ScoringDetails.FusionMethod?
        public var keywordRank: Double?
        public var keywordScore: Double?
        public var rerankingScore: Double?
        public var vectorRank: Double?
        public var vectorScore: Double?

        public init(
            fusionMethod: Cloudflare.ScoringDetails.FusionMethod? = nil,
            keywordRank: Double? = nil,
            keywordScore: Double? = nil,
            rerankingScore: Double? = nil,
            vectorRank: Double? = nil,
            vectorScore: Double? = nil
        ) {
            self.fusionMethod = fusionMethod
            self.keywordRank = keywordRank
            self.keywordScore = keywordScore
            self.rerankingScore = rerankingScore
            self.vectorRank = vectorRank
            self.vectorScore = vectorScore
        }
    }
}

extension Cloudflare.ScoringDetails.FusionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rrf": .rrf
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rrf: "rrf"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ScoringDetails {
    public enum FusionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rrf
        case max
        case other(String)
    }
}

extension Cloudflare {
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
    public struct Result33: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var etag: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metadata: Cloudflare.Result33.Metadata
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var logo: String?
        public var text: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            etag: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: Cloudflare.Result33.Metadata,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            logo: String? = nil,
            text: String? = nil
        ) {
            self.createdAt = createdAt
            self.etag = etag
            self.id = id
            self.metadata = metadata
            self.name = name
            self.updatedAt = updatedAt
            self.logo = logo
            self.text = text
        }
    }
}

extension Cloudflare.Result33.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logo: Hashable, Sendable, JSON.Coded {
        public var format: String
        public var height: Int64
        public var size: Int64
        public var width: Int64

        public init(format: String, height: Int64, size: Int64, width: Int64) {
            self.format = format
            self.height = height
            self.size = size
            self.width = width
        }
    }
}

extension Cloudflare.Result33 {
    @Coded(keys: .snake)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var opacity: Int64
        public var rotation: Int64
        public var logo: Cloudflare.Result33.Metadata.Logo?

        public init(opacity: Int64, rotation: Int64, logo: Cloudflare.Result33.Metadata.Logo? = nil) {
            self.opacity = opacity
            self.rotation = rotation
            self.logo = logo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Robots: Hashable, Sendable, JSON.Coded {
        public var origin: String
        public var state: Cloudflare.Robots.State
        public var status: Double?

        public init(origin: String, state: Cloudflare.Robots.State, status: Double? = nil) {
            self.origin = origin
            self.state = state
            self.status = status
        }
    }
}

extension Cloudflare.Robots.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "absent": .absent
            case "fetch_failed": .fetchFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .absent: "absent"
        case .fetchFailed: "fetch_failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Robots {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case absent
        case fetchFailed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedEvents: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        @Named("eventId")
        public var eventId: String
        @Named("eventDate")
        public var eventDate: String?

        public init(datasetId: String, eventId: String, eventDate: String? = nil) {
            self.datasetId = datasetId
            self.eventId = eventId
            self.eventDate = eventDate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String?
        @Named("categoryName")
        public var categoryName: String?
        public var uuid: String?
        public var value: String?

        public init(categoryId: String? = nil, categoryName: String? = nil, uuid: String? = nil, value: String? = nil) {
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.uuid = uuid
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepSize: Hashable, Sendable, JSON.Coded {
        public var percentage: Int64

        public init(percentage: Int64) {
            self.percentage = percentage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDisableForTime: Hashable, Sendable, JSON.Coded {
        @Named("1")
        public var _1: String?
        @Named("3")
        public var _3: String?
        @Named("6")
        public var _6: String?
        @Named("12")
        public var _12: String?
        @Named("24")
        public var _24: String?

        public init(_1: String? = nil, _3: String? = nil, _6: String? = nil, _12: String? = nil, _24: String? = nil) {
            self._1 = _1
            self._3 = _3
            self._6 = _6
            self._12 = _12
            self._24 = _24
        }
    }
}

extension Cloudflare.TeamsDevicesDisableForTime: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "_1": _1.map { _ in "hidden" } as Any,
                "_3": _3.map { _ in "hidden" } as Any,
                "_6": _6.map { _ in "hidden" } as Any,
                "_12": _12.map { _ in "hidden" } as Any,
                "_24": _24.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesFallbackDomain: Hashable, Sendable, JSON.Coded {
        public var suffix: String
        public var description: String?
        public var dnsServer: [String]?

        public init(suffix: String, description: String? = nil, dnsServer: [String]? = nil) {
            self.suffix = suffix
            self.description = description
            self.dnsServer = dnsServer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesFileInputRequest: Hashable, Sendable, JSON.Coded {
        public var operatingSystem: Cloudflare.TeamsDevicesFileInputRequest.OperatingSystem
        public var path: String
        public var exists: Bool?
        public var sha256: String?
        public var thumbprint: String?

        public init(operatingSystem: Cloudflare.TeamsDevicesFileInputRequest.OperatingSystem, path: String, exists: Bool? = nil, sha256: String? = nil, thumbprint: String? = nil) {
            self.operatingSystem = operatingSystem
            self.path = path
            self.exists = exists
            self.sha256 = sha256
            self.thumbprint = thumbprint
        }
    }
}

extension Cloudflare.TeamsDevicesFileInputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "linux": .linux
            case "mac": .mac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .linux: "linux"
        case .mac: "mac"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesFileInputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case mac
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesUniqueClientIdInputRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var operatingSystem: Cloudflare.TeamsDevicesUniqueClientIdInputRequest.OperatingSystem

        public init(id: String, operatingSystem: Cloudflare.TeamsDevicesUniqueClientIdInputRequest.OperatingSystem) {
            self.id = id
            self.operatingSystem = operatingSystem
        }
    }
}

extension Cloudflare.TeamsDevicesUniqueClientIdInputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "android": .android
            case "ios": .ios
            case "chromeos": .chromeos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "android"
        case .ios: "ios"
        case .chromeos: "chromeos"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesUniqueClientIdInputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case chromeos
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDomainJoinedInputRequest: Hashable, Sendable, JSON.Coded {
        public let operatingSystem: Cloudflare.TeamsDevicesDomainJoinedInputRequest.OperatingSystem
        public var domain: String?

        public init(domain: String? = nil) {
            self.domain = domain
            self.operatingSystem = .windows
        }

        private init(operatingSystem: Cloudflare.TeamsDevicesDomainJoinedInputRequest.OperatingSystem, domain: String?) {
            self.operatingSystem = operatingSystem
            self.domain = domain
        }
    }
}

extension Cloudflare.TeamsDevicesDomainJoinedInputRequest.OperatingSystem {
    public var description: String { rawValue }
}

extension Cloudflare.TeamsDevicesDomainJoinedInputRequest {
    public enum OperatingSystem: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case windows
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesOsVersionInputRequest: Hashable, Sendable, JSON.Coded {
        public let operatingSystem: Cloudflare.TeamsDevicesOsVersionInputRequest.OperatingSystem
        public var `operator`: String
        public var version: String
        public var osDistroName: String?
        public var osDistroRevision: String?
        public var osVersionExtra: String?

        public init(operator: String, version: String, osDistroName: String? = nil, osDistroRevision: String? = nil, osVersionExtra: String? = nil) {
            self.`operator` = `operator`
            self.version = version
            self.osDistroName = osDistroName
            self.osDistroRevision = osDistroRevision
            self.osVersionExtra = osVersionExtra
            self.operatingSystem = .windows
        }

        private init(
            operatingSystem: Cloudflare.TeamsDevicesOsVersionInputRequest.OperatingSystem,
            operator: String,
            version: String,
            osDistroName: String?,
            osDistroRevision: String?,
            osVersionExtra: String?
        ) {
            self.operatingSystem = operatingSystem
            self.`operator` = `operator`
            self.version = version
            self.osDistroName = osDistroName
            self.osDistroRevision = osDistroRevision
            self.osVersionExtra = osVersionExtra
        }
    }
}

extension Cloudflare.TeamsDevicesOsVersionInputRequest.OperatingSystem {
    public var description: String { rawValue }
}

extension Cloudflare.TeamsDevicesOsVersionInputRequest {
    public enum OperatingSystem: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case windows
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesFirewallInputRequest: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var operatingSystem: Cloudflare.TeamsDevicesFirewallInputRequest.OperatingSystem

        public init(enabled: Bool, operatingSystem: Cloudflare.TeamsDevicesFirewallInputRequest.OperatingSystem) {
            self.enabled = enabled
            self.operatingSystem = operatingSystem
        }
    }
}

extension Cloudflare.TeamsDevicesFirewallInputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "mac": .mac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .mac: "mac"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesFirewallInputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case mac
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSentineloneInputRequest: Hashable, Sendable, JSON.Coded {
        public var operatingSystem: Cloudflare.TeamsDevicesSentineloneInputRequest.OperatingSystem
        public var path: String
        public var sha256: String?
        public var thumbprint: String?

        public init(operatingSystem: Cloudflare.TeamsDevicesSentineloneInputRequest.OperatingSystem, path: String, sha256: String? = nil, thumbprint: String? = nil) {
            self.operatingSystem = operatingSystem
            self.path = path
            self.sha256 = sha256
            self.thumbprint = thumbprint
        }
    }
}

extension Cloudflare.TeamsDevicesSentineloneInputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "linux": .linux
            case "mac": .mac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .linux: "linux"
        case .mac: "mac"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesSentineloneInputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case mac
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesCarbonblackInputRequest: Hashable, Sendable, JSON.Coded {
        public var operatingSystem: Cloudflare.TeamsDevicesCarbonblackInputRequest.OperatingSystem
        public var path: String
        public var sha256: String?
        public var thumbprint: String?

        public init(operatingSystem: Cloudflare.TeamsDevicesCarbonblackInputRequest.OperatingSystem, path: String, sha256: String? = nil, thumbprint: String? = nil) {
            self.operatingSystem = operatingSystem
            self.path = path
            self.sha256 = sha256
            self.thumbprint = thumbprint
        }
    }
}

extension Cloudflare.TeamsDevicesCarbonblackInputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "linux": .linux
            case "mac": .mac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .linux: "linux"
        case .mac: "mac"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesCarbonblackInputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case mac
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesAccessSerialNumberListInputRequest: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDiskEncryptionInputRequest: Hashable, Sendable, JSON.Coded {
        @Named("checkDisks")
        public var checkDisks: [String]?
        @Named("requireAll")
        public var requireAll: Bool?

        public init(checkDisks: [String]? = nil, requireAll: Bool? = nil) {
            self.checkDisks = checkDisks
            self.requireAll = requireAll
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesApplicationInputRequest: Hashable, Sendable, JSON.Coded {
        public var operatingSystem: Cloudflare.TeamsDevicesApplicationInputRequest.OperatingSystem
        public var path: String
        public var sha256: String?
        public var thumbprint: String?

        public init(operatingSystem: Cloudflare.TeamsDevicesApplicationInputRequest.OperatingSystem, path: String, sha256: String? = nil, thumbprint: String? = nil) {
            self.operatingSystem = operatingSystem
            self.path = path
            self.sha256 = sha256
            self.thumbprint = thumbprint
        }
    }
}

extension Cloudflare.TeamsDevicesApplicationInputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "linux": .linux
            case "mac": .mac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .linux: "linux"
        case .mac: "mac"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesApplicationInputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case mac
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesClientCertificateInputRequest: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var cn: String

        public init(certificateId: String, cn: String) {
            self.certificateId = certificateId
            self.cn = cn
        }
    }
}
