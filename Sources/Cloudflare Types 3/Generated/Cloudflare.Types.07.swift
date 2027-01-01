public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import Form
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesEnableEnforceTwoFactorRequest: Hashable, Sendable, JSON.Coded {
        public let enabled: Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest.Enabled
        public var initialExcludedAccountIds: [String]?

        public init(initialExcludedAccountIds: [String]? = nil) {
            self.initialExcludedAccountIds = initialExcludedAccountIds
            self.enabled = .`true`
        }

        private init(enabled: Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest.Enabled, initialExcludedAccountIds: [String]?) {
            self.enabled = enabled
            self.initialExcludedAccountIds = initialExcludedAccountIds
        }
    }
}

extension Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest.Enabled {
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

extension Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsCreateOrganizationProfileRequest: Hashable, Sendable, JSON.Coded {
        public var businessAddress: String?
        public var businessEmail: String?
        public var businessName: String?
        public var businessPhone: String?
        public var externalMetadata: String?

        public init(businessAddress: String? = nil, businessEmail: String? = nil, businessName: String? = nil, businessPhone: String? = nil, externalMetadata: String? = nil) {
            self.businessAddress = businessAddress
            self.businessEmail = businessEmail
            self.businessName = businessName
            self.businessPhone = businessPhone
            self.externalMetadata = externalMetadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsDeleteOrganizationResult: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesPagesDeployHookResponse: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OriginsDetails: Hashable, Sendable, JSON.Coded {
        public var origin: String
        public var name: String?

        public init(origin: String, name: String? = nil) {
            self.origin = origin
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outage: Hashable, Sendable, JSON.Coded {
        @Named("outageCause")
        public var outageCause: String
        @Named("outageType")
        public var outageType: String

        public init(outageCause: String, outageType: String) {
            self.outageCause = outageCause
            self.outageType = outageType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta7: Hashable, Sendable, JSON.Coded {
        public var dataTime: String
        public var queryTime: String
        public var totalPeers: Int64

        public init(dataTime: String, queryTime: String, totalPeers: Int64) {
            self.dataTime = dataTime
            self.queryTime = queryTime
            self.totalPeers = totalPeers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Meta8: Hashable, Sendable, JSON.Coded {
        public var stale: Bool
        @Named("dataTime")
        public var dataTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("effectiveCollector")
        public var effectiveCollector: String?
        @Named("queryTime")
        public var queryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(stale: Bool, dataTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, effectiveCollector: String? = nil, queryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.stale = stale
            self.dataTime = dataTime
            self.effectiveCollector = effectiveCollector
            self.queryTime = queryTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta9: Hashable, Sendable, JSON.Coded {
        @Named("dataTime")
        public var dataTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("queryTime")
        public var queryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(dataTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, queryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.dataTime = dataTime
            self.queryTime = queryTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notes: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: String?

        public init(text: String, type: String? = nil) {
            self.text = text
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Introduction: Hashable, Sendable, JSON.Coded {
        public var phase: String
        public var note: String?

        public init(phase: String, note: String? = nil) {
            self.phase = phase
            self.note = note
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigations: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var phases: [String]
        public var effectiveness: String?
        @Named("effectivenessNotes")
        public var effectivenessNotes: String?
        public var strategy: String?

        public init(description: String, phases: [String], effectiveness: String? = nil, effectivenessNotes: String? = nil, strategy: String? = nil) {
            self.description = description
            self.phases = phases
            self.effectiveness = effectiveness
            self.effectivenessNotes = effectivenessNotes
            self.strategy = strategy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservedExamples: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var reference: String

        public init(description: String, reference: String) {
            self.description = description
            self.reference = reference
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ordinalities: Hashable, Sendable, JSON.Coded {
        public var ordinality: String
        public var description: String?

        public init(ordinality: String, description: String? = nil) {
            self.ordinality = ordinality
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origins: Hashable, Sendable, JSON.Coded {
        public var regions: [Cloudflare.Origins.Regions]
        public var slug: String

        public init(regions: [Cloudflare.Origins.Regions], slug: String) {
            self.regions = regions
            self.slug = slug
        }
    }
}

extension Cloudflare.Origins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regions: Hashable, Sendable, JSON.Coded {
        public var region: String

        public init(region: String) {
            self.region = region
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Managed2: Hashable, Sendable, JSON.Coded {
        public var labels: [String]?

        public init(labels: [String]? = nil) {
            self.labels = labels
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Managed3: Hashable, Sendable, JSON.Coded {
        public var labels: [String]

        public init(labels: [String]) {
            self.labels = labels
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Managed: Hashable, Sendable, JSON.Coded {
        public var labels: [String]?

        public init(labels: [String]? = nil) {
            self.labels = labels
        }
    }
}

extension Cloudflare {
    public enum LogshareLogsResponseJsonLines: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.LogshareLogsResponseJsonLines {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogshareFieldsResponse: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}

extension Cloudflare {
    public indirect enum LogshareStartForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension Cloudflare.LogshareStartForm {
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
    public indirect enum LogshareEndForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension Cloudflare.LogshareEndForm {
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
    public struct ManagedTransformsManagedTransforms: Hashable, Sendable, JSON.Coded {
        public var managedRequestHeaders: [Cloudflare.ManagedTransformsManagedTransforms.ManagedRequestHeaders]
        public var managedResponseHeaders: [Cloudflare.ManagedTransformsManagedTransforms.ManagedResponseHeaders]

        public init(
            managedRequestHeaders: [Cloudflare.ManagedTransformsManagedTransforms.ManagedRequestHeaders],
            managedResponseHeaders: [Cloudflare.ManagedTransformsManagedTransforms.ManagedResponseHeaders]
        ) {
            self.managedRequestHeaders = managedRequestHeaders
            self.managedResponseHeaders = managedResponseHeaders
        }
    }
}

extension Cloudflare.ManagedTransformsManagedTransforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRequestHeaders: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var hasConflict: Bool
        public var id: String
        public var conflictsWith: [String]?

        public init(enabled: Bool, hasConflict: Bool, id: String, conflictsWith: [String]? = nil) {
            self.enabled = enabled
            self.hasConflict = hasConflict
            self.id = id
            self.conflictsWith = conflictsWith
        }
    }
}

extension Cloudflare.ManagedTransformsManagedTransforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedResponseHeaders: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var hasConflict: Bool
        public var id: String
        public var conflictsWith: [String]?

        public init(enabled: Bool, hasConflict: Bool, id: String, conflictsWith: [String]? = nil) {
            self.enabled = enabled
            self.hasConflict = hasConflict
            self.id = id
            self.conflictsWith = conflictsWith
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrecursorPrecursorRule: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var showInterstitial: Bool
        public var description: String?
        public var enabled: Bool?
        public var id: String?

        public init(expression: String, showInterstitial: Bool, description: String? = nil, enabled: Bool? = nil, id: String? = nil) {
            self.expression = expression
            self.showInterstitial = showInterstitial
            self.description = description
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NelConfigNelValue: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var conditions: JSON?

        public init(conditions: JSON? = nil) {
            self.conditions = conditions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        @Named("elementId")
        public var elementId: String

        public init(elementId: String) {
            self.elementId = elementId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        @Named("P1")
        public var p1: Cloudflare.Prompt.P1?
        @Named("S1")
        public var s1: Cloudflare.Prompt.S1?
        @Named("S10")
        public var s10: Cloudflare.Prompt.S10?
        @Named("S11")
        public var s11: Cloudflare.Prompt.S11?
        @Named("S12")
        public var s12: Cloudflare.Prompt.S12?
        @Named("S13")
        public var s13: Cloudflare.Prompt.S13?
        @Named("S14")
        public var s14: Cloudflare.Prompt.S14?
        @Named("S2")
        public var s2: Cloudflare.Prompt.S2?
        @Named("S3")
        public var s3: Cloudflare.Prompt.S3?
        @Named("S4")
        public var s4: Cloudflare.Prompt.S4?
        @Named("S5")
        public var s5: Cloudflare.Prompt.S5?
        @Named("S6")
        public var s6: Cloudflare.Prompt.S6?
        @Named("S7")
        public var s7: Cloudflare.Prompt.S7?
        @Named("S8")
        public var s8: Cloudflare.Prompt.S8?
        @Named("S9")
        public var s9: Cloudflare.Prompt.S9?

        public init(
            p1: Cloudflare.Prompt.P1? = nil,
            s1: Cloudflare.Prompt.S1? = nil,
            s10: Cloudflare.Prompt.S10? = nil,
            s11: Cloudflare.Prompt.S11? = nil,
            s12: Cloudflare.Prompt.S12? = nil,
            s13: Cloudflare.Prompt.S13? = nil,
            s14: Cloudflare.Prompt.S14? = nil,
            s2: Cloudflare.Prompt.S2? = nil,
            s3: Cloudflare.Prompt.S3? = nil,
            s4: Cloudflare.Prompt.S4? = nil,
            s5: Cloudflare.Prompt.S5? = nil,
            s6: Cloudflare.Prompt.S6? = nil,
            s7: Cloudflare.Prompt.S7? = nil,
            s8: Cloudflare.Prompt.S8? = nil,
            s9: Cloudflare.Prompt.S9? = nil
        ) {
            self.p1 = p1
            self.s1 = s1
            self.s10 = s10
            self.s11 = s11
            self.s12 = s12
            self.s13 = s13
            self.s14 = s14
            self.s2 = s2
            self.s3 = s3
            self.s4 = s4
            self.s5 = s5
            self.s6 = s6
            self.s7 = s7
            self.s8 = s8
            self.s9 = s9
        }
    }
}

extension Cloudflare.Prompt.P1 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S1 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S10 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S11 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S12 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S13 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S14 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S2 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S3 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S4 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S5 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S6 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S7 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S8 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt.S9 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Prompt {
    public enum P1: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S1: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S10: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S11: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S12: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S13: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S14: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S2: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S3: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S4: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S5: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S6: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S7: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S8: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Prompt {
    public enum S9: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.Model.Mode
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.mode = .filter
        }

        private init(mode: Cloudflare.Model.Mode, values: [String]) {
            self.mode = mode
            self.values = values
        }
    }
}

extension Cloudflare.Model.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.Model {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filter
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRewrite: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var model: String?
        public var rewritePrompt: String?

        public init(enabled: Bool? = nil, model: String? = nil, rewritePrompt: String? = nil) {
            self.enabled = enabled
            self.model = model
            self.rewritePrompt = rewritePrompt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseOptions: Hashable, Sendable, JSON.Coded {
        public var browserRenderingWaitUntil: Cloudflare.ParseOptions.BrowserRenderingWaitUntil?
        public var contentSelector: [Cloudflare.ParseOptions.ContentSelector]?
        public var includeHeaders: [String: String]?
        public var includeImages: Bool?
        public var specificSitemaps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var useBrowserRendering: Bool?

        public init(
            browserRenderingWaitUntil: Cloudflare.ParseOptions.BrowserRenderingWaitUntil? = nil,
            contentSelector: [Cloudflare.ParseOptions.ContentSelector]? = nil,
            includeHeaders: [String: String]? = nil,
            includeImages: Bool? = nil,
            specificSitemaps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            useBrowserRendering: Bool? = nil
        ) {
            self.browserRenderingWaitUntil = browserRenderingWaitUntil
            self.contentSelector = contentSelector
            self.includeHeaders = includeHeaders
            self.includeImages = includeImages
            self.specificSitemaps = specificSitemaps
            self.useBrowserRendering = useBrowserRendering
        }
    }
}

extension Cloudflare.ParseOptions.BrowserRenderingWaitUntil {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "load": .load
            case "domcontentloaded": .domcontentloaded
            case "networkidle0": .networkidle0
            case "networkidle2": .networkidle2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .load: "load"
        case .domcontentloaded: "domcontentloaded"
        case .networkidle0: "networkidle0"
        case .networkidle2: "networkidle2"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ParseOptions {
    public enum BrowserRenderingWaitUntil: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case load
        case domcontentloaded
        case networkidle0
        case networkidle2
        case other(String)
    }
}

extension Cloudflare.ParseOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSelector: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var selector: String

        public init(path: String, selector: String) {
            self.path = path
            self.selector = selector
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalogCompactionConfig: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.R2DataCatalogCatalogCompactionConfig.State
        public var targetSizeMb: Cloudflare.R2DataCatalogCatalogCompactionConfig.TargetSizeMb

        public init(state: Cloudflare.R2DataCatalogCatalogCompactionConfig.State, targetSizeMb: Cloudflare.R2DataCatalogCatalogCompactionConfig.TargetSizeMb) {
            self.state = state
            self.targetSizeMb = targetSizeMb
        }
    }
}

extension Cloudflare.R2DataCatalogCatalogCompactionConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCatalogCompactionConfig.TargetSizeMb {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "64": ._64
            case "128": ._128
            case "256": ._256
            case "512": ._512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._64: "64"
        case ._128: "128"
        case ._256: "256"
        case ._512: "512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCatalogCompactionConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogCatalogCompactionConfig {
    public enum TargetSizeMb: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _64
        case _128
        case _256
        case _512
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogSnapshotExpirationConfig: Hashable, Sendable, JSON.Coded {
        public var maxSnapshotAge: String
        public var minSnapshotsToKeep: Int64
        public var state: Cloudflare.R2DataCatalogSnapshotExpirationConfig.State

        public init(maxSnapshotAge: String, minSnapshotsToKeep: Int64, state: Cloudflare.R2DataCatalogSnapshotExpirationConfig.State) {
            self.maxSnapshotAge = maxSnapshotAge
            self.minSnapshotsToKeep = minSnapshotsToKeep
            self.state = state
        }
    }
}

extension Cloudflare.R2DataCatalogSnapshotExpirationConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogSnapshotExpirationConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
