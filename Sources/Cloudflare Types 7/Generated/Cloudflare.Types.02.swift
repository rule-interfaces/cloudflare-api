public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataset: Hashable, Sendable, JSON.Coded {
        public var columns: [Cloudflare.DlpDatasetColumn]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var encodingVersion: Int32
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var numCells: Int64
        public var secret: Bool
        public var status: Cloudflare.DlpDataset.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uploads: [Cloudflare.DlpDatasetUpload]
        public var caseSensitive: Bool?
        public var description: String?

        public init(
            columns: [Cloudflare.DlpDatasetColumn],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            encodingVersion: Int32,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            numCells: Int64,
            secret: Bool,
            status: Cloudflare.DlpDataset.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uploads: [Cloudflare.DlpDatasetUpload],
            caseSensitive: Bool? = nil,
            description: String? = nil
        ) {
            self.columns = columns
            self.createdAt = createdAt
            self.encodingVersion = encodingVersion
            self.id = id
            self.name = name
            self.numCells = numCells
            self.secret = secret
            self.status = status
            self.updatedAt = updatedAt
            self.uploads = uploads
            self.caseSensitive = caseSensitive
            self.description = description
        }
    }
}

extension Cloudflare.DlpDataset.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "empty": .empty
            case "uploading": .uploading
            case "pending": .pending
            case "processing": .processing
            case "failed": .failed
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "empty"
        case .uploading: "uploading"
        case .pending: "pending"
        case .processing: "processing"
        case .failed: "failed"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpDataset {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case uploading
        case pending
        case processing
        case failed
        case complete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpAddinAccountMapping: Hashable, Sendable, JSON.Coded {
        public var addinIdentifierToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var authRequirements: Cloudflare.DlpAddinAuth

        public init(addinIdentifierToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, authRequirements: Cloudflare.DlpAddinAuth) {
            self.addinIdentifierToken = addinIdentifierToken
            self.authRequirements = authRequirements
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpEmailRuleCondition: Hashable, Sendable, JSON.Coded {
        public var `operator`: Cloudflare.DlpEmailRuleCondition.Operator
        public var selector: Cloudflare.DlpEmailRuleCondition.Selector
        public var value: Cloudflare.DlpEmailRuleValue

        public init(operator: Cloudflare.DlpEmailRuleCondition.Operator, selector: Cloudflare.DlpEmailRuleCondition.Selector, value: Cloudflare.DlpEmailRuleValue) {
            self.`operator` = `operator`
            self.selector = selector
            self.value = value
        }
    }
}

extension Cloudflare.DlpEmailRuleCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InList": .inList
            case "NotInList": .notInList
            case "MatchRegex": .matchRegex
            case "NotMatchRegex": .notMatchRegex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inList: "InList"
        case .notInList: "NotInList"
        case .matchRegex: "MatchRegex"
        case .notMatchRegex: "NotMatchRegex"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpEmailRuleCondition.Selector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Recipients": .recipients
            case "Sender": .sender
            case "DLPProfiles": .dlpProfiles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recipients: "Recipients"
        case .sender: "Sender"
        case .dlpProfiles: "DLPProfiles"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpEmailRuleCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inList
        case notInList
        case matchRegex
        case notMatchRegex
        case other(String)
    }
}

