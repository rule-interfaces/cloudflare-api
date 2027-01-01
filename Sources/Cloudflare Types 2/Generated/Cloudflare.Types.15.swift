public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    public struct DnssecDnssec: Hashable, Sendable, JSON.Coded {
        public var algorithm: String?
        public var digest: String?
        public var digestAlgorithm: String?
        public var digestType: String?
        public var dnssecMultiSigner: Bool?
        public var dnssecPresigned: Bool?
        public var dnssecUseNsec3: Bool?
        public var ds: String?
        public var flags: Double?
        public var keyTag: Double?
        public var keyType: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publicKey: String?
        public var status: Cloudflare.DnssecDnssec.Status?

        public init(
            algorithm: String? = nil,
            digest: String? = nil,
            digestAlgorithm: String? = nil,
            digestType: String? = nil,
            dnssecMultiSigner: Bool? = nil,
            dnssecPresigned: Bool? = nil,
            dnssecUseNsec3: Bool? = nil,
            ds: String? = nil,
            flags: Double? = nil,
            keyTag: Double? = nil,
            keyType: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publicKey: String? = nil,
            status: Cloudflare.DnssecDnssec.Status? = nil
        ) {
            self.algorithm = algorithm
            self.digest = digest
            self.digestAlgorithm = digestAlgorithm
            self.digestType = digestType
            self.dnssecMultiSigner = dnssecMultiSigner
            self.dnssecPresigned = dnssecPresigned
            self.dnssecUseNsec3 = dnssecUseNsec3
            self.ds = ds
            self.flags = flags
            self.keyTag = keyTag
            self.keyType = keyType
            self.modifiedOn = modifiedOn
            self.publicKey = publicKey
            self.status = status
        }
    }
}

extension Cloudflare.DnssecDnssec.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "disabled": .disabled
            case "pending-disabled": .pendingDisabled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .disabled: "disabled"
        case .pendingDisabled: "pending-disabled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnssecDnssec {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case disabled
        case pendingDisabled
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthApprovedSourceResponse: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?
        public var ips: [String]?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var slug: String?
        public var tag: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil,
            ips: [String]? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            slug: String? = nil,
            tag: String? = nil
        ) {
            self.created = created
            self.createdAt = createdAt
            self.domain = domain
            self.ips = ips
            self.modified = modified
            self.modifiedAt = modifiedAt
            self.name = name
            self.slug = slug
            self.tag = tag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthInspectError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var domain: String
        public var message: String
        public var details: String?

        public init(code: String, domain: String, message: String, details: String? = nil) {
            self.code = code
            self.domain = domain
            self.message = message
            self.details = details
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var skipWizard: Bool?
        public var status: Cloudflare.EmailSettings.Status?
        public var supportSubaddress: Bool?
        public var tag: String?

        public init(
            enabled: Bool,
            id: String,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            skipWizard: Bool? = nil,
            status: Cloudflare.EmailSettings.Status? = nil,
            supportSubaddress: Bool? = nil,
            tag: String? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.name = name
            self.created = created
            self.modified = modified
            self.skipWizard = skipWizard
            self.status = status
            self.supportSubaddress = supportSubaddress
            self.tag = tag
        }
    }
}

extension Cloudflare.EmailSettings.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "unconfigured": .unconfigured
            case "misconfigured": .misconfigured
            case "misconfigured/locked": .misconfiguredLocked
            case "unlocked": .unlocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .unconfigured: "unconfigured"
        case .misconfigured: "misconfigured"
        case .misconfiguredLocked: "misconfigured/locked"
        case .unlocked: "unlocked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSettings {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case unconfigured
        case misconfigured
        case misconfiguredLocked
        case unlocked
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDnsRecord: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var name: String?
        public var priority: Int64?
        public var ttl: Cloudflare.EmailDnsRecord.Ttl?
        public var type: Cloudflare.EmailDnsRecord.TypeValue?

        public init(content: String? = nil, name: String? = nil, priority: Int64? = nil, ttl: Cloudflare.EmailDnsRecord.Ttl? = nil, type: Cloudflare.EmailDnsRecord.TypeValue? = nil) {
            self.content = content
            self.name = name
            self.priority = priority
            self.ttl = ttl
            self.type = type
        }
    }
}

