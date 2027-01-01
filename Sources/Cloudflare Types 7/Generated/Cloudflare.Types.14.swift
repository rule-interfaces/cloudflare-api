public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthZoneDnsRecords: Hashable, Sendable, JSON.Coded {
        public var bimiRecords: [Cloudflare.EmailAuthDnsRecordInfo]?
        public var cnameDkimRecords: [Cloudflare.EmailAuthDnsRecordInfo]?
        public var cnameDmarcRecords: [Cloudflare.EmailAuthDnsRecordInfo]?
        public var cnameSpfRecords: [Cloudflare.EmailAuthDnsRecordInfo]?
        public var dkimRecords: [Cloudflare.EmailAuthDnsRecordInfo]?
        public var dmarcRecords: [Cloudflare.EmailAuthDnsRecordInfo]?
        public var resolvedDmarcRecords: [Cloudflare.EmailAuthResolvedDmarcRecord]?
        public var spfRecords: [Cloudflare.EmailAuthDnsRecordInfo]?

        public init(
            bimiRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil,
            cnameDkimRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil,
            cnameDmarcRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil,
            cnameSpfRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil,
            dkimRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil,
            dmarcRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil,
            resolvedDmarcRecords: [Cloudflare.EmailAuthResolvedDmarcRecord]? = nil,
            spfRecords: [Cloudflare.EmailAuthDnsRecordInfo]? = nil
        ) {
            self.bimiRecords = bimiRecords
            self.cnameDkimRecords = cnameDkimRecords
            self.cnameDmarcRecords = cnameDmarcRecords
            self.cnameSpfRecords = cnameSpfRecords
            self.dkimRecords = dkimRecords
            self.dmarcRecords = dmarcRecords
            self.resolvedDmarcRecords = resolvedDmarcRecords
            self.spfRecords = spfRecords
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthSpfComponent: Hashable, Sendable, JSON.Coded {
        public var lookupCount: Int64
        public var result: Cloudflare.EmailAuthSpfComponent.Result
        public var type: Cloudflare.EmailAuthSpfComponent.TypeValue
        public var value: String
        public var nested: Cloudflare.EmailAuthSpfTree?

        public init(lookupCount: Int64, result: Cloudflare.EmailAuthSpfComponent.Result, type: Cloudflare.EmailAuthSpfComponent.TypeValue, value: String, nested: Cloudflare.EmailAuthSpfTree? = nil) {
            self.lookupCount = lookupCount
            self.result = result
            self.type = type
            self.value = value
            self.nested = nested
        }
    }
}

extension Cloudflare.EmailAuthSpfComponent.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "neutral": .neutral
            case "fail": .fail
            case "soft_fail": .softFail
            case "none": .none
            case "temp_error": .tempError
            case "perm_error": .permError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .neutral: "neutral"
        case .fail: "fail"
        case .softFail: "soft_fail"
        case .none: "none"
        case .tempError: "temp_error"
        case .permError: "perm_error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailAuthSpfComponent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "A": .a
            case "MX": .mx
            case "IP4": .ip4
            case "IP6": .ip6
            case "EXISTS": .exists
            case "INCLUDE": .include
            case "PTR": .ptr
            case "REDIRECT": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .a: "A"
        case .mx: "MX"
        case .ip4: "IP4"
        case .ip6: "IP6"
        case .exists: "EXISTS"
        case .include: "INCLUDE"
        case .ptr: "PTR"
        case .redirect: "REDIRECT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailAuthSpfComponent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case neutral
        case fail
        case softFail
        case none
        case tempError
        case permError
        case other(String)
    }
}