extension Cloudflare.DlpEmailRuleCondition {
    public enum Selector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recipients
        case sender
        case dlpProfiles
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpCustomEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var pattern: Cloudflare.DlpPattern
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            pattern: Cloudflare.DlpPattern,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.pattern = pattern
            self.updatedAt = updatedAt
            self.description = description
            self.profileId = profileId
            self.validatorIds = validatorIds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpPredefinedEntry: Hashable, Sendable, JSON.Coded {
        public var confidence: Cloudflare.DlpEntryConfidence
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var deprecated: Bool?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var variant: Cloudflare.DlpPredefinedEntryVariant?

        public init(
            confidence: Cloudflare.DlpEntryConfidence,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            deprecated: Bool? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            variant: Cloudflare.DlpPredefinedEntryVariant? = nil
        ) {
            self.confidence = confidence
            self.enabled = enabled
            self.id = id
            self.name = name
            self.deprecated = deprecated
            self.profileId = profileId
            self.variant = variant
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpEntryWithUploadStatus: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var type: Cloudflare.DlpEntryWithUploadStatus.TypeValue
        public var uploadStatus: Cloudflare.DlpEntryWithUploadStatus.UploadStatus?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var pattern: Cloudflare.DlpPattern?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var confidence: Cloudflare.DlpEntryConfidence?
        public var deprecated: Bool?
        public var variant: Cloudflare.DlpPredefinedEntryVariant?
        public var caseSensitive: Bool?
        public var secret: Bool?
        public var wordList: [String]?

        public init(
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            type: Cloudflare.DlpEntryWithUploadStatus.TypeValue,
            uploadStatus: Cloudflare.DlpEntryWithUploadStatus.UploadStatus? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            pattern: Cloudflare.DlpPattern? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            confidence: Cloudflare.DlpEntryConfidence? = nil,
            deprecated: Bool? = nil,
            variant: Cloudflare.DlpPredefinedEntryVariant? = nil,
            caseSensitive: Bool? = nil,
            secret: Bool? = nil,
            wordList: [String]? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.name = name
            self.type = type
            self.uploadStatus = uploadStatus
            self.createdAt = createdAt
            self.description = description
            self.pattern = pattern
            self.profileId = profileId
            self.updatedAt = updatedAt
            self.validatorIds = validatorIds
            self.confidence = confidence
            self.deprecated = deprecated
            self.variant = variant
            self.caseSensitive = caseSensitive
            self.secret = secret
            self.wordList = wordList
        }
    }
}

extension Cloudflare.DlpEntryWithUploadStatus.UploadStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "empty": .empty
            case "uploading": .uploading
            case "pending": .pending
            case "processing": .processing
            case "failed": .failed
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "empty"
        case .uploading: "uploading"
        case .pending: "pending"
        case .processing: "processing"
        case .failed: "failed"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpEntryWithUploadStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "custom_prompt_topic": .customPromptTopic
            case "predefined": .predefined
            case "integration": .integration
            case "exact_data": .exactData
            case "document_fingerprint": .documentFingerprint
            case "word_list": .wordList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .customPromptTopic: "custom_prompt_topic"
        case .predefined: "predefined"
        case .integration: "integration"
        case .exactData: "exact_data"
        case .documentFingerprint: "document_fingerprint"
        case .wordList: "word_list"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpEntryWithUploadStatus {
    public enum UploadStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case uploading
        case pending
        case processing
        case failed
        case complete
        case other(String)
    }
}

extension Cloudflare.DlpEntryWithUploadStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case customPromptTopic
        case predefined
        case integration
        case exactData
        case documentFingerprint
        case wordList
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpEntryWithSharedProfiles: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var type: Cloudflare.DlpEntryWithSharedProfiles.TypeValue
        public var profiles: [Cloudflare.DlpEntryProfile]
        public var uploadStatus: Cloudflare.DlpEntryWithSharedProfiles.UploadStatus?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var pattern: Cloudflare.DlpPattern?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var confidence: Cloudflare.DlpEntryConfidence?
        public var deprecated: Bool?
        public var variant: Cloudflare.DlpPredefinedEntryVariant?
        public var caseSensitive: Bool?
        public var secret: Bool?
        public var wordList: [String]?

        public init(
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            type: Cloudflare.DlpEntryWithSharedProfiles.TypeValue,
            profiles: [Cloudflare.DlpEntryProfile],
            uploadStatus: Cloudflare.DlpEntryWithSharedProfiles.UploadStatus? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            pattern: Cloudflare.DlpPattern? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            confidence: Cloudflare.DlpEntryConfidence? = nil,
            deprecated: Bool? = nil,
            variant: Cloudflare.DlpPredefinedEntryVariant? = nil,
            caseSensitive: Bool? = nil,
            secret: Bool? = nil,
            wordList: [String]? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.name = name
            self.type = type
            self.profiles = profiles
            self.uploadStatus = uploadStatus
            self.createdAt = createdAt
            self.description = description
            self.pattern = pattern
            self.profileId = profileId
            self.updatedAt = updatedAt
            self.validatorIds = validatorIds
            self.confidence = confidence
            self.deprecated = deprecated
            self.variant = variant
            self.caseSensitive = caseSensitive
            self.secret = secret
            self.wordList = wordList
        }
    }
}

