public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LockRuleAgeCondition: Hashable, Sendable, JSON.Coded {
        @Named("maxAgeSeconds")
        public var maxAgeSeconds: Int64
        public let type: Cloudflare.R2LockRuleAgeCondition.TypeValue

        public init(maxAgeSeconds: Int64) {
            self.maxAgeSeconds = maxAgeSeconds
            self.type = .age
        }

        private init(maxAgeSeconds: Int64, type: Cloudflare.R2LockRuleAgeCondition.TypeValue) {
            self.maxAgeSeconds = maxAgeSeconds
            self.type = type
        }
    }
}

extension Cloudflare.R2LockRuleAgeCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.R2LockRuleAgeCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case age = "Age"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LockRuleDateCondition: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.R2LockRuleDateCondition.TypeValue

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.date = date
            self.type = .date
        }

        private init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, type: Cloudflare.R2LockRuleDateCondition.TypeValue) {
            self.date = date
            self.type = type
        }
    }
}

extension Cloudflare.R2LockRuleDateCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.R2LockRuleDateCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case date = "Date"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LockRuleIndefiniteCondition: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.R2LockRuleIndefiniteCondition.TypeValue

        public init() {
            self.type = .indefinite
        }

        private init(type: Cloudflare.R2LockRuleIndefiniteCondition.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.R2LockRuleIndefiniteCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.R2LockRuleIndefiniteCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case indefinite = "Indefinite"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2R2ObjectHttpMetadata: Hashable, Sendable, JSON.Coded {
        @Named("cacheControl")
        public var cacheControl: String?
        @Named("cacheExpiry")
        public var cacheExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("contentDisposition")
        public var contentDisposition: String?
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("contentLanguage")
        public var contentLanguage: String?
        @Named("contentType")
        public var contentType: String?

        public init(
            cacheControl: String? = nil,
            cacheExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentType: String? = nil
        ) {
            self.cacheControl = cacheControl
            self.cacheExpiry = cacheExpiry
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentType = contentType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostalInfo: Hashable, Sendable, JSON.Coded {
        public var address: Cloudflare.PostalInfo.Address?
        public var name: String?
        public var organization: String?

        public init(address: Cloudflare.PostalInfo.Address? = nil, name: String? = nil, organization: String? = nil) {
            self.address = address
            self.name = name
            self.organization = organization
        }
    }
}

extension Cloudflare.PostalInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryCode: String?
        public var postalCode: String?
        public var state: String?
        public var street: String?

        public init(city: String? = nil, countryCode: String? = nil, postalCode: String? = nil, state: String? = nil, street: String? = nil) {
            self.city = city
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.state = state
            self.street = street
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsCursors: Hashable, Sendable, JSON.Coded {
        public var after: String?
        public var before: String?

        public init(after: String? = nil, before: String? = nil) {
            self.after = after
            self.before = before
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsItemRedirect: Hashable, Sendable, JSON.Coded {
        public var sourceUrl: String
        public var targetUrl: String
        public var includeSubdomains: Bool?
        public var preservePathSuffix: Bool?
        public var preserveQueryString: Bool?
        public var statusCode: Int64?
        public var subpathMatching: Bool?

        public init(
            sourceUrl: String,
            targetUrl: String,
            includeSubdomains: Bool? = nil,
            preservePathSuffix: Bool? = nil,
            preserveQueryString: Bool? = nil,
            statusCode: Int64? = nil,
            subpathMatching: Bool? = nil
        ) {
            self.sourceUrl = sourceUrl
            self.targetUrl = targetUrl
            self.includeSubdomains = includeSubdomains
            self.preservePathSuffix = preservePathSuffix
            self.preserveQueryString = preserveQueryString
            self.statusCode = statusCode
            self.subpathMatching = subpathMatching
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsItemHostname: Hashable, Sendable, JSON.Coded {
        public var urlHostname: String
        public var excludeExactHostname: Bool?

        public init(urlHostname: String, excludeExactHostname: Bool? = nil) {
            self.urlHostname = urlHostname
            self.excludeExactHostname = excludeExactHostname
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsAsyncOperation: Hashable, Sendable, JSON.Coded {
        public var operationId: String

        public init(operationId: String) {
            self.operationId = operationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsList: Hashable, Sendable, JSON.Coded {
        public var createdOn: String
        public var id: String
        public var kind: Cloudflare.ListsList.Kind
        public var modifiedOn: String
        public var name: String
        public var numItems: Double
        public var numReferencingFilters: Double
        public var description: String?

        public init(createdOn: String, id: String, kind: Cloudflare.ListsList.Kind, modifiedOn: String, name: String, numItems: Double, numReferencingFilters: Double, description: String? = nil) {
            self.createdOn = createdOn
            self.id = id
            self.kind = kind
            self.modifiedOn = modifiedOn
            self.name = name
            self.numItems = numItems
            self.numReferencingFilters = numReferencingFilters
            self.description = description
        }
    }
}

extension Cloudflare.ListsList.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "redirect": .redirect
            case "hostname": .hostname
            case "asn": .asn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .redirect: "redirect"
        case .hostname: "hostname"
        case .asn: "asn"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ListsList {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case redirect
        case hostname
        case asn
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimGroupMeta: Hashable, Sendable, JSON.Coded {
        @Named("resourceType")
        public var resourceType: String?

        public init(resourceType: String? = nil) {
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimResourceTypeMeta: Hashable, Sendable, JSON.Coded {
        public var location: String?
        @Named("resourceType")
        public var resourceType: String?

        public init(location: String? = nil, resourceType: String? = nil) {
            self.location = location
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimSchemaExtension: Hashable, Sendable, JSON.Coded {
        public var required: Bool
        public var schema: String

        public init(required: Bool, schema: String) {
            self.required = required
            self.schema = schema
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimSchemaAttr: Hashable, Sendable, JSON.Coded {
        @Named("caseExact")
        public var caseExact: Bool
        public var description: String
        @Named("multiValued")
        public var multiValued: Bool
        public var mutability: Cloudflare.IamScimSchemaAttr.Mutability
        public var name: String
        public var required: Bool
        public var returned: Cloudflare.IamScimSchemaAttr.Returned
        public var type: Cloudflare.IamScimSchemaAttr.TypeValue
        public var uniqueness: Cloudflare.IamScimSchemaAttr.Uniqueness
        @Named("canonicalValues")
        public var canonicalValues: [String]?
        @Named("referenceTypes")
        public var referenceTypes: [String]?
        @Named("subAttributes")
        public var subAttributes: [Cloudflare.IamScimSchemaAttr]?

        public init(
            caseExact: Bool,
            description: String,
            multiValued: Bool,
            mutability: Cloudflare.IamScimSchemaAttr.Mutability,
            name: String,
            required: Bool,
            returned: Cloudflare.IamScimSchemaAttr.Returned,
            type: Cloudflare.IamScimSchemaAttr.TypeValue,
            uniqueness: Cloudflare.IamScimSchemaAttr.Uniqueness,
            canonicalValues: [String]? = nil,
            referenceTypes: [String]? = nil,
            subAttributes: [Cloudflare.IamScimSchemaAttr]? = nil
        ) {
            self.caseExact = caseExact
            self.description = description
            self.multiValued = multiValued
            self.mutability = mutability
            self.name = name
            self.required = required
            self.returned = returned
            self.type = type
            self.uniqueness = uniqueness
            self.canonicalValues = canonicalValues
            self.referenceTypes = referenceTypes
            self.subAttributes = subAttributes
        }
    }
}

extension Cloudflare.IamScimSchemaAttr.Mutability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "readOnly": .readOnly
            case "readWrite": .readWrite
            case "immutable": .immutable
            case "writeOnly": .writeOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readOnly: "readOnly"
        case .readWrite: "readWrite"
        case .immutable: "immutable"
        case .writeOnly: "writeOnly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamScimSchemaAttr.Returned {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            case "default": .`default`
            case "request": .request
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .`default`: "default"
        case .request: "request"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamScimSchemaAttr.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "decimal": .decimal
            case "integer": .integer
            case "dateTime": .dateTime
            case "reference": .reference
            case "complex": .complex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .decimal: "decimal"
        case .integer: "integer"
        case .dateTime: "dateTime"
        case .reference: "reference"
        case .complex: "complex"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamScimSchemaAttr.Uniqueness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "server": .server
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .server: "server"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamScimSchemaAttr {
    public enum Mutability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readOnly
        case readWrite
        case immutable
        case writeOnly
        case other(String)
    }
}

extension Cloudflare.IamScimSchemaAttr {
    public enum Returned: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case `default`
        case request
        case other(String)
    }
}

extension Cloudflare.IamScimSchemaAttr {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case decimal
        case integer
        case dateTime
        case reference
        case complex
        case other(String)
    }
}

extension Cloudflare.IamScimSchemaAttr {
    public enum Uniqueness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case server
        case global
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimSchemaMeta: Hashable, Sendable, JSON.Coded {
        public var location: String?
        @Named("resourceType")
        public var resourceType: String?

        public init(location: String? = nil, resourceType: String? = nil) {
            self.location = location
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimAuthenticationScheme: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var type: String
        @Named("documentationUri")
        public var documentationUri: String?
        public var primary: Bool?
        @Named("specUri")
        public var specUri: String?

        public init(description: String, name: String, type: String, documentationUri: String? = nil, primary: Bool? = nil, specUri: String? = nil) {
            self.description = description
            self.name = name
            self.type = type
            self.documentationUri = documentationUri
            self.primary = primary
            self.specUri = specUri
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimBulkFeature: Hashable, Sendable, JSON.Coded {
        @Named("maxOperations")
        public var maxOperations: Int64
        @Named("maxPayloadSize")
        public var maxPayloadSize: Int64
        public var supported: Bool

        public init(maxOperations: Int64, maxPayloadSize: Int64, supported: Bool) {
            self.maxOperations = maxOperations
            self.maxPayloadSize = maxPayloadSize
            self.supported = supported
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimFeature: Hashable, Sendable, JSON.Coded {
        public var supported: Bool

        public init(supported: Bool) {
            self.supported = supported
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimFilterFeature: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int64
        public var supported: Bool

        public init(maxResults: Int64, supported: Bool) {
            self.maxResults = maxResults
            self.supported = supported
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamRequestIp: Hashable, Sendable, JSON.Coded {
        public var `in`: [String]?
        public var notIn: [String]?

        public init(in: [String]? = nil, notIn: [String]? = nil) {
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension Cloudflare {
    public enum IamResources: Hashable, Sendable, JSON.Coded {
        indirect case iamResourcesTypeObjectString([String: String])
        indirect case iamResourcesTypeObjectNested([String: [String: String]])
        case other(JSON)
    }
}

extension Cloudflare.IamResources {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .iamResourcesTypeObjectString(try JSON.Dictionary(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isObject { return .iamResourcesTypeObjectNested(try JSON.Dictionary(JSON.Dictionary(String.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .iamResourcesTypeObjectString(let value): try JSON.Dictionary(String.coder).json(value)
                case .iamResourcesTypeObjectNested(let value): try JSON.Dictionary(JSON.Dictionary(String.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBy: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var order: Cloudflare.OrderBy.Order?

        public init(value: String, order: Cloudflare.OrderBy.Order? = nil) {
            self.value = value
            self.order = order
        }
    }
}

extension Cloudflare.OrderBy.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrderBy {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMemberSubjectUser: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var name: String
        public var twoFactorAuthenticationEnabled: Bool

        public init(email: String, id: String, name: String, twoFactorAuthenticationEnabled: Bool) {
            self.email = email
            self.id = id
            self.name = name
            self.twoFactorAuthenticationEnabled = twoFactorAuthenticationEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMemberPolicyRole: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMemberPolicyScope: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var subsetOf: [Cloudflare.OrganizationsMemberPolicyScope]?

        public init(key: String, subsetOf: [Cloudflare.OrganizationsMemberPolicyScope]? = nil) {
            self.key = key
            self.subsetOf = subsetOf
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inScope: Bool
        public var name: String
        public var status: Cloudflare.OrganizationPoliciesAccount.Status
        public var appliedRevision: Int64?
        public var lastConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nameScopeSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            inScope: Bool,
            name: String,
            status: Cloudflare.OrganizationPoliciesAccount.Status,
            appliedRevision: Int64? = nil,
            lastConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nameScopeSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.inScope = inScope
            self.name = name
            self.status = status
            self.appliedRevision = appliedRevision
            self.lastConfirmedAt = lastConfirmedAt
            self.nameScopeSync = nameScopeSync
        }
    }
}

extension Cloudflare.OrganizationPoliciesAccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "applying": .applying
            case "excluded": .excluded
            case "removing": .removing
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .applying: "applying"
        case .excluded: "excluded"
        case .removing: "removing"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case applying
        case excluded
        case removing
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesCursorResultInfo: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesExclusion: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var inScope: Bool

        public init(accountId: String, inScope: Bool) {
            self.accountId = accountId
            self.inScope = inScope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesExclusionWriteResult: Hashable, Sendable, JSON.Coded {
        public var id: Cloudflare.OrganizationPoliciesExclusionWriteResult.Id
        public var revision: Int64
        public let status: Cloudflare.OrganizationPoliciesExclusionWriteResult.Status

        public init(id: Cloudflare.OrganizationPoliciesExclusionWriteResult.Id, revision: Int64) {
            self.id = id
            self.revision = revision
            self.status = .pending
        }

        private init(id: Cloudflare.OrganizationPoliciesExclusionWriteResult.Id, revision: Int64, status: Cloudflare.OrganizationPoliciesExclusionWriteResult.Status) {
            self.id = id
            self.revision = revision
            self.status = status
        }
    }
}

extension Cloudflare.OrganizationPoliciesExclusionWriteResult.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default-deny": .defaultDeny
            case "enforce-twofactor": .enforceTwofactor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultDeny: "default-deny"
        case .enforceTwofactor: "enforce-twofactor"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesExclusionWriteResult.Status {
    public var description: String { rawValue }
}

extension Cloudflare.OrganizationPoliciesExclusionWriteResult {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultDeny
        case enforceTwofactor
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesExclusionWriteResult {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pending
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyUpdateResult: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: Cloudflare.OrganizationPoliciesPolicyUpdateResult.Id
        public var progressStatus: Cloudflare.OrganizationPoliciesPolicyUpdateResult.ProgressStatus
        public var revision: Int64
        public var state: Cloudflare.OrganizationPoliciesPolicyUpdateResult.State

        public init(
            enabled: Bool,
            id: Cloudflare.OrganizationPoliciesPolicyUpdateResult.Id,
            progressStatus: Cloudflare.OrganizationPoliciesPolicyUpdateResult.ProgressStatus,
            revision: Int64,
            state: Cloudflare.OrganizationPoliciesPolicyUpdateResult.State
        ) {
            self.enabled = enabled
            self.id = id
            self.progressStatus = progressStatus
            self.revision = revision
            self.state = state
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResult.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default-deny": .defaultDeny
            case "enforce-twofactor": .enforceTwofactor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultDeny: "default-deny"
        case .enforceTwofactor: "enforce-twofactor"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResult.ProgressStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "unknown": .unknown
            case "applying": .applying
            case "removing": .removing
            case "up_to_date": .upToDate
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .unknown: "unknown"
        case .applying: "applying"
        case .removing: "removing"
        case .upToDate: "up_to_date"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResult.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabling": .disabling
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabling: "disabling"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResult {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultDeny
        case enforceTwofactor
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResult {
    public enum ProgressStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case unknown
        case applying
        case removing
        case upToDate
        case off
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResult {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabling
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var name: String

        public init(code: String, name: String) {
            self.code = code
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamUserInvite: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var invitedBy: String?
        public var invitedMemberEmail: String?
        public var invitedMemberId: String?
        public var invitedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationIsEnforcingTwofactor: Bool?
        public var organizationName: String?
        public var roles: [String]?
        public var status: Cloudflare.IamUserInvite.Status?

        public init(
            organizationId: String,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            invitedBy: String? = nil,
            invitedMemberEmail: String? = nil,
            invitedMemberId: String? = nil,
            invitedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationIsEnforcingTwofactor: Bool? = nil,
            organizationName: String? = nil,
            roles: [String]? = nil,
            status: Cloudflare.IamUserInvite.Status? = nil
        ) {
            self.organizationId = organizationId
            self.expiresOn = expiresOn
            self.id = id
            self.invitedBy = invitedBy
            self.invitedMemberEmail = invitedMemberEmail
            self.invitedMemberId = invitedMemberId
            self.invitedOn = invitedOn
            self.organizationIsEnforcingTwofactor = organizationIsEnforcingTwofactor
            self.organizationName = organizationName
            self.roles = roles
            self.status = status
        }
    }
}

extension Cloudflare.IamUserInvite.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "rejected": .rejected
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamUserInvite {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case rejected
        case expired
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KaminoMessage: Hashable, Sendable, JSON.Coded {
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
    public struct KaminoEnvironmentPosition: Hashable, Sendable, JSON.Coded {
        public var after: String?
        public var before: String?

        public init(after: String? = nil, before: String? = nil) {
            self.after = after
            self.before = before
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationRuleInputFixedPrice: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var expression: String
        public var price: String
        public var scheme: Cloudflare.MonetizationMonetizationRuleInputFixedPrice.Scheme
        public var description: String?
        public var enabled: Bool?
        public var id: String?

        public init(
            address: String,
            expression: String,
            price: String,
            scheme: Cloudflare.MonetizationMonetizationRuleInputFixedPrice.Scheme,
            description: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil
        ) {
            self.address = address
            self.expression = expression
            self.price = price
            self.scheme = scheme
            self.description = description
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare.MonetizationMonetizationRuleInputFixedPrice.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "upto": .upto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .upto: "upto"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MonetizationMonetizationRuleInputFixedPrice {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case upto
        case other(String)
    }
}