extension Cloudflare.EmailAuthSpfComponent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case a
        case mx
        case ip4
        case ip6
        case exists
        case include
        case ptr
        case redirect
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailCatchAllRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleCatchallAction]?
        public var enabled: Bool?
        public var id: String?
        public var matchers: [Cloudflare.EmailRuleCatchallMatcher]?
        public var name: String?
        public var source: Cloudflare.EmailCatchAllRule.Source?
        public var tag: String?

        public init(
            actions: [Cloudflare.EmailRuleCatchallAction]? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            matchers: [Cloudflare.EmailRuleCatchallMatcher]? = nil,
            name: String? = nil,
            source: Cloudflare.EmailCatchAllRule.Source? = nil,
            tag: String? = nil
        ) {
            self.actions = actions
            self.enabled = enabled
            self.id = id
            self.matchers = matchers
            self.name = name
            self.source = source
            self.tag = tag
        }
    }
}

extension Cloudflare.EmailCatchAllRule.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailCatchAllRule {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRules: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleAction]?
        public var enabled: Bool?
        public var id: String?
        public var matchers: [Cloudflare.EmailRuleMatcher]?
        public var name: String?
        public var priority: Int64?
        public var source: Cloudflare.EmailRules.Source?
        public var tag: String?

        public init(
            actions: [Cloudflare.EmailRuleAction]? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            matchers: [Cloudflare.EmailRuleMatcher]? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            source: Cloudflare.EmailRules.Source? = nil,
            tag: String? = nil
        ) {
            self.actions = actions
            self.enabled = enabled
            self.id = id
            self.matchers = matchers
            self.name = name
            self.priority = priority
            self.source = source
            self.tag = tag
        }
    }
}

extension Cloudflare.EmailRules.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailRules {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainConfigError: Hashable, Sendable, JSON.Coded {
        public var code: Cloudflare.EmailSendingSubdomainConfigError.Code
        public var conflictingSubdomain: String?
        public var existing: Cloudflare.EmailDnsRecord?
        public var missing: Cloudflare.EmailDnsRecord?
        public var multiple: [Cloudflare.EmailDnsRecord]?

        public init(
            code: Cloudflare.EmailSendingSubdomainConfigError.Code,
            conflictingSubdomain: String? = nil,
            existing: Cloudflare.EmailDnsRecord? = nil,
            missing: Cloudflare.EmailDnsRecord? = nil,
            multiple: [Cloudflare.EmailDnsRecord]? = nil
        ) {
            self.code = code
            self.conflictingSubdomain = conflictingSubdomain
            self.existing = existing
            self.missing = missing
            self.multiple = multiple
        }
    }
}

extension Cloudflare.EmailSendingSubdomainConfigError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mx.missing": .mxMissing
            case "mx.foreign": .mxForeign
            case "spf.missing": .spfMissing
            case "spf.foreign": .spfForeign
            case "spf.multiple": .spfMultiple
            case "dkim.missing": .dkimMissing
            case "dkim.conflict": .dkimConflict
            case "dmarc.missing": .dmarcMissing
            case "dmarc.multiple": .dmarcMultiple
            case "dmarc.incompatible": .dmarcIncompatible
            case "domainkey.delegated": .domainkeyDelegated
            case "sending_subdomain.conflict": .sendingSubdomainConflict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mxMissing: "mx.missing"
        case .mxForeign: "mx.foreign"
        case .spfMissing: "spf.missing"
        case .spfForeign: "spf.foreign"
        case .spfMultiple: "spf.multiple"
        case .dkimMissing: "dkim.missing"
        case .dkimConflict: "dkim.conflict"
        case .dmarcMissing: "dmarc.missing"
        case .dmarcMultiple: "dmarc.multiple"
        case .dmarcIncompatible: "dmarc.incompatible"
        case .domainkeyDelegated: "domainkey.delegated"
        case .sendingSubdomainConflict: "sending_subdomain.conflict"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSendingSubdomainConfigError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mxMissing
        case mxForeign
        case spfMissing
        case spfForeign
        case spfMultiple
        case dkimMissing
        case dkimConflict
        case dmarcMissing
        case dmarcMultiple
        case dmarcIncompatible
        case domainkeyDelegated
        case sendingSubdomainConflict
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallZonelockdown: Hashable, Sendable, JSON.Coded {
        public var configurations: [Cloudflare.FirewallZonelockdown.Configurations]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var paused: Bool
        public var urls: [String]

        public init(
            configurations: [Cloudflare.FirewallZonelockdown.Configurations],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            paused: Bool,
            urls: [String]
        ) {
            self.configurations = configurations
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.modifiedOn = modifiedOn
            self.paused = paused
            self.urls = urls
        }
    }
}