extension Cloudflare.DlpEntryWithSharedProfiles.UploadStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "empty": .empty
            case "uploading": .uploading
            case "pending": .pending
            case "processing": .processing
            case "failed": .failed
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "empty"
        case .uploading: "uploading"
        case .pending: "pending"
        case .processing: "processing"
        case .failed: "failed"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpEntryWithSharedProfiles.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "custom_prompt_topic": .customPromptTopic
            case "predefined": .predefined
            case "integration": .integration
            case "exact_data": .exactData
            case "document_fingerprint": .documentFingerprint
            case "word_list": .wordList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .customPromptTopic: "custom_prompt_topic"
        case .predefined: "predefined"
        case .integration: "integration"
        case .exactData: "exact_data"
        case .documentFingerprint: "document_fingerprint"
        case .wordList: "word_list"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpEntryWithSharedProfiles {
    public enum UploadStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case uploading
        case pending
        case processing
        case failed
        case complete
        case other(String)
    }
}

extension Cloudflare.DlpEntryWithSharedProfiles {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case customPromptTopic
        case predefined
        case integration
        case exactData
        case documentFingerprint
        case wordList
        case other(String)
    }
}

extension Cloudflare {
    public enum DlpEntry: Hashable, Sendable, JSON.Coded {
        indirect case customEntry(Cloudflare.DlpEntry.CustomEntry)
        indirect case customPromptTopicEntry(Cloudflare.DlpEntry.CustomPromptTopicEntry)
        indirect case predefinedEntry(Cloudflare.DlpEntry.PredefinedEntry)
        indirect case integrationEntry(Cloudflare.DlpEntry.IntegrationEntry)
        indirect case exactDataEntry(Cloudflare.DlpEntry.ExactDataEntry)
        indirect case documentFingerprintEntry(Cloudflare.DlpEntry.DocumentFingerprintEntry)
        indirect case wordListEntry(Cloudflare.DlpEntry.WordListEntry)
        case other(JSON)
    }
}

extension Cloudflare.DlpEntry.CustomEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.CustomEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Cloudflare.DlpEntry.CustomPromptTopicEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.CustomPromptTopicEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customPromptTopic = "custom_prompt_topic"
    }
}

extension Cloudflare.DlpEntry.PredefinedEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.PredefinedEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predefined
    }
}

extension Cloudflare.DlpEntry.IntegrationEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.IntegrationEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Cloudflare.DlpEntry.ExactDataEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.ExactDataEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exactData = "exact_data"
    }
}

extension Cloudflare.DlpEntry.DocumentFingerprintEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.DocumentFingerprintEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case documentFingerprint = "document_fingerprint"
    }
}

extension Cloudflare.DlpEntry.WordListEntry.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEntry.WordListEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wordList = "word_list"
    }
}

