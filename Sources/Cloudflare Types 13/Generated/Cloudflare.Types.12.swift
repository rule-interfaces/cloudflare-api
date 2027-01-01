public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_6570
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_6570
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetHttpTimeseriesGroupByBotClassReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var bot: [String]
        public var human: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(bot: [String], human: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.bot = bot
            self.human = human
            self.timestamps = timestamps
        }
    }
}

extension Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetOriginsTimeseriesGroupReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetOriginsTimeseriesGroupReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetOriginsTimeseriesGroupReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetOriginsTimeseriesGroupReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        @Rest
        public var additional: [String: [String?]]

        public init(timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>], additional: [String: [String?]] = [:]) {
            self.timestamps = timestamps
            self.additional = additional
        }
    }
}

extension Cloudflare.RadarGetOriginsTimeseriesGroupReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetOriginsTimeseriesGroupReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetOriginsTimeseriesGroupReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetRankingInternetServicesTimeseriesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result.Serie0.Additional {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result.Serie0 {
    public enum Additional: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        @Rest
        public var additional: [String: [Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result.Serie0.Additional]]

        public init(timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>], additional: [String: [Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result.Serie0.Additional]] = [:]) {
            self.timestamps = timestamps
            self.additional = additional
        }
    }
}

extension Cloudflare.RadarGetRankingInternetServicesTimeseriesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiUserDashboardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.ZoneAnalyticsApiUserZone]
        public let success: Cloudflare.ZoneAnalyticsApiUserDashboardResponse.Success
        public var query: Cloudflare.ZoneAnalyticsApiQueryResponse?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.ZoneAnalyticsApiUserZone], query: Cloudflare.ZoneAnalyticsApiQueryResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.query = query
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.ZoneAnalyticsApiUserZone],
            success: Cloudflare.ZoneAnalyticsApiUserDashboardResponse.Success,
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

extension Cloudflare.ZoneAnalyticsApiUserDashboardResponse.Success {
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

extension Cloudflare.ZoneAnalyticsApiUserDashboardResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallRuleCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallRule]
        public let success: Cloudflare.FirewallRuleCollectionResponse.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.FirewallRule], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallRule],
            success: Cloudflare.FirewallRuleCollectionResponse.Success,
            resultInfo: Cloudflare.FirewallResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.FirewallRuleCollectionResponse.Success {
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

extension Cloudflare.FirewallRuleCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallRuleSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallRule
        public let success: Cloudflare.FirewallRuleSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallRule) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallRule, success: Cloudflare.FirewallRuleSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallRuleSingleResponse.Success {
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

extension Cloudflare.FirewallRuleSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OrganizationsLegacyTenant: Hashable, Sendable, JSON.Coded {
        public var cdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var edate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tenantContacts: Cloudflare.OrganizationsLegacyTenant.TenantContacts
        public var tenantMetadata: Cloudflare.OrganizationsLegacyTenant.TenantMetadata
        public var tenantName: String
        public var tenantNetwork: Cloudflare.OrganizationsLegacyTenant.TenantNetwork
        public var tenantStatus: String
        public var tenantTag: String
        public var tenantType: String
        public var uiFlags: Cloudflare.OrganizationsLegacyTenant.UiFlags
        public var customerId: String?
        public var tenantLabels: [String]?
        public var tenantUnits: [Cloudflare.OrganizationsTenantUnit]?

        public init(
            cdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            edate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tenantContacts: Cloudflare.OrganizationsLegacyTenant.TenantContacts,
            tenantMetadata: Cloudflare.OrganizationsLegacyTenant.TenantMetadata,
            tenantName: String,
            tenantNetwork: Cloudflare.OrganizationsLegacyTenant.TenantNetwork,
            tenantStatus: String,
            tenantTag: String,
            tenantType: String,
            uiFlags: Cloudflare.OrganizationsLegacyTenant.UiFlags,
            customerId: String? = nil,
            tenantLabels: [String]? = nil,
            tenantUnits: [Cloudflare.OrganizationsTenantUnit]? = nil
        ) {
            self.cdate = cdate
            self.edate = edate
            self.tenantContacts = tenantContacts
            self.tenantMetadata = tenantMetadata
            self.tenantName = tenantName
            self.tenantNetwork = tenantNetwork
            self.tenantStatus = tenantStatus
            self.tenantTag = tenantTag
            self.tenantType = tenantType
            self.uiFlags = uiFlags
            self.customerId = customerId
            self.tenantLabels = tenantLabels
            self.tenantUnits = tenantUnits
        }
    }
}

extension Cloudflare.OrganizationsLegacyTenant.TenantMetadata.Dns {
    @Coded(keys: .snake)
    public struct NsPool: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        public var secondary: String?

        public init(primary: String? = nil, secondary: String? = nil) {
            self.primary = primary
            self.secondary = secondary
        }
    }
}

extension Cloudflare.OrganizationsLegacyTenant.TenantMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var nsPool: Cloudflare.OrganizationsLegacyTenant.TenantMetadata.Dns.NsPool

        public init(nsPool: Cloudflare.OrganizationsLegacyTenant.TenantMetadata.Dns.NsPool) {
            self.nsPool = nsPool
        }
    }
}