extension Cloudflare.FirewallZonelockdown.Configurations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallSchemasIpConfiguration(try Cloudflare.FirewallSchemasIpConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .firewallSchemasCidrConfiguration(try Cloudflare.FirewallSchemasCidrConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallSchemasIpConfiguration(let value): try Cloudflare.FirewallSchemasIpConfiguration.coder.json(value)
                case .firewallSchemasCidrConfiguration(let value): try Cloudflare.FirewallSchemasCidrConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FirewallZonelockdown {
    public enum Configurations: Hashable, Sendable, JSON.Coded {
        indirect case firewallSchemasIpConfiguration(Cloudflare.FirewallSchemasIpConfiguration)
        indirect case firewallSchemasCidrConfiguration(Cloudflare.FirewallSchemasCidrConfiguration)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterRuleResponse: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.FirewallFilterRuleResponse.Action?
        public var description: String?
        public var id: String?
        public var paused: Bool?
        public var priority: Double?
        public var products: [Cloudflare.FirewallFilterRuleResponse.Products]?
        public var ref: String?
        public var filter: Cloudflare.FirewallFilterRuleResponse.Filter?

        public init(
            action: Cloudflare.FirewallFilterRuleResponse.Action? = nil,
            description: String? = nil,
            id: String? = nil,
            paused: Bool? = nil,
            priority: Double? = nil,
            products: [Cloudflare.FirewallFilterRuleResponse.Products]? = nil,
            ref: String? = nil,
            filter: Cloudflare.FirewallFilterRuleResponse.Filter? = nil
        ) {
            self.action = action
            self.description = description
            self.id = id
            self.paused = paused
            self.priority = priority
            self.products = products
            self.ref = ref
            self.filter = filter
        }
    }
}

extension Cloudflare.FirewallFilterRuleResponse.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            case "allow": .allow
            case "log": .log
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .allow: "allow"
        case .log: "log"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallFilterRuleResponse.Products {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zoneLockdown": .zoneLockdown
            case "uaBlock": .uaBlock
            case "bic": .bic
            case "hot": .hot
            case "securityLevel": .securityLevel
            case "rateLimit": .rateLimit
            case "waf": .waf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zoneLockdown: "zoneLockdown"
        case .uaBlock: "uaBlock"
        case .bic: "bic"
        case .hot: "hot"
        case .securityLevel: "securityLevel"
        case .rateLimit: "rateLimit"
        case .waf: "waf"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallFilterRuleResponse.Filter {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "deleted"]) { return .firewallDeletedFilter(try Cloudflare.FirewallDeletedFilter.coder.parse(json: json)) }
                if json.isObject { return .firewallFilter(try Cloudflare.FirewallFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallFilter(let value): try Cloudflare.FirewallFilter.coder.json(value)
                case .firewallDeletedFilter(let value): try Cloudflare.FirewallDeletedFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FirewallFilterRuleResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case jsChallenge
        case managedChallenge
        case allow
        case log
        case bypass
        case other(String)
    }
}

extension Cloudflare.FirewallFilterRuleResponse {
    public enum Products: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zoneLockdown
        case uaBlock
        case bic
        case hot
        case securityLevel
        case rateLimit
        case waf
        case other(String)
    }
}

extension Cloudflare.FirewallFilterRuleResponse {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case firewallFilter(Cloudflare.FirewallFilter)
        indirect case firewallDeletedFilter(Cloudflare.FirewallDeletedFilter)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFirewalluablock: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallSchemasConfiguration?
        public var description: String?
        public var id: String?
        public var mode: Cloudflare.FirewallFirewalluablock.Mode?
        public var paused: Bool?

        public init(
            configuration: Cloudflare.FirewallSchemasConfiguration? = nil,
            description: String? = nil,
            id: String? = nil,
            mode: Cloudflare.FirewallFirewalluablock.Mode? = nil,
            paused: Bool? = nil
        ) {
            self.configuration = configuration
            self.description = description
            self.id = id
            self.mode = mode
            self.paused = paused
        }
    }
}