extension Cloudflare.EmailDnsRecord.Ttl {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer2(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.EmailDnsRecord.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "CNAME": .cname
            case "HTTPS": .https
            case "TXT": .txt
            case "SRV": .srv
            case "LOC": .loc
            case "MX": .mx
            case "NS": .ns
            case "CERT": .cert
            case "DNSKEY": .dnskey
            case "DS": .ds
            case "NAPTR": .naptr
            case "SMIMEA": .smimea
            case "SSHFP": .sshfp
            case "SVCB": .svcb
            case "TLSA": .tlsa
            case "URI": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .cname: "CNAME"
        case .https: "HTTPS"
        case .txt: "TXT"
        case .srv: "SRV"
        case .loc: "LOC"
        case .mx: "MX"
        case .ns: "NS"
        case .cert: "CERT"
        case .dnskey: "DNSKEY"
        case .ds: "DS"
        case .naptr: "NAPTR"
        case .smimea: "SMIMEA"
        case .sshfp: "SSHFP"
        case .svcb: "SVCB"
        case .tlsa: "TLSA"
        case .uri: "URI"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailDnsRecord {
    public enum Ttl: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        case other(JSON)
    }
}

extension Cloudflare.EmailDnsRecord {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case cname
        case https
        case txt
        case srv
        case loc
        case mx
        case ns
        case cert
        case dnskey
        case ds
        case naptr
        case smimea
        case sshfp
        case svcb
        case tlsa
        case uri
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainReputationComplaints: Hashable, Sendable, JSON.Coded {
        public var complaints: Int64

        public init(complaints: Int64) {
            self.complaints = complaints
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomain: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var tag: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dkimSelector: String?
        public var dropSuppressedRecipients: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewEnabled: Bool?
        public var returnPathDomain: String?

        public init(
            enabled: Bool,
            name: String,
            tag: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dkimSelector: String? = nil,
            dropSuppressedRecipients: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewEnabled: Bool? = nil,
            returnPathDomain: String? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.tag = tag
            self.created = created
            self.dkimSelector = dkimSelector
            self.dropSuppressedRecipients = dropSuppressedRecipients
            self.modified = modified
            self.previewEnabled = previewEnabled
            self.returnPathDomain = returnPathDomain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudAuthCriteria: Hashable, Sendable, JSON.Coded {
        public let kind: Cloudflare.FraudAuthCriteria.Kind
        public var statusCodes: [Int64]?

        public init(statusCodes: [Int64]? = nil) {
            self.statusCodes = statusCodes
            self.kind = .statusCode
        }

        private init(kind: Cloudflare.FraudAuthCriteria.Kind, statusCodes: [Int64]?) {
            self.kind = kind
            self.statusCodes = statusCodes
        }
    }
}

extension Cloudflare.FraudAuthCriteria.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.FraudAuthCriteria {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusCode = "status_code"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthchecksResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct CsamConfigServiceApiResponseMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HybridAndImplicitOptions: Hashable, Sendable, JSON.Coded {
        public var returnAccessTokenFromAuthorizationEndpoint: Bool?
        public var returnIdTokenFromAuthorizationEndpoint: Bool?

        public init(returnAccessTokenFromAuthorizationEndpoint: Bool? = nil, returnIdTokenFromAuthorizationEndpoint: Bool? = nil) {
            self.returnAccessTokenFromAuthorizationEndpoint = returnAccessTokenFromAuthorizationEndpoint
            self.returnIdTokenFromAuthorizationEndpoint = returnIdTokenFromAuthorizationEndpoint
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config2: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var issuerUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(clientId: String? = nil, clientSecret: String? = nil, issuerUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.issuerUrl = issuerUrl
        }
    }
}

extension Cloudflare.Config2: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "issuerUrl": issuerUrl as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeaderAttributes: Hashable, Sendable, JSON.Coded {
        public var attributeName: String?
        public var headerName: String?

        public init(attributeName: String? = nil, headerName: String? = nil) {
            self.attributeName = attributeName
            self.headerName = headerName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config3: Hashable, Sendable, JSON.Coded {
        public var redirectUrl: String?

        public init(redirectUrl: String? = nil) {
            self.redirectUrl = redirectUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var redirectUrl: String?
        public var restrictToAccountMembers: Bool?

        public init(redirectUrl: String? = nil, restrictToAccountMembers: Bool? = nil) {
            self.redirectUrl = redirectUrl
            self.restrictToAccountMembers = restrictToAccountMembers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEmailRuleScalarCondition: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var `operator`: String
        public let type: Cloudflare.CloudforceOneEmailRuleScalarCondition.TypeValue
        public var value: Cloudflare.CloudforceOneEmailRuleScalarCondition.Value

        public init(field: String, operator: String, value: Cloudflare.CloudforceOneEmailRuleScalarCondition.Value) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
            self.type = .scalar
        }

        private init(field: String, operator: String, type: Cloudflare.CloudforceOneEmailRuleScalarCondition.TypeValue, value: Cloudflare.CloudforceOneEmailRuleScalarCondition.Value) {
            self.field = field
            self.`operator` = `operator`
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleScalarCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEmailRuleScalarCondition.Value {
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

extension Cloudflare.CloudforceOneEmailRuleScalarCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalar
    }
}

extension Cloudflare.CloudforceOneEmailRuleScalarCondition {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEmailRuleArrayCondition: Hashable, Sendable, JSON.Coded {
        public var conditions: [Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions]
        public var field: String
        public let type: Cloudflare.CloudforceOneEmailRuleArrayCondition.TypeValue
        public var quantifier: Cloudflare.CloudforceOneEmailRuleArrayCondition.Quantifier?

        public init(conditions: [Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions], field: String, quantifier: Cloudflare.CloudforceOneEmailRuleArrayCondition.Quantifier? = nil) {
            self.conditions = conditions
            self.field = field
            self.quantifier = quantifier
            self.type = .array
        }

        private init(
            conditions: [Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions],
            field: String,
            type: Cloudflare.CloudforceOneEmailRuleArrayCondition.TypeValue,
            quantifier: Cloudflare.CloudforceOneEmailRuleArrayCondition.Quantifier?
        ) {
            self.conditions = conditions
            self.field = field
            self.type = type
            self.quantifier = quantifier
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions.Value {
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

extension Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEmailRuleArrayCondition.Quantifier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleArrayCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEmailRuleArrayCondition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        public var subfield: String
        public var value: Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions.Value

        public init(operator: String, subfield: String, value: Cloudflare.CloudforceOneEmailRuleArrayCondition.Conditions.Value) {
            self.`operator` = `operator`
            self.subfield = subfield
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleArrayCondition {
    public enum Quantifier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEmailRuleArrayCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEmailRuleHeaderCondition: Hashable, Sendable, JSON.Coded {
        public var headerName: String
        public var matchType: Cloudflare.CloudforceOneEmailRuleHeaderCondition.MatchType
        public var `operator`: String
        public let type: Cloudflare.CloudforceOneEmailRuleHeaderCondition.TypeValue
        public var value: Cloudflare.CloudforceOneEmailRuleHeaderCondition.Value

        public init(headerName: String, matchType: Cloudflare.CloudforceOneEmailRuleHeaderCondition.MatchType, operator: String, value: Cloudflare.CloudforceOneEmailRuleHeaderCondition.Value) {
            self.headerName = headerName
            self.matchType = matchType
            self.`operator` = `operator`
            self.value = value
            self.type = .header
        }

        private init(
            headerName: String,
            matchType: Cloudflare.CloudforceOneEmailRuleHeaderCondition.MatchType,
            operator: String,
            type: Cloudflare.CloudforceOneEmailRuleHeaderCondition.TypeValue,
            value: Cloudflare.CloudforceOneEmailRuleHeaderCondition.Value
        ) {
            self.headerName = headerName
            self.matchType = matchType
            self.`operator` = `operator`
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleHeaderCondition.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "all": .all
            case "first": .first
            case "last": .last
            case "count": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .all: "all"
        case .first: "first"
        case .last: "last"
        case .count: "count"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleHeaderCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEmailRuleHeaderCondition.Value {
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

extension Cloudflare.CloudforceOneEmailRuleHeaderCondition {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case first
        case last
        case count
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEmailRuleHeaderCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension Cloudflare.CloudforceOneEmailRuleHeaderCondition {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecords: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.DnsRecords.TypeValue?
        public var value: String?

        public init(type: Cloudflare.DnsRecords.TypeValue? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.DnsRecords.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecords {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsMessageSource: Hashable, Sendable, JSON.Coded {
        public var pointer: String

        public init(pointer: String) {
            self.pointer = pointer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsPolicySetPolicy: Hashable, Sendable, JSON.Coded {
        public var enforce: Bool
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(enforce: Bool, policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.enforce = enforce
            self.policyId = policyId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotInt: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: Int64

        public init(timestamp: String, value: Int64) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotFloat: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: Double

        public init(timestamp: String, value: Double) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotString: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: String

        public init(timestamp: String, value: String) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringAggregateTimePeriod: Hashable, Sendable, JSON.Coded {
        public var units: Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod.Units
        public var value: Int64

        public init(units: Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod.Units, value: Int64) {
            self.units = units
            self.value = value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod.Units {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hours": .hours
            case "days": .days
            case "testRuns": .testRuns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hours: "hours"
        case .days: "days"
        case .testRuns: "testRuns"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod {
    public enum Units: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hours
        case days
        case testRuns
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringAggregateTimeSlot: Hashable, Sendable, JSON.Coded {
        @Named("avgMs")
        public var avgMs: Int64
        public var timestamp: String

        public init(avgMs: Int64, timestamp: String) {
            self.avgMs = avgMs
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataClassRef: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityTraceLine: Hashable, Sendable, JSON.Coded {
        public var lineno: Int64?
        public var loggedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var ts: String?

        public init(lineno: Int64? = nil, loggedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, message: String? = nil, ts: String? = nil) {
            self.lineno = lineno
            self.loggedAt = loggedAt
            self.message = message
            self.ts = ts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsAllocation: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.EntitlementsAllocation.TypeValue
        public var value: Cloudflare.EntitlementsAllocation.Value

        public init(type: Cloudflare.EntitlementsAllocation.TypeValue, value: Cloudflare.EntitlementsAllocation.Value) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.EntitlementsAllocation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bool": .bool
            case "max_count": .maxCount
            case "enum_number": .enumNumber
            case "range": .range
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bool: "bool"
        case .maxCount: "max_count"
        case .enumNumber: "enum_number"
        case .range: "range"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EntitlementsAllocation.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["min", "max"]) { return .object(try Cloudflare.EntitlementsAllocation.Value.Object.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .object(let value): try Cloudflare.EntitlementsAllocation.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.EntitlementsAllocation.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var max: Int64
        public var min: Int64

        public init(max: Int64, min: Int64) {
            self.max = max
            self.min = min
        }
    }
}

extension Cloudflare.EntitlementsAllocation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bool
        case maxCount
        case enumNumber
        case range
        case string
        case other(String)
    }
}

extension Cloudflare.EntitlementsAllocation {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case text(String)
        indirect case list([Double])
        indirect case object(Cloudflare.EntitlementsAllocation.Value.Object)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsFeature: Hashable, Sendable, JSON.Coded {
        public var featureSet: String
        public var id: Int64
        public var key: String
        public var name: String

        public init(featureSet: String, id: Int64, key: String, name: String) {
            self.featureSet = featureSet
            self.id = id
            self.key = key
            self.name = name
        }
    }
}