extension Cloudflare.OrganizationsLegacyTenant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantContacts: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var website: String?

        public init(email: String? = nil, website: String? = nil) {
            self.email = email
            self.website = website
        }
    }
}

extension Cloudflare.OrganizationsLegacyTenant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantMetadata: Hashable, Sendable, JSON.Coded {
        public var billingAccountType: String?
        public var configurationAccount: String?
        public var createdBy: String?
        public var dns: Cloudflare.OrganizationsLegacyTenant.TenantMetadata.Dns?
        public var flags: [String: String]?
        public var innateAccountEntitlements: [Cloudflare.OrganizationsUserTenantEntitlement]?
        public var tenantEntitlements: [Cloudflare.OrganizationsUserTenantEntitlement]?

        public init(
            billingAccountType: String? = nil,
            configurationAccount: String? = nil,
            createdBy: String? = nil,
            dns: Cloudflare.OrganizationsLegacyTenant.TenantMetadata.Dns? = nil,
            flags: [String: String]? = nil,
            innateAccountEntitlements: [Cloudflare.OrganizationsUserTenantEntitlement]? = nil,
            tenantEntitlements: [Cloudflare.OrganizationsUserTenantEntitlement]? = nil
        ) {
            self.billingAccountType = billingAccountType
            self.configurationAccount = configurationAccount
            self.createdBy = createdBy
            self.dns = dns
            self.flags = flags
            self.innateAccountEntitlements = innateAccountEntitlements
            self.tenantEntitlements = tenantEntitlements
        }
    }
}

extension Cloudflare.OrganizationsLegacyTenant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantNetwork: Hashable, Sendable, JSON.Coded {
        public var choices: [String: JSON]?

        public init(choices: [String: JSON]? = nil) {
            self.choices = choices
        }
    }
}

extension Cloudflare.OrganizationsLegacyTenant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFlags: Hashable, Sendable, JSON.Coded {
        public var showOrgsUi: Bool
        public var showTenantsUi: Bool

        public init(showOrgsUi: Bool, showTenantsUi: Bool) {
            self.showOrgsUi = showOrgsUi
            self.showTenantsUi = showTenantsUi
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse17: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse17.Success
        public var result: Cloudflare.AccessIdentityProviders2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessIdentityProviders2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse17.Success, result: Cloudflare.AccessIdentityProviders2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse17.Success {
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

extension Cloudflare.AccessSingleResponse17 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSingleOperationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldSingleOperationResponse.Success
        public var result: Cloudflare.ApiShieldSingleOperationResponse.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldSingleOperationResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ApiShieldSingleOperationResponse.Success,
            result: Cloudflare.ApiShieldSingleOperationResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldSingleOperationResponse.Success {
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

extension Cloudflare.ApiShieldSingleOperationResponse.Result.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldSingleOperationResponse.Result {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}

extension Cloudflare.ApiShieldSingleOperationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ApiShieldSingleOperationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var host: Coder::Coder.Text<Domain::Domain>
        public var method: Cloudflare.ApiShieldSingleOperationResponse.Result.Method
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var operationId: String
        public var features: Cloudflare.ApiShieldOperationFeatures?
        public var schemas: Cloudflare.ApiShieldOperationSchemas?

        public init(
            endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            host: Coder::Coder.Text<Domain::Domain>,
            method: Cloudflare.ApiShieldSingleOperationResponse.Result.Method,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operationId: String,
            features: Cloudflare.ApiShieldOperationFeatures? = nil,
            schemas: Cloudflare.ApiShieldOperationSchemas? = nil
        ) {
            self.endpoint = endpoint
            self.host = host
            self.method = method
            self.lastUpdated = lastUpdated
            self.operationId = operationId
            self.features = features
            self.schemas = schemas
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperation: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var host: Coder::Coder.Text<Domain::Domain>
        public var method: Cloudflare.ApiShieldOperation.Method
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var operationId: String
        public var features: Cloudflare.ApiShieldOperationFeatures?

        public init(
            endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            host: Coder::Coder.Text<Domain::Domain>,
            method: Cloudflare.ApiShieldOperation.Method,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operationId: String,
            features: Cloudflare.ApiShieldOperationFeatures? = nil
        ) {
            self.endpoint = endpoint
            self.host = host
            self.method = method
            self.lastUpdated = lastUpdated
            self.operationId = operationId
            self.features = features
        }
    }
}

extension Cloudflare.ApiShieldOperation.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldOperation {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCustomCertificate]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesCustomCertificate]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesCustomCertificate]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum DnsRecordsDnsRecordBatchPost: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsDnsRecordWithoutData(Cloudflare.DnsRecordsDnsRecordWithoutData)
        indirect case dnsRecordsDnsRecordWithData(Cloudflare.DnsRecordsDnsRecordWithData)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPost {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsDnsRecordWithoutData(try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .dnsRecordsDnsRecordWithData(try Cloudflare.DnsRecordsDnsRecordWithData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsDnsRecordWithoutData(let value): try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.json(value)
                case .dnsRecordsDnsRecordWithData(let value): try Cloudflare.DnsRecordsDnsRecordWithData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