extension Cloudflare.FirewallFirewalluablock.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallFirewalluablock {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallApiResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.FirewallApiResponseCollection.Success
        public var result: [JSON]?
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [JSON]? = nil, resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.FirewallApiResponseCollection.Success,
            result: [JSON]?,
            resultInfo: Cloudflare.FirewallResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.FirewallApiResponseCollection.Success {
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

extension Cloudflare.FirewallApiResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum FirewallPackage: Hashable, Sendable, JSON.Coded {
        indirect case firewallPackageDefinition(Cloudflare.FirewallPackageDefinition)
        indirect case firewallAnomalyPackage(Cloudflare.FirewallAnomalyPackage)
        case other(JSON)
    }
}

extension Cloudflare.FirewallPackage {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("active") {
                    do throws(JSON.Error) {
                        return .firewallAnomalyPackage(try Cloudflare.FirewallAnomalyPackage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["status"] == .string("active") { return .firewallPackageDefinition(try Cloudflare.FirewallPackageDefinition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallPackageDefinition(let value): try Cloudflare.FirewallPackageDefinition.coder.json(value)
                case .firewallAnomalyPackage(let value): try Cloudflare.FirewallAnomalyPackage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthchecksHealthchecks: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var checkRegions: [Cloudflare.HealthchecksHealthchecks.CheckRegions]?
        public var consecutiveFails: Int64?
        public var consecutiveSuccesses: Int64?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var failureReason: String?
        public var httpConfig: Cloudflare.HealthchecksHttpConfig?
        public var id: String?
        public var interval: Int64?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var retries: Int64?
        public var status: Cloudflare.HealthchecksHealthchecks.Status?
        public var suspended: Bool?
        public var tcpConfig: Cloudflare.HealthchecksTcpConfig?
        public var timeout: Int64?
        public var type: String?

        public init(
            address: String? = nil,
            checkRegions: [Cloudflare.HealthchecksHealthchecks.CheckRegions]? = nil,
            consecutiveFails: Int64? = nil,
            consecutiveSuccesses: Int64? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            failureReason: String? = nil,
            httpConfig: Cloudflare.HealthchecksHttpConfig? = nil,
            id: String? = nil,
            interval: Int64? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            retries: Int64? = nil,
            status: Cloudflare.HealthchecksHealthchecks.Status? = nil,
            suspended: Bool? = nil,
            tcpConfig: Cloudflare.HealthchecksTcpConfig? = nil,
            timeout: Int64? = nil,
            type: String? = nil
        ) {
            self.address = address
            self.checkRegions = checkRegions
            self.consecutiveFails = consecutiveFails
            self.consecutiveSuccesses = consecutiveSuccesses
            self.createdOn = createdOn
            self.description = description
            self.failureReason = failureReason
            self.httpConfig = httpConfig
            self.id = id
            self.interval = interval
            self.modifiedOn = modifiedOn
            self.name = name
            self.retries = retries
            self.status = status
            self.suspended = suspended
            self.tcpConfig = tcpConfig
            self.timeout = timeout
            self.type = type
        }
    }
}

extension Cloudflare.HealthchecksHealthchecks.CheckRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEU": .weu
            case "EEU": .eeu
            case "NSAM": .nsam
            case "SSAM": .ssam
            case "OC": .oc
            case "ME": .me
            case "NAF": .naf
            case "SAF": .saf
            case "IN": .`in`
            case "SEAS": .seas
            case "NEAS": .neas
            case "ALL_REGIONS": .allRegions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weu: "WEU"
        case .eeu: "EEU"
        case .nsam: "NSAM"
        case .ssam: "SSAM"
        case .oc: "OC"
        case .me: "ME"
        case .naf: "NAF"
        case .saf: "SAF"
        case .`in`: "IN"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HealthchecksHealthchecks.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "healthy": .healthy
            case "unhealthy": .unhealthy
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .healthy: "healthy"
        case .unhealthy: "unhealthy"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HealthchecksHealthchecks {
    public enum CheckRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weu
        case eeu
        case nsam
        case ssam
        case oc
        case me
        case naf
        case saf
        case `in`
        case seas
        case neas
        case allRegions
        case other(String)
    }
}

extension Cloudflare.HealthchecksHealthchecks {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case healthy
        case unhealthy
        case suspended
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationRuleCollection: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.MonetizationMonetizationRule]

        public init(rules: [Cloudflare.MonetizationMonetizationRule]) {
            self.rules = rules
        }
    }
}

extension Cloudflare {
    public enum KeySuppliers: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.KeySuppliers.Inherit)
        indirect case replace(Cloudflare.KeySuppliers.Replace)
        case other(JSON)
    }
}