extension Cloudflare.DlpEntry {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exact_data") { return .exactDataEntry(try Cloudflare.DlpEntry.ExactDataEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customEntry(try Cloudflare.DlpEntry.CustomEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("word_list") { return .wordListEntry(try Cloudflare.DlpEntry.WordListEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_prompt_topic") { return .customPromptTopicEntry(try Cloudflare.DlpEntry.CustomPromptTopicEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .integrationEntry(try Cloudflare.DlpEntry.IntegrationEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("document_fingerprint") { return .documentFingerprintEntry(try Cloudflare.DlpEntry.DocumentFingerprintEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("predefined") { return .predefinedEntry(try Cloudflare.DlpEntry.PredefinedEntry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customEntry(let value): try Cloudflare.DlpEntry.CustomEntry.coder.json(value)
                case .customPromptTopicEntry(let value): try Cloudflare.DlpEntry.CustomPromptTopicEntry.coder.json(value)
                case .predefinedEntry(let value): try Cloudflare.DlpEntry.PredefinedEntry.coder.json(value)
                case .integrationEntry(let value): try Cloudflare.DlpEntry.IntegrationEntry.coder.json(value)
                case .exactDataEntry(let value): try Cloudflare.DlpEntry.ExactDataEntry.coder.json(value)
                case .documentFingerprintEntry(let value): try Cloudflare.DlpEntry.DocumentFingerprintEntry.coder.json(value)
                case .wordListEntry(let value): try Cloudflare.DlpEntry.WordListEntry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var pattern: Cloudflare.DlpPattern
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpEntry.CustomEntry.TypeValue
        public var description: String?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            pattern: Cloudflare.DlpPattern,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.pattern = pattern
            self.updatedAt = updatedAt
            self.description = description
            self.profileId = profileId
            self.validatorIds = validatorIds
            self.type = .custom
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            pattern: Cloudflare.DlpPattern,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpEntry.CustomEntry.TypeValue,
            description: String?,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.pattern = pattern
            self.updatedAt = updatedAt
            self.type = type
            self.description = description
            self.profileId = profileId
            self.validatorIds = validatorIds
        }
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPromptTopicEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpEntry.CustomPromptTopicEntry.TypeValue
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
            self.type = .customPromptTopic
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpEntry.CustomPromptTopicEntry.TypeValue,
            description: String?
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.type = type
            self.description = description
        }
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredefinedEntry: Hashable, Sendable, JSON.Coded {
        public var confidence: Cloudflare.DlpEntryConfidence
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public let type: Cloudflare.DlpEntry.PredefinedEntry.TypeValue
        public var deprecated: Bool?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var variant: Cloudflare.DlpPredefinedEntryVariant?

        public init(
            confidence: Cloudflare.DlpEntryConfidence,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            deprecated: Bool? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            variant: Cloudflare.DlpPredefinedEntryVariant? = nil
        ) {
            self.confidence = confidence
            self.enabled = enabled
            self.id = id
            self.name = name
            self.deprecated = deprecated
            self.profileId = profileId
            self.variant = variant
            self.type = .predefined
        }

        private init(
            confidence: Cloudflare.DlpEntryConfidence,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            type: Cloudflare.DlpEntry.PredefinedEntry.TypeValue,
            deprecated: Bool?,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            variant: Cloudflare.DlpPredefinedEntryVariant?
        ) {
            self.confidence = confidence
            self.enabled = enabled
            self.id = id
            self.name = name
            self.type = type
            self.deprecated = deprecated
            self.profileId = profileId
            self.variant = variant
        }
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpEntry.IntegrationEntry.TypeValue
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.profileId = profileId
            self.type = .integration
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpEntry.IntegrationEntry.TypeValue,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.type = type
            self.profileId = profileId
        }
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExactDataEntry: Hashable, Sendable, JSON.Coded {
        public var caseSensitive: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var secret: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpEntry.ExactDataEntry.TypeValue
        public var description: String?

        public init(
            caseSensitive: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            secret: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.caseSensitive = caseSensitive
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.secret = secret
            self.updatedAt = updatedAt
            self.description = description
            self.type = .exactData
        }

        private init(
            caseSensitive: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            secret: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpEntry.ExactDataEntry.TypeValue,
            description: String?
        ) {
            self.caseSensitive = caseSensitive
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.secret = secret
            self.updatedAt = updatedAt
            self.type = type
            self.description = description
        }
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentFingerprintEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpEntry.DocumentFingerprintEntry.TypeValue
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
            self.type = .documentFingerprint
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpEntry.DocumentFingerprintEntry.TypeValue,
            description: String?
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.type = type
            self.description = description
        }
    }
}

extension Cloudflare.DlpEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WordListEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var wordList: [String]
        public let type: Cloudflare.DlpEntry.WordListEntry.TypeValue
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            wordList: [String],
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.wordList = wordList
            self.profileId = profileId
            self.type = .wordList
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            wordList: [String],
            type: Cloudflare.DlpEntry.WordListEntry.TypeValue,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.wordList = wordList
            self.type = type
            self.profileId = profileId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpContextAwareness: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var skip: Cloudflare.DlpSkipConfig

        public init(enabled: Bool, skip: Cloudflare.DlpSkipConfig) {
            self.enabled = enabled
            self.skip = skip
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityGroupTemplate: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var levels: [Cloudflare.DlpSensitivityLevelTemplate]
        public var name: String

        public init(description: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, levels: [Cloudflare.DlpSensitivityLevelTemplate], name: String) {
            self.description = description
            self.id = id
            self.levels = levels
            self.name = name
        }
    }
}
