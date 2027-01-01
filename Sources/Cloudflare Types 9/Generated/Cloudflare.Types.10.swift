public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_3339
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazWorkerVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.ZarazWorkerVariable.TypeValue
        public var value: Cloudflare.Value

        public init(name: String, value: Cloudflare.Value) {
            self.name = name
            self.value = value
            self.type = .worker
        }

        private init(name: String, type: Cloudflare.ZarazWorkerVariable.TypeValue, value: Cloudflare.Value) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.ZarazWorkerVariable.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazWorkerVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazManagedComponent: Hashable, Sendable, JSON.Coded {
        @Named("blockingTriggers")
        public var blockingTriggers: [String]
        @Named("defaultFields")
        public var defaultFields: [String: Cloudflare.ZarazManagedComponent.DefaultFields]
        public var enabled: Bool
        public var name: String
        public var component: String
        public var permissions: [String]
        public var settings: [String: Cloudflare.ZarazManagedComponent.Settings]
        public let type: Cloudflare.ZarazManagedComponent.TypeValue
        @Named("defaultPurpose")
        public var defaultPurpose: String?
        @Named("vendorName")
        public var vendorName: String?
        @Named("vendorPolicyUrl")
        public var vendorPolicyUrl: String?
        public var actions: [String: Cloudflare.Actions]?
        @Named("neoEvents")
        public var neoEvents: [Cloudflare.Actions]?

        public init(
            blockingTriggers: [String],
            defaultFields: [String: Cloudflare.ZarazManagedComponent.DefaultFields],
            enabled: Bool,
            name: String,
            component: String,
            permissions: [String],
            settings: [String: Cloudflare.ZarazManagedComponent.Settings],
            defaultPurpose: String? = nil,
            vendorName: String? = nil,
            vendorPolicyUrl: String? = nil,
            actions: [String: Cloudflare.Actions]? = nil,
            neoEvents: [Cloudflare.Actions]? = nil
        ) {
            self.blockingTriggers = blockingTriggers
            self.defaultFields = defaultFields
            self.enabled = enabled
            self.name = name
            self.component = component
            self.permissions = permissions
            self.settings = settings
            self.defaultPurpose = defaultPurpose
            self.vendorName = vendorName
            self.vendorPolicyUrl = vendorPolicyUrl
            self.actions = actions
            self.neoEvents = neoEvents
            self.type = .component
        }

        private init(
            blockingTriggers: [String],
            defaultFields: [String: Cloudflare.ZarazManagedComponent.DefaultFields],
            enabled: Bool,
            name: String,
            component: String,
            permissions: [String],
            settings: [String: Cloudflare.ZarazManagedComponent.Settings],
            type: Cloudflare.ZarazManagedComponent.TypeValue,
            defaultPurpose: String?,
            vendorName: String?,
            vendorPolicyUrl: String?,
            actions: [String: Cloudflare.Actions]?,
            neoEvents: [Cloudflare.Actions]?
        ) {
            self.blockingTriggers = blockingTriggers
            self.defaultFields = defaultFields
            self.enabled = enabled
            self.name = name
            self.component = component
            self.permissions = permissions
            self.settings = settings
            self.type = type
            self.defaultPurpose = defaultPurpose
            self.vendorName = vendorName
            self.vendorPolicyUrl = vendorPolicyUrl
            self.actions = actions
            self.neoEvents = neoEvents
        }
    }
}

