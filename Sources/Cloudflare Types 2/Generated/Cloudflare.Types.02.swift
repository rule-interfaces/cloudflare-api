public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    public struct GetEventListGetReply: Hashable, Sendable, JSON.Coded {
        public var attacker: String
        @Named("attackerCountry")
        public var attackerCountry: String
        @Named("attackerCountryAlpha3")
        public var attackerCountryAlpha3: String
        public var category: String
        @Named("datasetId")
        public var datasetId: String
        public var date: String
        public var event: String
        @Named("hasChildren")
        public var hasChildren: Bool
        public var indicator: String
        @Named("indicatorType")
        public var indicatorType: String
        @Named("indicatorTypeId")
        public var indicatorTypeId: Double
        @Named("killChain")
        public var killChain: Double
        @Named("mitreAttack")
        public var mitreAttack: [String]
        @Named("mitreCapec")
        public var mitreCapec: [String]
        @Named("numReferenced")
        public var numReferenced: Double
        @Named("numReferences")
        public var numReferences: Double
        @Named("rawId")
        public var rawId: String
        public var referenced: [String]
        @Named("referencedIds")
        public var referencedIds: [Double]
        public var references: [String]
        @Named("referencesIds")
        public var referencesIds: [Double]
        public var tags: [String]
        @Named("targetCountry")
        public var targetCountry: String
        @Named("targetCountryAlpha3")
        public var targetCountryAlpha3: String
        @Named("targetIndustry")
        public var targetIndustry: String
        public var tlp: String
        public var uuid: String
        public var insight: String?
        @Named("releasabilityId")
        public var releasabilityId: String?

        public init(
            attacker: String,
            attackerCountry: String,
            attackerCountryAlpha3: String,
            category: String,
            datasetId: String,
            date: String,
            event: String,
            hasChildren: Bool,
            indicator: String,
            indicatorType: String,
            indicatorTypeId: Double,
            killChain: Double,
            mitreAttack: [String],
            mitreCapec: [String],
            numReferenced: Double,
            numReferences: Double,
            rawId: String,
            referenced: [String],
            referencedIds: [Double],
            references: [String],
            referencesIds: [Double],
            tags: [String],
            targetCountry: String,
            targetCountryAlpha3: String,
            targetIndustry: String,
            tlp: String,
            uuid: String,
            insight: String? = nil,
            releasabilityId: String? = nil
        ) {
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.attackerCountryAlpha3 = attackerCountryAlpha3
            self.category = category
            self.datasetId = datasetId
            self.date = date
            self.event = event
            self.hasChildren = hasChildren
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.indicatorTypeId = indicatorTypeId
            self.killChain = killChain
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.numReferenced = numReferenced
            self.numReferences = numReferences
            self.rawId = rawId
            self.referenced = referenced
            self.referencedIds = referencedIds
            self.references = references
            self.referencesIds = referencesIds
            self.tags = tags
            self.targetCountry = targetCountry
            self.targetCountryAlpha3 = targetCountryAlpha3
            self.targetIndustry = targetIndustry
            self.tlp = tlp
            self.uuid = uuid
            self.insight = insight
            self.releasabilityId = releasabilityId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCategoryListReply: Hashable, Sendable, JSON.Coded {
        @Named("killChain")
        public var killChain: Double
        public var name: String
        public var uuid: String
        @Named("mitreAttack")
        public var mitreAttack: [String]?
        @Named("mitreCapec")
        public var mitreCapec: [String]?
        public var shortname: String?

        public init(killChain: Double, name: String, uuid: String, mitreAttack: [String]? = nil, mitreCapec: [String]? = nil, shortname: String? = nil) {
            self.killChain = killChain
            self.name = name
            self.uuid = uuid
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.shortname = shortname
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLegacyCategoryDeleteReply: Hashable, Sendable, JSON.Coded {
        public var uuid: String

        public init(uuid: String) {
            self.uuid = uuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteGroupDeleteReply: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var success: Bool?

        public init(message: String? = nil, success: Bool? = nil) {
            self.message = message
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGroupListReply: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var name: String
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uuid: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, description: String, name: String, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uuid: String) {
            self.createdAt = createdAt
            self.description = description
            self.name = name
            self.updatedAt = updatedAt
            self.uuid = uuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CloudforceOneEventsRelationshipEdge: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("datasetId")
        public var datasetId: String
        @Named("entityId")
        public var entityId: String
        @Named("entityType")
        public var entityType: Cloudflare.CloudforceOneEventsRelationshipEdge.EntityType
        @Named("relationshipUuid")
        public var relationshipUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: String
        @Named("updatedAt")
        public var updatedAt: String
        public var confidence: Int64?
        public var metadata: JSON?

        public init(
            createdAt: String,
            datasetId: String,
            entityId: String,
            entityType: Cloudflare.CloudforceOneEventsRelationshipEdge.EntityType,
            relationshipUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: String,
            updatedAt: String,
            confidence: Int64? = nil,
            metadata: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.datasetId = datasetId
            self.entityId = entityId
            self.entityType = entityType
            self.relationshipUuid = relationshipUuid
            self.type = type
            self.updatedAt = updatedAt
            self.confidence = confidence
            self.metadata = metadata
        }
    }
}

extension Cloudflare.CloudforceOneEventsRelationshipEdge.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "indicator": .indicator
            case "tag": .tag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .indicator: "indicator"
        case .tag: "tag"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsRelationshipEdge {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case indicator
        case tag
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIndicatorRelationshipDeleteReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.DeleteIndicatorRelationshipDeleteReply.Result?
        public var success: Bool?

        public init(result: Cloudflare.DeleteIndicatorRelationshipDeleteReply.Result? = nil, success: Bool? = nil) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.DeleteIndicatorRelationshipDeleteReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?

        public init(deleted: Bool? = nil) {
            self.deleted = deleted
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPermissionListReply: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("resourceType")
        public let resourceType: Cloudflare.GetPermissionListReply.ResourceType
        public var role: Cloudflare.GetPermissionListReply.Role
        @Named("subjectId")
        public var subjectId: String
        @Named("subjectType")
        public var subjectType: Cloudflare.GetPermissionListReply.SubjectType
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uuid: String
        @Named("resourceId")
        public var resourceId: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            role: Cloudflare.GetPermissionListReply.Role,
            subjectId: String,
            subjectType: Cloudflare.GetPermissionListReply.SubjectType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uuid: String,
            resourceId: String? = nil
        ) {
            self.createdAt = createdAt
            self.role = role
            self.subjectId = subjectId
            self.subjectType = subjectType
            self.updatedAt = updatedAt
            self.uuid = uuid
            self.resourceId = resourceId
            self.resourceType = .dataset
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resourceType: Cloudflare.GetPermissionListReply.ResourceType,
            role: Cloudflare.GetPermissionListReply.Role,
            subjectId: String,
            subjectType: Cloudflare.GetPermissionListReply.SubjectType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uuid: String,
            resourceId: String?
        ) {
            self.createdAt = createdAt
            self.resourceType = resourceType
            self.role = role
            self.subjectId = subjectId
            self.subjectType = subjectType
            self.updatedAt = updatedAt
            self.uuid = uuid
            self.resourceId = resourceId
        }
    }
}

extension Cloudflare.GetPermissionListReply.ResourceType {
    public var description: String { rawValue }
}

extension Cloudflare.GetPermissionListReply.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension Cloudflare.GetPermissionListReply.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Cloudflare.GetPermissionListReply {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}

extension Cloudflare.GetPermissionListReply {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(String)
    }
}

extension Cloudflare.GetPermissionListReply {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case group
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEventRawReadDSReply: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Double
        public var created: String
        public var data: String
        public var id: Double
        public var source: String
        public var tlp: String

        public init(accountId: Double, created: String, data: String, id: Double, source: String, tlp: String) {
            self.accountId = accountId
            self.created = created
            self.data = data
            self.id = id
            self.source = source
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var nullable: Bool
        public var type: String

        public init(description: String, nullable: Bool, type: String) {
            self.description = description
            self.nullable = nullable
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEventQueryListReply: Hashable, Sendable, JSON.Coded {
        public var accountId: Int64
        public var alertEnabled: Bool
        public var alertRollupEnabled: Bool
        public var createdAt: String
        public var id: Int64
        public var name: String
        public var queryJson: String
        public var ruleEnabled: Bool
        public var updatedAt: String
        public var userEmail: String
        public var customThreatFeedId: Int64?
        public var displayJson: String?
        public var ruleListId: String?
        public var ruleScope: String?

        public init(
            accountId: Int64,
            alertEnabled: Bool,
            alertRollupEnabled: Bool,
            createdAt: String,
            id: Int64,
            name: String,
            queryJson: String,
            ruleEnabled: Bool,
            updatedAt: String,
            userEmail: String,
            customThreatFeedId: Int64? = nil,
            displayJson: String? = nil,
            ruleListId: String? = nil,
            ruleScope: String? = nil
        ) {
            self.accountId = accountId
            self.alertEnabled = alertEnabled
            self.alertRollupEnabled = alertRollupEnabled
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.queryJson = queryJson
            self.ruleEnabled = ruleEnabled
            self.updatedAt = updatedAt
            self.userEmail = userEmail
            self.customThreatFeedId = customThreatFeedId
            self.displayJson = displayJson
            self.ruleListId = ruleListId
            self.ruleScope = ruleScope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsFieldDefinition: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var kind: Cloudflare.CloudforceOneEventsFieldDefinition.Kind
        @Named("allowedValues")
        public var allowedValues: [String]?
        public var annotations: Cloudflare.CloudforceOneEventsFieldDefinition.Annotations?
        public var deprecated: Bool?
        @Named("deprecatedValues")
        public var deprecatedValues: [String]?
        public var element: Cloudflare.Indirect<Cloudflare.CloudforceOneEventsFieldDefinition>?
        public var enforcement: Cloudflare.CloudforceOneEventsFieldDefinition.Enforcement?
        public var format: Cloudflare.CloudforceOneEventsFieldDefinition.Format?
        public var label: String?
        @Named("maxLength")
        public var maxLength: Int64?
        @Named("numberConstraint")
        public var numberConstraint: Cloudflare.CloudforceOneEventsFieldDefinition.NumberConstraint?
        public var properties: [String: Cloudflare.CloudforceOneEventsFieldDefinition]?
        public var required: Bool?

        public init(
            key: String,
            kind: Cloudflare.CloudforceOneEventsFieldDefinition.Kind,
            allowedValues: [String]? = nil,
            annotations: Cloudflare.CloudforceOneEventsFieldDefinition.Annotations? = nil,
            deprecated: Bool? = nil,
            deprecatedValues: [String]? = nil,
            element: Cloudflare.Indirect<Cloudflare.CloudforceOneEventsFieldDefinition>? = nil,
            enforcement: Cloudflare.CloudforceOneEventsFieldDefinition.Enforcement? = nil,
            format: Cloudflare.CloudforceOneEventsFieldDefinition.Format? = nil,
            label: String? = nil,
            maxLength: Int64? = nil,
            numberConstraint: Cloudflare.CloudforceOneEventsFieldDefinition.NumberConstraint? = nil,
            properties: [String: Cloudflare.CloudforceOneEventsFieldDefinition]? = nil,
            required: Bool? = nil
        ) {
            self.key = key
            self.kind = kind
            self.allowedValues = allowedValues
            self.annotations = annotations
            self.deprecated = deprecated
            self.deprecatedValues = deprecatedValues
            self.element = element
            self.enforcement = enforcement
            self.format = format
            self.label = label
            self.maxLength = maxLength
            self.numberConstraint = numberConstraint
            self.properties = properties
            self.required = required
        }
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition.Enforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "warn": .warn
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .warn: "warn"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "date": .date
            case "url": .url
            case "duration": .duration
            case "country": .country
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .date: "date"
        case .url: "url"
        case .duration: "duration"
        case .country: "country"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "enum": .`enum`
            case "date": .date
            case "array": .array
            case "object": .object
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .`enum`: "enum"
        case .date: "date"
        case .array: "array"
        case .object: "object"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        public var confidence: Bool?
        public var tlp: Bool?

        public init(confidence: Bool? = nil, tlp: Bool? = nil) {
            self.confidence = confidence
            self.tlp = tlp
        }
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warn
        case off
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case date
        case url
        case duration
        case country
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case `enum`
        case date
        case array
        case object
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsFieldDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberConstraint: Hashable, Sendable, JSON.Coded {
        public var integer: Bool?
        public var max: Double?
        public var min: Double?

        public init(integer: Bool? = nil, max: Double? = nil, min: Double? = nil) {
            self.integer = integer
            self.max = max
            self.min = min
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalReferences: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var description: String?

        public init(url: String, description: String? = nil) {
            self.url = url
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsRequestConstants: Hashable, Sendable, JSON.Coded {
        public var priority: [Cloudflare.CloudforceOneRequestsRequestConstants.Priority]?
        public var status: [Cloudflare.CloudforceOneRequestsRequestConstants.Status]?
        public var tlp: [Cloudflare.CloudforceOneRequestsRequestConstants.Tlp]?

        public init(
            priority: [Cloudflare.CloudforceOneRequestsRequestConstants.Priority]? = nil,
            status: [Cloudflare.CloudforceOneRequestsRequestConstants.Status]? = nil,
            tlp: [Cloudflare.CloudforceOneRequestsRequestConstants.Tlp]? = nil
        ) {
            self.priority = priority
            self.status = status
            self.tlp = tlp
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestConstants.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "routine": .routine
            case "high": .high
            case "urgent": .urgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .routine: "routine"
        case .high: "high"
        case .urgent: "urgent"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestConstants.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "accepted": .accepted
            case "reported": .reported
            case "approved": .approved
            case "completed": .completed
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .accepted: "accepted"
        case .reported: "reported"
        case .approved: "approved"
        case .completed: "completed"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestConstants.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "green": .green
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .green: "green"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestConstants {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routine
        case high
        case urgent
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRequestsRequestConstants {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case accepted
        case reported
        case approved
        case completed
        case declined
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRequestsRequestConstants {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsRequestItem: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var priority: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var request: String
        public var summary: String
        public var tlp: Cloudflare.CloudforceOneRequestsRequestItem.Tlp
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var messageTokens: Int64?
        public var readableId: String?
        public var status: Cloudflare.CloudforceOneRequestsRequestItem.Status?
        public var tokens: Int64?

        public init(
            content: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            priority: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            request: String,
            summary: String,
            tlp: Cloudflare.CloudforceOneRequestsRequestItem.Tlp,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            messageTokens: Int64? = nil,
            readableId: String? = nil,
            status: Cloudflare.CloudforceOneRequestsRequestItem.Status? = nil,
            tokens: Int64? = nil
        ) {
            self.content = content
            self.created = created
            self.id = id
            self.priority = priority
            self.request = request
            self.summary = summary
            self.tlp = tlp
            self.updated = updated
            self.completed = completed
            self.messageTokens = messageTokens
            self.readableId = readableId
            self.status = status
            self.tokens = tokens
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "accepted": .accepted
            case "reported": .reported
            case "approved": .approved
            case "completed": .completed
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .accepted: "accepted"
        case .reported: "reported"
        case .approved: "approved"
        case .completed: "completed"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestItem.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "green": .green
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .green: "green"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case accepted
        case reported
        case approved
        case completed
        case declined
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRequestsRequestItem {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsPriorityItem: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var labels: [String]
        public var priority: Int64
        public var requirement: String
        public var tlp: Cloudflare.CloudforceOneRequestsPriorityItem.Tlp
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            labels: [String],
            priority: Int64,
            requirement: String,
            tlp: Cloudflare.CloudforceOneRequestsPriorityItem.Tlp,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.created = created
            self.id = id
            self.labels = labels
            self.priority = priority
            self.requirement = requirement
            self.tlp = tlp
            self.updated = updated
        }
    }
}

extension Cloudflare.CloudforceOneRequestsPriorityItem.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "green": .green
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .green: "green"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsPriorityItem {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsQuota: Hashable, Sendable, JSON.Coded {
        public var anniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var quarterAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var quota: Int64?
        public var remaining: Int64?

        public init(
            anniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            quarterAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            quota: Int64? = nil,
            remaining: Int64? = nil
        ) {
            self.anniversaryDate = anniversaryDate
            self.quarterAnniversaryDate = quarterAnniversaryDate
            self.quota = quota
            self.remaining = remaining
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsRequestAssetItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var fileType: String?

        public init(id: Int64, name: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, description: String? = nil, fileType: String? = nil) {
            self.id = id
            self.name = name
            self.created = created
            self.description = description
            self.fileType = fileType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsRequestMessageItem: Hashable, Sendable, JSON.Coded {
        public var author: String
        public var content: String
        public var id: Int64
        public var isFollowOnRequest: Bool
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            author: String,
            content: String,
            id: Int64,
            isFollowOnRequest: Bool,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.author = author
            self.content = content
            self.id = id
            self.isFollowOnRequest = isFollowOnRequest
            self.updated = updated
            self.created = created
        }
    }
}