extension Cloudflare.KeySuppliers.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.KeySuppliers.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.KeySuppliers.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.KeySuppliers.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.KeySuppliers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.KeySuppliers.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.KeySuppliers.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.KeySuppliers.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.KeySuppliers.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.KeySuppliers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.KeySuppliers.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.KeySuppliers.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.KeySuppliers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.KeySuppliers.Replace.Mode
        public var value: [Cloudflare.CloudforceOneEventsPirOrganizationReference]

        public init(value: [Cloudflare.CloudforceOneEventsPirOrganizationReference]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.KeySuppliers.Replace.Mode, value: [Cloudflare.CloudforceOneEventsPirOrganizationReference]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotRttStats: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: Cloudflare.DigitalExperienceMonitoringRttStats

        public init(timestamp: String, value: Cloudflare.DigitalExperienceMonitoringRttStats) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotCpuApps: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: [Cloudflare.DigitalExperienceMonitoringCpuPctByApp]

        public init(timestamp: String, value: [Cloudflare.DigitalExperienceMonitoringCpuPctByApp]) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotRamApps: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: [Cloudflare.DigitalExperienceMonitoringRamUsedPctByApp]

        public init(timestamp: String, value: [Cloudflare.DigitalExperienceMonitoringRamUsedPctByApp]) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimeslotTunnelStats: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: Cloudflare.DigitalExperienceMonitoringTunnelStats

        public init(timestamp: String, value: Cloudflare.DigitalExperienceMonitoringTunnelStats) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringIpInfo: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringIpLocation?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringIpLocation? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetStandardResponse: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var ipSet: Int64
        public var name: String
        public let advanced: Cloudflare.DnsSettingsNameserverSetStandardResponse.Advanced
        public var nameservers: [Cloudflare.DnsSettingsNameserverSetResponseMember]

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, ipSet: Int64, name: String, nameservers: [Cloudflare.DnsSettingsNameserverSetResponseMember]) {
            self.createdOn = createdOn
            self.id = id
            self.ipSet = ipSet
            self.name = name
            self.nameservers = nameservers
            self.advanced = .`false`
        }

        private init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            ipSet: Int64,
            name: String,
            advanced: Cloudflare.DnsSettingsNameserverSetStandardResponse.Advanced,
            nameservers: [Cloudflare.DnsSettingsNameserverSetResponseMember]
        ) {
            self.createdOn = createdOn
            self.id = id
            self.ipSet = ipSet
            self.name = name
            self.advanced = advanced
            self.nameservers = nameservers
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetStandardResponse.Advanced {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Cloudflare.DnsSettingsNameserverSetStandardResponse {
    public enum Advanced: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