extension Cloudflare.ZarazManagedComponent.DefaultFields {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZarazManagedComponent.Settings {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZarazManagedComponent.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazManagedComponent {
    public enum DefaultFields: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.ZarazManagedComponent {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.ZarazManagedComponent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case component
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazCustomManagedComponent: Hashable, Sendable, JSON.Coded {
        @Named("blockingTriggers")
        public var blockingTriggers: [String]
        @Named("defaultFields")
        public var defaultFields: [String: Cloudflare.ZarazCustomManagedComponent.DefaultFields]
        public var enabled: Bool
        public var name: String
        public var component: String
        public var permissions: [String]
        public var settings: [String: Cloudflare.ZarazCustomManagedComponent.Settings]
        public let type: Cloudflare.ZarazCustomManagedComponent.TypeValue
        public var worker: Cloudflare.ZarazCustomManagedComponent.Worker
        @Named("defaultPurpose")
        public var defaultPurpose: String?
        @Named("vendorName")
        public var vendorName: String?
        @Named("vendorPolicyUrl")
        public var vendorPolicyUrl: String?
        public var actions: [String: Cloudflare.Actions]?
        @Named("neoEvents")
        public var neoEvents: [Cloudflare.Actions]?

        public init(
            blockingTriggers: [String],
            defaultFields: [String: Cloudflare.ZarazCustomManagedComponent.DefaultFields],
            enabled: Bool,
            name: String,
            component: String,
            permissions: [String],
            settings: [String: Cloudflare.ZarazCustomManagedComponent.Settings],
            worker: Cloudflare.ZarazCustomManagedComponent.Worker,
            defaultPurpose: String? = nil,
            vendorName: String? = nil,
            vendorPolicyUrl: String? = nil,
            actions: [String: Cloudflare.Actions]? = nil,
            neoEvents: [Cloudflare.Actions]? = nil
        ) {
            self.blockingTriggers = blockingTriggers
            self.defaultFields = defaultFields
            self.enabled = enabled
            self.name = name
            self.component = component
            self.permissions = permissions
            self.settings = settings
            self.worker = worker
            self.defaultPurpose = defaultPurpose
            self.vendorName = vendorName
            self.vendorPolicyUrl = vendorPolicyUrl
            self.actions = actions
            self.neoEvents = neoEvents
            self.type = .customMc
        }

        private init(
            blockingTriggers: [String],
            defaultFields: [String: Cloudflare.ZarazCustomManagedComponent.DefaultFields],
            enabled: Bool,
            name: String,
            component: String,
            permissions: [String],
            settings: [String: Cloudflare.ZarazCustomManagedComponent.Settings],
            type: Cloudflare.ZarazCustomManagedComponent.TypeValue,
            worker: Cloudflare.ZarazCustomManagedComponent.Worker,
            defaultPurpose: String?,
            vendorName: String?,
            vendorPolicyUrl: String?,
            actions: [String: Cloudflare.Actions]?,
            neoEvents: [Cloudflare.Actions]?
        ) {
            self.blockingTriggers = blockingTriggers
            self.defaultFields = defaultFields
            self.enabled = enabled
            self.name = name
            self.component = component
            self.permissions = permissions
            self.settings = settings
            self.type = type
            self.worker = worker
            self.defaultPurpose = defaultPurpose
            self.vendorName = vendorName
            self.vendorPolicyUrl = vendorPolicyUrl
            self.actions = actions
            self.neoEvents = neoEvents
        }
    }
}

extension Cloudflare.ZarazCustomManagedComponent.DefaultFields {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZarazCustomManagedComponent.Settings {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZarazCustomManagedComponent.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazCustomManagedComponent {
    public enum DefaultFields: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.ZarazCustomManagedComponent {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.ZarazCustomManagedComponent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customMc = "custom-mc"
    }
}

extension Cloudflare.ZarazCustomManagedComponent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Worker: Hashable, Sendable, JSON.Coded {
        @Named("escapedWorkerName")
        public var escapedWorkerName: String
        @Named("workerTag")
        public var workerTag: String
        @Named("mutableId")
        public var mutableId: String?

