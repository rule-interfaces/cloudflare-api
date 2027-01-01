public import Cloudflare_Namespace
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
    public struct FeedbackFeedbackReceipt: Hashable, Sendable, JSON.Coded {
        public let status: Cloudflare.FeedbackFeedbackReceipt.Status
        public var submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ignored: [Cloudflare.FeedbackFeedbackReceipt.Ignored]?
        public var notices: [String]?

        public init(submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, ignored: [Cloudflare.FeedbackFeedbackReceipt.Ignored]? = nil, notices: [String]? = nil) {
            self.submissionId = submissionId
            self.ignored = ignored
            self.notices = notices
            self.status = .accepted
        }

        private init(
            status: Cloudflare.FeedbackFeedbackReceipt.Status,
            submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ignored: [Cloudflare.FeedbackFeedbackReceipt.Ignored]?,
            notices: [String]?
        ) {
            self.status = status
            self.submissionId = submissionId
            self.ignored = ignored
            self.notices = notices
        }
    }
}

extension Cloudflare.FeedbackFeedbackReceipt.Ignored.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid": .invalid
            case "moved": .moved
            case "truncated": .truncated
            case "dropped": .dropped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalid: "invalid"
        case .moved: "moved"
        case .truncated: "truncated"
        case .dropped: "dropped"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FeedbackFeedbackReceipt.Ignored {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalid
        case moved
        case truncated
        case dropped
        case other(String)
    }
}

extension Cloudflare.FeedbackFeedbackReceipt.Status {
    public var description: String { rawValue }
}

extension Cloudflare.FeedbackFeedbackReceipt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ignored: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var reason: Cloudflare.FeedbackFeedbackReceipt.Ignored.Reason

        public init(path: String, reason: Cloudflare.FeedbackFeedbackReceipt.Ignored.Reason) {
            self.path = path
            self.reason = reason
        }
    }
}

extension Cloudflare.FeedbackFeedbackReceipt {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accepted
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCategories: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: Int64

        public init(name: String, value: Int64) {
            self.name = name
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: String
        @Named("entityValue")
        public var entityValue: String
        @Named("entityLocation")
        public var entityLocation: String?
        @Named("entityName")
        public var entityName: String?

        public init(entityType: String, entityValue: String, entityLocation: String? = nil, entityName: String? = nil) {
            self.entityType = entityType
            self.entityValue = entityValue
            self.entityLocation = entityLocation
            self.entityName = entityName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consequences: Hashable, Sendable, JSON.Coded {
        public var impacts: [String]
        public var scopes: [String]
        public var likelihood: String?
        public var note: String?

        public init(impacts: [String], scopes: [String], likelihood: String? = nil, note: String? = nil) {
            self.impacts = impacts
            self.scopes = scopes
            self.likelihood = likelihood
            self.note = note
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetectionMethods: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var description: String?
        public var effectiveness: String?
        @Named("effectivenessNotes")
        public var effectivenessNotes: String?

        public init(method: String, description: String? = nil, effectiveness: String? = nil, effectivenessNotes: String? = nil) {
            self.method = method
            self.description = description
            self.effectiveness = effectiveness
            self.effectivenessNotes = effectivenessNotes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimatedUsers: Hashable, Sendable, JSON.Coded {
        public var locations: [Cloudflare.EstimatedUsers.Locations]
        @Named("estimatedUsers")
        public var estimatedUsers: Int64?

        public init(locations: [Cloudflare.EstimatedUsers.Locations], estimatedUsers: Int64? = nil) {
            self.locations = locations
            self.estimatedUsers = estimatedUsers
        }
    }
}

extension Cloudflare.EstimatedUsers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        @Named("locationAlpha2")
        public var locationAlpha2: String
        @Named("locationName")
        public var locationName: String
        @Named("estimatedUsers")
        public var estimatedUsers: Int64?

        public init(locationAlpha2: String, locationName: String, estimatedUsers: Int64? = nil) {
            self.locationAlpha2 = locationAlpha2
            self.locationName = locationName
            self.estimatedUsers = estimatedUsers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geolocations: Hashable, Sendable, JSON.Coded {
        @Named("geoId")
        public var geoId: String
        public var latitude: String
        public var longitude: String
        public var name: String
        public var parent: Cloudflare.Geolocations.Parent
        public var type: Cloudflare.Geolocations.TypeValue
        public var code: String?
        public var locale: String?

        public init(
            geoId: String,
            latitude: String,
            longitude: String,
            name: String,
            parent: Cloudflare.Geolocations.Parent,
            type: Cloudflare.Geolocations.TypeValue,
            code: String? = nil,
            locale: String? = nil
        ) {
            self.geoId = geoId
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.parent = parent
            self.type = type
            self.code = code
            self.locale = locale
        }
    }
}

extension Cloudflare.Geolocations.Parent.ParentValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINENT": .continent
            case "COUNTRY": .country
            case "ADM1": .adm1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continent: "CONTINENT"
        case .country: "COUNTRY"
        case .adm1: "ADM1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Geolocations.Parent.ParentValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continent
        case country
        case adm1
        case other(String)
    }
}

extension Cloudflare.Geolocations.Parent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINENT": .continent
            case "COUNTRY": .country
            case "ADM1": .adm1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continent: "CONTINENT"
        case .country: "COUNTRY"
        case .adm1: "ADM1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Geolocations.Parent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentValue: Hashable, Sendable, JSON.Coded {
        @Named("geoId")
        public var geoId: String
        public var latitude: String
        public var longitude: String
        public var name: String
        public var type: Cloudflare.Geolocations.Parent.ParentValue.TypeValue
        public var code: String?
        public var locale: String?

        public init(geoId: String, latitude: String, longitude: String, name: String, type: Cloudflare.Geolocations.Parent.ParentValue.TypeValue, code: String? = nil, locale: String? = nil) {
            self.geoId = geoId
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.type = type
            self.code = code
            self.locale = locale
        }
    }
}

extension Cloudflare.Geolocations.Parent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continent
        case country
        case adm1
        case other(String)
    }
}

