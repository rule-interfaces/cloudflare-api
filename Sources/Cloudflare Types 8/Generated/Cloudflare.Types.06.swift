public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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
    public struct ReportsPoliciesListResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ReportsPoliciesListResponse.Success
        public var errors: [Cloudflare.ReportsError]?
        public var messages: [Cloudflare.ReportsMessage]?
        public var result: [Cloudflare.ReportsPoliciesListResponse.Result]?

        public init(errors: [Cloudflare.ReportsError]? = nil, messages: [Cloudflare.ReportsMessage]? = nil, result: [Cloudflare.ReportsPoliciesListResponse.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ReportsPoliciesListResponse.Success,
            errors: [Cloudflare.ReportsError]?,
            messages: [Cloudflare.ReportsMessage]?,
            result: [Cloudflare.ReportsPoliciesListResponse.Result]?
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare.ReportsPoliciesListResponse.Success {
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

extension Cloudflare.ReportsPoliciesListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyName: String
        public var policySchedule: String
        public var version: Int64
        public var policyDescription: String?
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            enabled: Bool,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyName: String,
            policySchedule: String,
            version: Int64,
            policyDescription: String? = nil,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.enabled = enabled
            self.policyId = policyId
            self.policyName = policyName
            self.policySchedule = policySchedule
            self.version = version
            self.policyDescription = policyDescription
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}

extension Cloudflare.ReportsPoliciesListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsPolicySingleResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ReportsPolicySingleResponse.Success
        public var errors: [Cloudflare.ReportsError]?
        public var messages: [Cloudflare.ReportsMessage]?
        public var result: Cloudflare.ReportsPolicySingleResponse.Result?

        public init(errors: [Cloudflare.ReportsError]? = nil, messages: [Cloudflare.ReportsMessage]? = nil, result: Cloudflare.ReportsPolicySingleResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ReportsPolicySingleResponse.Success,
            errors: [Cloudflare.ReportsError]?,
            messages: [Cloudflare.ReportsMessage]?,
            result: Cloudflare.ReportsPolicySingleResponse.Result?
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare.ReportsPolicySingleResponse.Success {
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

extension Cloudflare.ReportsPolicySingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyName: String
        public var policySchedule: String
        public var version: Int64
        public var policyDescription: String?
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            enabled: Bool,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyName: String,
            policySchedule: String,
            version: Int64,
            policyDescription: String? = nil,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.enabled = enabled
            self.policyId = policyId
            self.policyName = policyName
            self.policySchedule = policySchedule
            self.version = version
            self.policyDescription = policyDescription
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}

extension Cloudflare.ReportsPolicySingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?
        public var source: Cloudflare.Source5?

        public init(message: String, code: Int64? = nil, source: Cloudflare.Source5? = nil) {
            self.message = message
            self.code = code
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRewriteUri: Hashable, Sendable, JSON.Coded {
        public var origin: Bool?
        public var path: Cloudflare.RulesetsRewriteUriPath?
        public var query: Cloudflare.RulesetsRewriteUriQuery?

        public init(origin: Bool? = nil, path: Cloudflare.RulesetsRewriteUriPath? = nil, query: Cloudflare.RulesetsRewriteUriQuery? = nil) {
            self.origin = origin
            self.path = path
            self.query = query
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsVary: Hashable, Sendable, JSON.Coded {
        public var `default`: Cloudflare.RulesetsSetCacheSettingsVaryDefault?
        public var headers: [String: Cloudflare.RulesetsSetCacheSettingsVaryHeader]?

        public init(default: Cloudflare.RulesetsSetCacheSettingsVaryDefault? = nil, headers: [String: Cloudflare.RulesetsSetCacheSettingsVaryHeader]? = nil) {
            self.`default` = `default`
            self.headers = headers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumSiteTagListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: [String]?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: [String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumEmptyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: JSON?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumZoneTagListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: [String]?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: [String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumSiteTagResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.RumSiteTagResponseSingle.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.RumSiteTagResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RumSiteTagResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var siteTag: String?

        public init(siteTag: String? = nil) {
            self.siteTag = siteTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumRuleResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.RumRule?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.RumRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumRuleIdResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.RumRuleIdResponseSingle.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.RumRuleIdResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RumRuleIdResponseSingle {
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
    public struct RumRulesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.RumRulesResponseCollection.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.RumRulesResponseCollection.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RumRulesResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.RumRule]?
        public var ruleset: Cloudflare.RumRuleset?

        public init(rules: [Cloudflare.RumRule]? = nil, ruleset: Cloudflare.RumRuleset? = nil) {
            self.rules = rules
            self.ruleset = ruleset
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterScansListResponse: Hashable, Sendable, JSON.Coded {
        public var quota: Cloudflare.SecurityCenterScanQuota
        public var scans: [Cloudflare.SecurityCenterScanStatusResponse]

        public init(quota: Cloudflare.SecurityCenterScanQuota, scans: [Cloudflare.SecurityCenterScanStatusResponse]) {
            self.quota = quota
            self.scans = scans
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareExcludedRecipientResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var resultInfo: Cloudflare.ResourceSharingResultInfo?
        public var result: [Cloudflare.ResourceSharingShareExcludedRecipientObject]?

        public init(
            errors: [Cloudflare.ResourceSharingV4error],
            success: Bool,
            resultInfo: Cloudflare.ResourceSharingResultInfo? = nil,
            result: [Cloudflare.ResourceSharingShareExcludedRecipientObject]? = nil
        ) {
            self.errors = errors
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareExcludedRecipientResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var result: Cloudflare.ResourceSharingShareExcludedRecipientObject?

        public init(errors: [Cloudflare.ResourceSharingV4error], success: Bool, result: Cloudflare.ResourceSharingShareExcludedRecipientObject? = nil) {
            self.errors = errors
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareResourceResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var resultInfo: Cloudflare.ResourceSharingResultInfo?
        public var result: [Cloudflare.ResourceSharingShareResourceObject]?

        public init(
            errors: [Cloudflare.ResourceSharingV4error],
            success: Bool,
            resultInfo: Cloudflare.ResourceSharingResultInfo? = nil,
            result: [Cloudflare.ResourceSharingShareResourceObject]? = nil
        ) {
            self.errors = errors
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareResourceResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var result: Cloudflare.ResourceSharingShareResourceObject?

        public init(errors: [Cloudflare.ResourceSharingV4error], success: Bool, result: Cloudflare.ResourceSharingShareResourceObject? = nil) {
            self.errors = errors
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperR2TargetSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var secret: Cloudflare.R2SlurperS3LikeCredsSchema
        public let vendor: Cloudflare.R2SlurperR2TargetSchema.Vendor
        public var jurisdiction: Cloudflare.R2SlurperR2TargetSchema.Jurisdiction?

        public init(bucket: String, secret: Cloudflare.R2SlurperS3LikeCredsSchema, jurisdiction: Cloudflare.R2SlurperR2TargetSchema.Jurisdiction? = nil) {
            self.bucket = bucket
            self.secret = secret
            self.jurisdiction = jurisdiction
            self.vendor = .r2
        }

        private init(bucket: String, secret: Cloudflare.R2SlurperS3LikeCredsSchema, vendor: Cloudflare.R2SlurperR2TargetSchema.Vendor, jurisdiction: Cloudflare.R2SlurperR2TargetSchema.Jurisdiction?) {
            self.bucket = bucket
            self.secret = secret
            self.vendor = vendor
            self.jurisdiction = jurisdiction
        }
    }
}

extension Cloudflare.R2SlurperR2TargetSchema.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperR2TargetSchema.Vendor {
    public var description: String { rawValue }
}

extension Cloudflare.R2SlurperR2TargetSchema {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension Cloudflare.R2SlurperR2TargetSchema {
    public enum Vendor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2
    }
}

extension Cloudflare {
    public enum ResourceTaggingSetTagsRequestAccountLevel: Hashable, Sendable, JSON.Coded {
        indirect case resourceTaggingSetTagsRequestAccountLevelWorkerVersion(Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion)
        indirect case resourceTaggingSetTagsRequestAccountLevelBase(Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase)
        case other(JSON)
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestAccountLevel {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["resource_type"] == .string("worker_version") {
                    return .resourceTaggingSetTagsRequestAccountLevelWorkerVersion(try Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion.coder.parse(json: json))
                }
                if json.isObject
                    && (json["resource_type"] == .string("access_application")
                        || json["resource_type"] == .string("access_group")
                        || json["resource_type"] == .string("access_service_token")
                        || json["resource_type"] == .string("account")
                        || json["resource_type"] == .string("account_ruleset")
                        || json["resource_type"] == .string("ai_gateway")
                        || json["resource_type"] == .string("ai_search_instance")
                        || json["resource_type"] == .string("ai_search_namespace")
                        || json["resource_type"] == .string("alerting_policy")
                        || json["resource_type"] == .string("alerting_webhook")
                        || json["resource_type"] == .string("app_library_application")
                        || json["resource_type"] == .string("cloudflared_tunnel")
                        || json["resource_type"] == .string("cws_deployment")
                        || json["resource_type"] == .string("cws_policy")
                        || json["resource_type"] == .string("cws_policy_set")
                        || json["resource_type"] == .string("cws_workload")
                        || json["resource_type"] == .string("d1_database")
                        || json["resource_type"] == .string("device")
                        || json["resource_type"] == .string("durable_object_namespace")
                        || json["resource_type"] == .string("gateway_list")
                        || json["resource_type"] == .string("gateway_rule")
                        || json["resource_type"] == .string("image")
                        || json["resource_type"] == .string("infrastructure_target")
                        || json["resource_type"] == .string("kv_namespace")
                        || json["resource_type"] == .string("load_balancer_monitor")
                        || json["resource_type"] == .string("load_balancer_pool")
                        || json["resource_type"] == .string("namespace_worker")
                        || json["resource_type"] == .string("pages_project")
                        || json["resource_type"] == .string("queue")
                        || json["resource_type"] == .string("r2_bucket")
                        || json["resource_type"] == .string("resource_share")
                        || json["resource_type"] == .string("stream_live_input")
                        || json["resource_type"] == .string("stream_video")
                        || json["resource_type"] == .string("vectorize_index")
                        || json["resource_type"] == .string("worker"))
                {
                    return .resourceTaggingSetTagsRequestAccountLevelBase(try Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .resourceTaggingSetTagsRequestAccountLevelWorkerVersion(let value): try Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion.coder.json(value)
                case .resourceTaggingSetTagsRequestAccountLevelBase(let value): try Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        @Named("clientLocation")
        public var clientLocation: String
        @Named("clientType")
        public var clientType: Cloudflare.Tasks.ClientType
        @Named("effectiveUrl")
        public var effectiveUrl: String
        public var errors: [Cloudflare.Errors5]
        @Named("scannedFrom")
        public var scannedFrom: Cloudflare.Tasks.ScannedFrom
        public var status: Cloudflare.Tasks.Status
        public var success: Bool
        public var time: String
        @Named("timeEnd")
        public var timeEnd: String
        public var url: String
        public var uuid: String
        public var visibility: Cloudflare.Tasks.Visibility

        public init(
            clientLocation: String,
            clientType: Cloudflare.Tasks.ClientType,
            effectiveUrl: String,
            errors: [Cloudflare.Errors5],
            scannedFrom: Cloudflare.Tasks.ScannedFrom,
            status: Cloudflare.Tasks.Status,
            success: Bool,
            time: String,
            timeEnd: String,
            url: String,
            uuid: String,
            visibility: Cloudflare.Tasks.Visibility
        ) {
            self.clientLocation = clientLocation
            self.clientType = clientType
            self.effectiveUrl = effectiveUrl
            self.errors = errors
            self.scannedFrom = scannedFrom
            self.status = status
            self.success = success
            self.time = time
            self.timeEnd = timeEnd
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
        }
    }
}

extension Cloudflare.Tasks.ClientType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Site": .site
            case "Automatic": .automatic
            case "Api": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .site: "Site"
        case .automatic: "Automatic"
        case .api: "Api"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Tasks.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Queued": .queued
            case "InProgress": .inProgress
            case "InPostProcessing": .inPostProcessing
            case "Finished": .finished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "Queued"
        case .inProgress: "InProgress"
        case .inPostProcessing: "InPostProcessing"
        case .finished: "Finished"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Tasks.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Public": .`public`
            case "Unlisted": .unlisted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "Public"
        case .unlisted: "Unlisted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Tasks {
    public enum ClientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case site
        case automatic
        case api
        case other(String)
    }
}

extension Cloudflare.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScannedFrom: Hashable, Sendable, JSON.Coded {
        public var colo: String

        public init(colo: String) {
            self.colo = colo
        }
    }
}

extension Cloudflare.Tasks {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case inPostProcessing
        case finished
        case other(String)
    }
}

extension Cloudflare.Tasks {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationWalletsActivationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.MonetizationResponseInfo]
        public var messages: [Cloudflare.MonetizationResponseInfo]
        public let success: Cloudflare.MonetizationWalletsActivationResponse.Success
        public var result: Cloudflare.MonetizationWalletsActivationResponse.Result

        public init(errors: [Cloudflare.MonetizationResponseInfo], messages: [Cloudflare.MonetizationResponseInfo], result: Cloudflare.MonetizationWalletsActivationResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.MonetizationResponseInfo],
            messages: [Cloudflare.MonetizationResponseInfo],
            success: Cloudflare.MonetizationWalletsActivationResponse.Success,
            result: Cloudflare.MonetizationWalletsActivationResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MonetizationWalletsActivationResponse.Success {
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

extension Cloudflare.MonetizationWalletsActivationResponse.Result.Enabled {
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

extension Cloudflare.MonetizationWalletsActivationResponse.Result {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.MonetizationWalletsActivationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.MonetizationWalletsActivationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let enabled: Cloudflare.MonetizationWalletsActivationResponse.Result.Enabled

        public init() {
            self.enabled = .`true`
        }

        private init(enabled: Cloudflare.MonetizationWalletsActivationResponse.Result.Enabled) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result45: Hashable, Sendable, JSON.Coded {
        public var activity: [Cloudflare.Result45.Activity]
        public var count: Int64
        public var created: Double
        @Named("firstObserved")
        public var firstObserved: Double
        public var id: String
        @Named("lastObserved")
        public var lastObserved: Double
        public var service: String
        public var status: Cloudflare.Result45.Status
        @Named("statusUpdated")
        public var statusUpdated: Double
        public var title: String
        public var updated: Double
        public var fingerprint: String?
        public var members: [Cloudflare.Members2]?
        public var type: String?

        public init(
            activity: [Cloudflare.Result45.Activity],
            count: Int64,
            created: Double,
            firstObserved: Double,
            id: String,
            lastObserved: Double,
            service: String,
            status: Cloudflare.Result45.Status,
            statusUpdated: Double,
            title: String,
            updated: Double,
            fingerprint: String? = nil,
            members: [Cloudflare.Members2]? = nil,
            type: String? = nil
        ) {
            self.activity = activity
            self.count = count
            self.created = created
            self.firstObserved = firstObserved
            self.id = id
            self.lastObserved = lastObserved
            self.service = service
            self.status = status
            self.statusUpdated = statusUpdated
            self.title = title
            self.updated = updated
            self.fingerprint = fingerprint
            self.members = members
            self.type = type
        }
    }
}

extension Cloudflare.Result45.Activity.InitiatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result45.Activity.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result45.Activity.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result45.Activity.TriggerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "occurrence_threshold": .occurrenceThreshold
            case "recurrence_after_inactivity": .recurrenceAfterInactivity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .occurrenceThreshold: "occurrence_threshold"
        case .recurrenceAfterInactivity: "recurrence_after_inactivity"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result45.Activity.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Result45.Activity {
    public enum InitiatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension Cloudflare.Result45.Activity {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case service
        case other(String)
    }
}

extension Cloudflare.Result45.Activity {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}

extension Cloudflare.Result45.Activity {
    public enum TriggerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case occurrenceThreshold
        case recurrenceAfterInactivity
        case other(String)
    }
}

extension Cloudflare.Result45.Activity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notification
    }
}

extension Cloudflare.Result45.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "resolved": .resolved
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .resolved: "resolved"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result45 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var id: String
        @Named("initiatedBy")
        public var initiatedBy: Cloudflare.Result45.Activity.InitiatedBy
        @Named("issueCount")
        public var issueCount: Double
        @Named("issueId")
        public var issueId: String
        @Named("policyId")
        public var policyId: String
        public var status: Cloudflare.Result45.Activity.Status
        public let type: Cloudflare.Result45.Activity.TypeValue
        @Named("automationId")
        public var automationId: String?
        @Named("automationName")
        public var automationName: String?
        @Named("automationRevision")
        public var automationRevision: Double?
        @Named("inactivitySeconds")
        public var inactivitySeconds: Double?
        @Named("lastError")
        public var lastError: String?
        public var scope: Cloudflare.Result45.Activity.Scope?
        @Named("terminalAt")
        public var terminalAt: Double?
        public var threshold: Double?
        @Named("triggerType")
        public var triggerType: Cloudflare.Result45.Activity.TriggerType?

        public init(
            created: Double,
            id: String,
            initiatedBy: Cloudflare.Result45.Activity.InitiatedBy,
            issueCount: Double,
            issueId: String,
            policyId: String,
            status: Cloudflare.Result45.Activity.Status,
            automationId: String? = nil,
            automationName: String? = nil,
            automationRevision: Double? = nil,
            inactivitySeconds: Double? = nil,
            lastError: String? = nil,
            scope: Cloudflare.Result45.Activity.Scope? = nil,
            terminalAt: Double? = nil,
            threshold: Double? = nil,
            triggerType: Cloudflare.Result45.Activity.TriggerType? = nil
        ) {
            self.created = created
            self.id = id
            self.initiatedBy = initiatedBy
            self.issueCount = issueCount
            self.issueId = issueId
            self.policyId = policyId
            self.status = status
            self.automationId = automationId
            self.automationName = automationName
            self.automationRevision = automationRevision
            self.inactivitySeconds = inactivitySeconds
            self.lastError = lastError
            self.scope = scope
            self.terminalAt = terminalAt
            self.threshold = threshold
            self.triggerType = triggerType
            self.type = .notification
        }

        private init(
            created: Double,
            id: String,
            initiatedBy: Cloudflare.Result45.Activity.InitiatedBy,
            issueCount: Double,
            issueId: String,
            policyId: String,
            status: Cloudflare.Result45.Activity.Status,
            type: Cloudflare.Result45.Activity.TypeValue,
            automationId: String?,
            automationName: String?,
            automationRevision: Double?,
            inactivitySeconds: Double?,
            lastError: String?,
            scope: Cloudflare.Result45.Activity.Scope?,
            terminalAt: Double?,
            threshold: Double?,
            triggerType: Cloudflare.Result45.Activity.TriggerType?
        ) {
            self.created = created
            self.id = id
            self.initiatedBy = initiatedBy
            self.issueCount = issueCount
            self.issueId = issueId
            self.policyId = policyId
            self.status = status
            self.type = type
            self.automationId = automationId
            self.automationName = automationName
            self.automationRevision = automationRevision
            self.inactivitySeconds = inactivitySeconds
            self.lastError = lastError
            self.scope = scope
            self.terminalAt = terminalAt
            self.threshold = threshold
            self.triggerType = triggerType
        }
    }
}

extension Cloudflare.Result45 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case resolved
        case ignored
        case other(String)
    }
}