        public init(escapedWorkerName: String, workerTag: String, mutableId: String? = nil) {
            self.escapedWorkerName = escapedWorkerName
            self.workerTag = workerTag
            self.mutableId = mutableId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheRulesAegis: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesCacheRulesAegis.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.ZonesCacheRulesAegisValue?

        public init(modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.ZonesCacheRulesAegisValue? = nil) {
            self.modifiedOn = modifiedOn
            self.value = value
            self.id = .aegis
        }

        private init(id: Cloudflare.ZonesCacheRulesAegis.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?, value: Cloudflare.ZonesCacheRulesAegisValue?) {
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheRulesAegis.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesCacheRulesAegis {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aegis
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesNel: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesNel.Id
        public var value: Cloudflare.ZonesNelValue
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesNelValue, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .nel
        }

        private init(id: Cloudflare.ZonesNel.Id, value: Cloudflare.ZonesNelValue, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesNel.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesNel {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nel
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSchemasAutomaticPlatformOptimization: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSchemasAutomaticPlatformOptimization.Id
        public var value: Cloudflare.ZonesAutomaticPlatformOptimization
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesAutomaticPlatformOptimization, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .automaticPlatformOptimization
        }

        private init(
            id: Cloudflare.ZonesSchemasAutomaticPlatformOptimization.Id,
            value: Cloudflare.ZonesAutomaticPlatformOptimization,
            editable: Bool?,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSchemasAutomaticPlatformOptimization.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSchemasAutomaticPlatformOptimization {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automaticPlatformOptimization = "automatic_platform_optimization"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSecurityHeader: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSecurityHeader.Id
        public var value: Cloudflare.ZonesSecurityHeaderValue
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesSecurityHeaderValue, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .securityHeader
        }

        private init(id: Cloudflare.ZonesSecurityHeader.Id, value: Cloudflare.ZonesSecurityHeaderValue, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSecurityHeader.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSecurityHeader {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityHeader = "security_header"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlNormalizationMessage: Hashable, Sendable, JSON.Coded {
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
    public struct Web3ContentListEntryCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.Web3ContentListEntryCollectionResponse.Result
        public let success: Cloudflare.Web3ContentListEntryCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Web3ContentListEntryCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.Web3ContentListEntryCollectionResponse.Result,
            success: Cloudflare.Web3ContentListEntryCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.Web3ContentListEntryCollectionResponse.Success {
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

extension Cloudflare.Web3ContentListEntryCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var entries: [Cloudflare.Web3ContentListEntry]?

        public init(entries: [Cloudflare.Web3ContentListEntry]? = nil) {
            self.entries = entries
        }
    }
}

extension Cloudflare.Web3ContentListEntryCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3ContentListEntrySingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.Web3ContentListEntry
        public let success: Cloudflare.Web3ContentListEntrySingleResponse.Success
        public var resultInfo: Cloudflare.Web3ContentListEntrySingleResponse.ResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.Web3ContentListEntry,
            resultInfo: Cloudflare.Web3ContentListEntrySingleResponse.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.Web3ContentListEntry,
            success: Cloudflare.Web3ContentListEntrySingleResponse.Success,
            resultInfo: Cloudflare.Web3ContentListEntrySingleResponse.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.Web3ContentListEntrySingleResponse.Success {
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

extension Cloudflare.Web3ContentListEntrySingleResponse.ResultInfo {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Web3ContentListEntrySingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.Web3ContentListEntrySingleResponse {
    public enum ResultInfo: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Web3ApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.Web3ApiResponseSingleId.Success
        public var result: Cloudflare.Web3ApiResponseSingleId.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Web3ApiResponseSingleId.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.Web3ApiResponseSingleId.Success, result: Cloudflare.Web3ApiResponseSingleId.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.Web3ApiResponseSingleId.Success {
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

extension Cloudflare.Web3ApiResponseSingleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare.Web3ApiResponseSingleId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3ContentListDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.Web3ContentListDetails
        public let success: Cloudflare.Web3ContentListDetailsResponse.Success
        public var resultInfo: Cloudflare.Web3ContentListDetailsResponse.ResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.Web3ContentListDetails,
            resultInfo: Cloudflare.Web3ContentListDetailsResponse.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.Web3ContentListDetails,
            success: Cloudflare.Web3ContentListDetailsResponse.Success,
            resultInfo: Cloudflare.Web3ContentListDetailsResponse.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.Web3ContentListDetailsResponse.Success {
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

extension Cloudflare.Web3ContentListDetailsResponse.ResultInfo {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Web3ContentListDetailsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.Web3ContentListDetailsResponse {
    public enum ResultInfo: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3CollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.Web3Web3Hostname]
        public let success: Cloudflare.Web3CollectionResponse.Success
        public var resultInfo: Cloudflare.Web3ResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.Web3Web3Hostname], resultInfo: Cloudflare.Web3ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.Web3Web3Hostname],
            success: Cloudflare.Web3CollectionResponse.Success,
            resultInfo: Cloudflare.Web3ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.Web3CollectionResponse.Success {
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

extension Cloudflare.Web3CollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3SingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.Web3Web3Hostname
        public let success: Cloudflare.Web3SingleResponse.Success
        public var resultInfo: Cloudflare.Web3SingleResponse.ResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Web3Web3Hostname, resultInfo: Cloudflare.Web3SingleResponse.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.Web3Web3Hostname,
            success: Cloudflare.Web3SingleResponse.Success,
            resultInfo: Cloudflare.Web3SingleResponse.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.Web3SingleResponse.Success {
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

extension Cloudflare.Web3SingleResponse.ResultInfo {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Web3SingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.Web3SingleResponse {
    public enum ResultInfo: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesZone: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.ZonesZone.Account
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var developmentMode: Double
        public var id: String
        public var meta: Cloudflare.ZonesZone.Meta
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var nameServers: [Coder::Coder.Text<Domain::Domain>]
        public var owner: Cloudflare.ZonesZone.Owner
        public var plan: Cloudflare.ZonesZone.Plan
        public var activatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cnameSuffix: String?
        public var originalDnshost: String?
        public var originalNameServers: [Coder::Coder.Text<Domain::Domain>]?
        public var originalRegistrar: String?
        public var paused: Bool?
        public var permissions: [String]?
        public var status: Cloudflare.ZonesZone.Status?
        public var tenant: Cloudflare.ZonesZone.Tenant?
        public var tenantUnit: Cloudflare.TenantUnit?
        public var type: Cloudflare.ZonesZone.TypeValue?
        public var vanityNameServers: [Coder::Coder.Text<Domain::Domain>]?
        public var verificationKey: String?

        @inline(never)
        public init(
            account: Cloudflare.ZonesZone.Account,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            developmentMode: Double,
            id: String,
            meta: Cloudflare.ZonesZone.Meta,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            nameServers: [Coder::Coder.Text<Domain::Domain>],
            owner: Cloudflare.ZonesZone.Owner,
            plan: Cloudflare.ZonesZone.Plan,
            activatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cnameSuffix: String? = nil,
            originalDnshost: String? = nil,
            originalNameServers: [Coder::Coder.Text<Domain::Domain>]? = nil,
            originalRegistrar: String? = nil,
            paused: Bool? = nil,
            permissions: [String]? = nil,
            status: Cloudflare.ZonesZone.Status? = nil,
            tenant: Cloudflare.ZonesZone.Tenant? = nil,
            tenantUnit: Cloudflare.TenantUnit? = nil,
            type: Cloudflare.ZonesZone.TypeValue? = nil,
            vanityNameServers: [Coder::Coder.Text<Domain::Domain>]? = nil,
            verificationKey: String? = nil
        ) {
            self.account = account
            self.createdOn = createdOn
            self.developmentMode = developmentMode
            self.id = id
            self.meta = meta
            self.modifiedOn = modifiedOn
            self.name = name
            self.nameServers = nameServers
            self.owner = owner
            self.plan = plan
            self.activatedOn = activatedOn
            self.cnameSuffix = cnameSuffix
            self.originalDnshost = originalDnshost
            self.originalNameServers = originalNameServers
            self.originalRegistrar = originalRegistrar
            self.paused = paused
            self.permissions = permissions
            self.status = status
            self.tenant = tenant
            self.tenantUnit = tenantUnit
            self.type = type
            self.vanityNameServers = vanityNameServers
            self.verificationKey = verificationKey
        }
    }
}

extension Cloudflare.ZonesZone.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending": .pending
            case "active": .active
            case "moved": .moved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pending: "pending"
        case .active: "active"
        case .moved: "moved"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesZone.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "secondary": .secondary
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .secondary: "secondary"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.ZonesZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var cdnOnly: Bool?
        public var customCertificateQuota: Int64?
        public var dnsOnly: Bool?
        public var foundationDns: Bool?
        public var pageRuleQuota: Int64?
        public var phishingDetected: Bool?
        public var step: Int64?

        public init(
            cdnOnly: Bool? = nil,
            customCertificateQuota: Int64? = nil,
            dnsOnly: Bool? = nil,
            foundationDns: Bool? = nil,
            pageRuleQuota: Int64? = nil,
            phishingDetected: Bool? = nil,
            step: Int64? = nil
        ) {
            self.cdnOnly = cdnOnly
            self.customCertificateQuota = customCertificateQuota
            self.dnsOnly = dnsOnly
            self.foundationDns = foundationDns
            self.pageRuleQuota = pageRuleQuota
            self.phishingDetected = phishingDetected
            self.step = step
        }
    }
}

extension Cloudflare.ZonesZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.ZonesZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var canSubscribe: Bool?
        public var currency: String?
        public var externallyManaged: Bool?
        public var frequency: String?
        public var id: String?
        public var isSubscribed: Bool?
        public var legacyDiscount: Bool?
        public var legacyId: String?
        public var name: String?
        public var price: Double?

        public init(
            canSubscribe: Bool? = nil,
            currency: String? = nil,
            externallyManaged: Bool? = nil,
            frequency: String? = nil,
            id: String? = nil,
            isSubscribed: Bool? = nil,
            legacyDiscount: Bool? = nil,
            legacyId: String? = nil,
            name: String? = nil,
            price: Double? = nil
        ) {
            self.canSubscribe = canSubscribe
            self.currency = currency
            self.externallyManaged = externallyManaged
            self.frequency = frequency
            self.id = id
            self.isSubscribed = isSubscribed
            self.legacyDiscount = legacyDiscount
            self.legacyId = legacyId
            self.name = name
            self.price = price
        }
    }
}

extension Cloudflare.ZonesZone {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pending
        case active
        case moved
        case other(String)
    }
}

extension Cloudflare.ZonesZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tenant: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.ZonesZone {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case secondary
        case `internal`
        case other(String)
    }
}