extension Cloudflare.Geolocations.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINENT": .continent
            case "COUNTRY": .country
            case "ADM1": .adm1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continent: "CONTINENT"
        case .country: "COUNTRY"
        case .adm1: "ADM1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Geolocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        @Named("geoId")
        public var geoId: String
        public var latitude: String
        public var longitude: String
        public var name: String
        public var parent: Cloudflare.Geolocations.Parent.ParentValue
        public var type: Cloudflare.Geolocations.Parent.TypeValue
        public var code: String?
        public var locale: String?

        public init(
            geoId: String,
            latitude: String,
            longitude: String,
            name: String,
            parent: Cloudflare.Geolocations.Parent.ParentValue,
            type: Cloudflare.Geolocations.Parent.TypeValue,
            code: String? = nil,
            locale: String? = nil
        ) {
            self.geoId = geoId
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.parent = parent
            self.type = type
            self.code = code
            self.locale = locale
        }
    }
}

extension Cloudflare.Geolocations {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continent
        case country
        case adm1
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsRegionalHostnameResponse: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hostname: String
        public var regionKey: String
        public var routing: String

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, hostname: String, regionKey: String, routing: String) {
            self.createdOn = createdOn
            self.hostname = hostname
            self.regionKey = regionKey
            self.routing = routing
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomHostnameForAZoneDeleteCustomHostnameAndAnyIssuedSslCertificatesReply: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesCustomPage: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewTarget: String?
        public var requiredTokens: [String]?
        public var state: Cloudflare.CustomPagesCustomPage.State?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewTarget: String? = nil,
            requiredTokens: [String]? = nil,
            state: Cloudflare.CustomPagesCustomPage.State? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.modifiedOn = modifiedOn
            self.previewTarget = previewTarget
            self.requiredTokens = requiredTokens
            self.state = state
            self.url = url
        }
    }
}

extension Cloudflare.CustomPagesCustomPage.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "customized": .customized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .customized: "customized"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CustomPagesCustomPage {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case customized
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsRecordBatchDelete: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsRecordScanBatchReject: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsInternalDnsBase: Hashable, Sendable, JSON.Coded {
        public var referenceZoneId: String?

        public init(referenceZoneId: String? = nil) {
            self.referenceZoneId = referenceZoneId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsSoaBase: Hashable, Sendable, JSON.Coded {
        public var expire: Int64?
        public var minTtl: Int64?
        public var mname: String?
        public var refresh: Int64?
        public var retry: Int64?
        public var rname: String?
        public var ttl: Int64?

        public init(expire: Int64? = nil, minTtl: Int64? = nil, mname: String? = nil, refresh: Int64? = nil, retry: Int64? = nil, rname: String? = nil, ttl: Int64? = nil) {
            self.expire = expire
            self.minTtl = minTtl
            self.mname = mname
            self.refresh = refresh
            self.retry = retry
            self.rname = rname
            self.ttl = ttl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsZoneNameserversCloudflare: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.DnsSettingsZoneNameserversCloudflare.TypeValue

        public init(type: Cloudflare.DnsSettingsZoneNameserversCloudflare.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.DnsSettingsZoneNameserversCloudflare.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare.standard": .cloudflareStandard
            case "cloudflare.advanced": .cloudflareAdvanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflareStandard: "cloudflare.standard"
        case .cloudflareAdvanced: "cloudflare.advanced"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsZoneNameserversCloudflare {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflareStandard
        case cloudflareAdvanced
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsZoneNameserversCustomExisting: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.DnsSettingsZoneNameserversCustomExisting.TypeValue
        public var nsSet: Int64?

        public init(type: Cloudflare.DnsSettingsZoneNameserversCustomExisting.TypeValue, nsSet: Int64? = nil) {
            self.type = type
            self.nsSet = nsSet
        }
    }
}

extension Cloudflare.DnsSettingsZoneNameserversCustomExisting.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom.account": .customAccount
            case "custom.tenant": .customTenant
            case "custom.zone": .customZone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customAccount: "custom.account"
        case .customTenant: "custom.tenant"
        case .customZone: "custom.zone"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsZoneNameserversCustomExisting {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customAccount
        case customTenant
        case customZone
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsZoneNameserversCustomSet: Hashable, Sendable, JSON.Coded {
        public var nameserverSetId: String
        public let type: Cloudflare.DnsSettingsZoneNameserversCustomSet.TypeValue

        public init(nameserverSetId: String) {
            self.nameserverSetId = nameserverSetId
            self.type = .custom
        }

        private init(nameserverSetId: String, type: Cloudflare.DnsSettingsZoneNameserversCustomSet.TypeValue) {
            self.nameserverSetId = nameserverSetId
            self.type = type
        }
    }
}

extension Cloudflare.DnsSettingsZoneNameserversCustomSet.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DnsSettingsZoneNameserversCustomSet {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRuleCatchallAction: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.EmailRuleCatchallAction.TypeValue
        public var value: [String]?

        public init(type: Cloudflare.EmailRuleCatchallAction.TypeValue, value: [String]? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.EmailRuleCatchallAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop": .drop
            case "forward": .forward
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drop: "drop"
        case .forward: "forward"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailRuleCatchallAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case forward
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRuleCatchallMatcher: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.EmailRuleCatchallMatcher.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: Cloudflare.EmailRuleCatchallMatcher.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.EmailRuleCatchallMatcher.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.EmailRuleCatchallMatcher {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRuleAction: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.EmailRuleAction.TypeValue
        public var value: [String]?

        public init(type: Cloudflare.EmailRuleAction.TypeValue, value: [String]? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.EmailRuleAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop": .drop
            case "forward": .forward
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drop: "drop"
        case .forward: "forward"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailRuleAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case forward
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRuleMatcher: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.EmailRuleMatcher.TypeValue
        public var field: String?
        public var value: String?

        public init(type: Cloudflare.EmailRuleMatcher.TypeValue, field: String? = nil, value: String? = nil) {
            self.type = type
            self.field = field
            self.value = value
        }
    }
}

extension Cloudflare.EmailRuleMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "literal": .literal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .literal: "literal"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailRuleMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case literal
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilter: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expression: String?
        public var id: String?
        public var paused: Bool?
        public var ref: String?

        public init(description: String? = nil, expression: String? = nil, id: String? = nil, paused: Bool? = nil, ref: String? = nil) {
            self.description = description
            self.expression = expression
            self.id = id
            self.paused = paused
            self.ref = ref
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterRuleUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expression: String?
        public var id: String?
        public var paused: Bool?
        public var ref: String?

        public init(description: String? = nil, expression: String? = nil, id: String? = nil, paused: Bool? = nil, ref: String? = nil) {
            self.description = description
            self.expression = expression
            self.id = id
            self.paused = paused
            self.ref = ref
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallSchemasIpConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallSchemasCidrConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallUaConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallRewriteAction: Hashable, Sendable, JSON.Coded {
        public var block: Cloudflare.FirewallRewriteAction.Block?
        public var challenge: Cloudflare.FirewallRewriteAction.Challenge?
        public var `default`: Cloudflare.FirewallRewriteAction.Default?
        public var disable: Cloudflare.FirewallRewriteAction.Disable?
        public var simulate: Cloudflare.FirewallRewriteAction.Simulate?

        public init(
            block: Cloudflare.FirewallRewriteAction.Block? = nil,
            challenge: Cloudflare.FirewallRewriteAction.Challenge? = nil,
            default: Cloudflare.FirewallRewriteAction.Default? = nil,
            disable: Cloudflare.FirewallRewriteAction.Disable? = nil,
            simulate: Cloudflare.FirewallRewriteAction.Simulate? = nil
        ) {
            self.block = block
            self.challenge = challenge
            self.`default` = `default`
            self.disable = disable
            self.simulate = simulate
        }
    }
}

extension Cloudflare.FirewallRewriteAction.Block {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "block": .block
            case "simulate": .simulate
            case "disable": .disable
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .block: "block"
        case .simulate: "simulate"
        case .disable: "disable"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRewriteAction.Challenge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "block": .block
            case "simulate": .simulate
            case "disable": .disable
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .block: "block"
        case .simulate: "simulate"
        case .disable: "disable"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRewriteAction.Default {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "block": .block
            case "simulate": .simulate
            case "disable": .disable
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .block: "block"
        case .simulate: "simulate"
        case .disable: "disable"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRewriteAction.Disable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "block": .block
            case "simulate": .simulate
            case "disable": .disable
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .block: "block"
        case .simulate: "simulate"
        case .disable: "disable"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRewriteAction.Simulate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "block": .block
            case "simulate": .simulate
            case "disable": .disable
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .block: "block"
        case .simulate: "simulate"
        case .disable: "disable"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRewriteAction {
    public enum Block: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case block
        case simulate
        case disable
        case `default`
        case other(String)
    }
}

extension Cloudflare.FirewallRewriteAction {
    public enum Challenge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case block
        case simulate
        case disable
        case `default`
        case other(String)
    }
}

extension Cloudflare.FirewallRewriteAction {
    public enum Default: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case block
        case simulate
        case disable
        case `default`
        case other(String)
    }
}

extension Cloudflare.FirewallRewriteAction {
    public enum Disable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case block
        case simulate
        case disable
        case `default`
        case other(String)
    }
}

extension Cloudflare.FirewallRewriteAction {
    public enum Simulate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case block
        case simulate
        case disable
        case `default`
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallAnomalyPackage: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var detectionMode: String
        public var id: String
        public var name: String
        @Absent(Cloudflare.FirewallAnomalyPackage.Status.active)
        public let status: Cloudflare.FirewallAnomalyPackage.Status
        public var zoneId: String
        public var actionMode: Cloudflare.FirewallAnomalyPackage.ActionMode
        public var sensitivity: Cloudflare.FirewallAnomalyPackage.Sensitivity

        public init(
            description: String,
            detectionMode: String,
            id: String,
            name: String,
            zoneId: String,
            actionMode: Cloudflare.FirewallAnomalyPackage.ActionMode,
            sensitivity: Cloudflare.FirewallAnomalyPackage.Sensitivity
        ) {
            self.description = description
            self.detectionMode = detectionMode
            self.id = id
            self.name = name
            self.zoneId = zoneId
            self.actionMode = actionMode
            self.sensitivity = sensitivity
            self.status = .active
        }

        private init(
            description: String,
            detectionMode: String,
            id: String,
            name: String,
            status: Cloudflare.FirewallAnomalyPackage.Status,
            zoneId: String,
            actionMode: Cloudflare.FirewallAnomalyPackage.ActionMode,
            sensitivity: Cloudflare.FirewallAnomalyPackage.Sensitivity
        ) {
            self.description = description
            self.detectionMode = detectionMode
            self.id = id
            self.name = name
            self.status = status
            self.zoneId = zoneId
            self.actionMode = actionMode
            self.sensitivity = sensitivity
        }
    }
}

extension Cloudflare.FirewallAnomalyPackage.Status {
    public var description: String { rawValue }
}

extension Cloudflare.FirewallAnomalyPackage.ActionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallAnomalyPackage.Sensitivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallAnomalyPackage {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Cloudflare.FirewallAnomalyPackage {
    public enum ActionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case block
        case challenge
        case other(String)
    }
}

extension Cloudflare.FirewallAnomalyPackage {
    public enum Sensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case off
        case other(String)
    }
}
