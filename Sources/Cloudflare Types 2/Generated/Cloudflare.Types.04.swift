public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirTopic: Hashable, Sendable, JSON.Coded {
        public var actorTypes: [Cloudflare.CloudforceOneEventsPirTopic.ActorTypes]
        public var coverageNotes: [Cloudflare.CloudforceOneEventsPirTopic.CoverageNotes]
        public var eventRules: [Cloudflare.CloudforceOneEventsPirTopic.EventRules]
        public var family: String
        public var filterRevision: Int64
        public var intentRevision: Int64
        public var motivations: [Cloudflare.CloudforceOneEventsPirTopic.Motivations]
        public var presentationRevision: Int64
        public var profileContext: [Cloudflare.CloudforceOneEventsPirTopic.ProfileContext]
        public var questionTemplate: String
        public var recommendedEventSource: Cloudflare.CloudforceOneEventsPirTopic.RecommendedEventSource
        public var recommendedSectors: [Cloudflare.CloudforceOneEventsPirTopic.RecommendedSectors]
        public var relevanceCriteria: [Cloudflare.CloudforceOneEventsPirTopic.RelevanceCriteria]
        public var suggestedActors: [Cloudflare.CloudforceOneEventsPirTopic.SuggestedActors]
        public var title: String
        public var topicId: String

        public init(
            actorTypes: [Cloudflare.CloudforceOneEventsPirTopic.ActorTypes],
            coverageNotes: [Cloudflare.CloudforceOneEventsPirTopic.CoverageNotes],
            eventRules: [Cloudflare.CloudforceOneEventsPirTopic.EventRules],
            family: String,
            filterRevision: Int64,
            intentRevision: Int64,
            motivations: [Cloudflare.CloudforceOneEventsPirTopic.Motivations],
            presentationRevision: Int64,
            profileContext: [Cloudflare.CloudforceOneEventsPirTopic.ProfileContext],
            questionTemplate: String,
            recommendedEventSource: Cloudflare.CloudforceOneEventsPirTopic.RecommendedEventSource,
            recommendedSectors: [Cloudflare.CloudforceOneEventsPirTopic.RecommendedSectors],
            relevanceCriteria: [Cloudflare.CloudforceOneEventsPirTopic.RelevanceCriteria],
            suggestedActors: [Cloudflare.CloudforceOneEventsPirTopic.SuggestedActors],
            title: String,
            topicId: String
        ) {
            self.actorTypes = actorTypes
            self.coverageNotes = coverageNotes
            self.eventRules = eventRules
            self.family = family
            self.filterRevision = filterRevision
            self.intentRevision = intentRevision
            self.motivations = motivations
            self.presentationRevision = presentationRevision
            self.profileContext = profileContext
            self.questionTemplate = questionTemplate
            self.recommendedEventSource = recommendedEventSource
            self.recommendedSectors = recommendedSectors
            self.relevanceCriteria = relevanceCriteria
            self.suggestedActors = suggestedActors
            self.title = title
            self.topicId = topicId
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.ActorTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nation-state": .nationState
            case "crime-syndicate": .crimeSyndicate
            case "criminal": .criminal
            case "activist": .activist
            case "hacker": .hacker
            case "insider-disgruntled": .insiderDisgruntled
            case "insider-accidental": .insiderAccidental
            case "spy": .spy
            case "terrorist": .terrorist
            case "competitor": .competitor
            case "sensationalist": .sensationalist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nationState: "nation-state"
        case .crimeSyndicate: "crime-syndicate"
        case .criminal: "criminal"
        case .activist: "activist"
        case .hacker: "hacker"
        case .insiderDisgruntled: "insider-disgruntled"
        case .insiderAccidental: "insider-accidental"
        case .spy: "spy"
        case .terrorist: "terrorist"
        case .competitor: "competitor"
        case .sensationalist: "sensationalist"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.CoverageNotes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "articles": .articles
            case "events": .events
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .articles: "articles"
        case .events: "events"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.CoverageNotes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case articles
        case events
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.Motivations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "personal-gain": .personalGain
            case "organizational-gain": .organizationalGain
            case "ideology": .ideology
            case "dominance": .dominance
            case "notoriety": .notoriety
            case "coercion": .coercion
            case "revenge": .revenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .personalGain: "personal-gain"
        case .organizationalGain: "organizational-gain"
        case .ideology: "ideology"
        case .dominance: "dominance"
        case .notoriety: "notoriety"
        case .coercion: "coercion"
        case .revenge: "revenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.ProfileContext {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "technologies": .technologies
            case "key_suppliers": .keySuppliers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .technologies: "technologies"
        case .keySuppliers: "key_suppliers"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.RecommendedEventSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "analytics": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operational: "operational"
        case .analytics: "analytics"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.RecommendedSectors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aerospace": .aerospace
            case "agriculture": .agriculture
            case "automotive": .automotive
            case "chemical": .chemical
            case "commercial": .commercial
            case "communications": .communications
            case "construction": .construction
            case "defense": .defense
            case "education": .education
            case "energy": .energy
            case "entertainment": .entertainment
            case "financial-services": .financialServices
            case "government-local": .governmentLocal
            case "government-national": .governmentNational
            case "government-public-services": .governmentPublicServices
            case "government-regional": .governmentRegional
            case "healthcare": .healthcare
            case "hospitality-leisure": .hospitalityLeisure
            case "infrastructure": .infrastructure
            case "insurance": .insurance
            case "manufacturing": .manufacturing
            case "mining": .mining
            case "non-profit": .nonProfit
            case "pharmaceuticals": .pharmaceuticals
            case "professional-services": .professionalServices
            case "retail": .retail
            case "technology": .technology
            case "telecommunications": .telecommunications
            case "transportation": .transportation
            case "utilities": .utilities
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aerospace: "aerospace"
        case .agriculture: "agriculture"
        case .automotive: "automotive"
        case .chemical: "chemical"
        case .commercial: "commercial"
        case .communications: "communications"
        case .construction: "construction"
        case .defense: "defense"
        case .education: "education"
        case .energy: "energy"
        case .entertainment: "entertainment"
        case .financialServices: "financial-services"
        case .governmentLocal: "government-local"
        case .governmentNational: "government-national"
        case .governmentPublicServices: "government-public-services"
        case .governmentRegional: "government-regional"
        case .healthcare: "healthcare"
        case .hospitalityLeisure: "hospitality-leisure"
        case .infrastructure: "infrastructure"
        case .insurance: "insurance"
        case .manufacturing: "manufacturing"
        case .mining: "mining"
        case .nonProfit: "non-profit"
        case .pharmaceuticals: "pharmaceuticals"
        case .professionalServices: "professional-services"
        case .retail: "retail"
        case .technology: "technology"
        case .telecommunications: "telecommunications"
        case .transportation: "transportation"
        case .utilities: "utilities"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.RelevanceCriteria.Band {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "highly": .highly
            case "somewhat": .somewhat
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .highly: "highly"
        case .somewhat: "somewhat"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic.RelevanceCriteria {
    public enum Band: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case highly
        case somewhat
        case not
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    public enum ActorTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nationState
        case crimeSyndicate
        case criminal
        case activist
        case hacker
        case insiderDisgruntled
        case insiderAccidental
        case spy
        case terrorist
        case competitor
        case sensationalist
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoverageNotes: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var source: Cloudflare.CloudforceOneEventsPirTopic.CoverageNotes.Source

        public init(message: String, source: Cloudflare.CloudforceOneEventsPirTopic.CoverageNotes.Source) {
            self.message = message
            self.source = source
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventRules: Hashable, Sendable, JSON.Coded {
        public var explanation: String
        public var id: String

        public init(explanation: String, id: String) {
            self.explanation = explanation
            self.id = id
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    public enum Motivations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personalGain
        case organizationalGain
        case ideology
        case dominance
        case notoriety
        case coercion
        case revenge
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    public enum ProfileContext: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case technologies
        case keySuppliers
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    public enum RecommendedEventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case analytics
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    public enum RecommendedSectors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aerospace
        case agriculture
        case automotive
        case chemical
        case commercial
        case communications
        case construction
        case defense
        case education
        case energy
        case entertainment
        case financialServices
        case governmentLocal
        case governmentNational
        case governmentPublicServices
        case governmentRegional
        case healthcare
        case hospitalityLeisure
        case infrastructure
        case insurance
        case manufacturing
        case mining
        case nonProfit
        case pharmaceuticals
        case professionalServices
        case retail
        case technology
        case telecommunications
        case transportation
        case utilities
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelevanceCriteria: Hashable, Sendable, JSON.Coded {
        public var band: Cloudflare.CloudforceOneEventsPirTopic.RelevanceCriteria.Band
        public var defaultSelected: Bool
        public var id: String
        public var text: String

        public init(band: Cloudflare.CloudforceOneEventsPirTopic.RelevanceCriteria.Band, defaultSelected: Bool, id: String, text: String) {
            self.band = band
            self.defaultSelected = defaultSelected
            self.id = id
            self.text = text
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirTopic {
    @Coded(keys: .snake)
    public struct SuggestedActors: Hashable, Sendable, JSON.Coded {
        public var defaultSelected: Bool
        public var id: String
        public var name: String
        public var alias: String?

        public init(defaultSelected: Bool, id: String, name: String, alias: String? = nil) {
            self.defaultSelected = defaultSelected
            self.id = id
            self.name = name
            self.alias = alias
        }
    }
}

extension Cloudflare {
    public enum DatasetScope: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Cloudflare.DatasetScope.Default)
        indirect case datasets(Cloudflare.DatasetScope.Datasets)
        case other(JSON)
    }
}

extension Cloudflare.DatasetScope.Default.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DatasetScope.Default {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Cloudflare.DatasetScope.Datasets.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DatasetScope.Datasets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}

extension Cloudflare.DatasetScope {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("datasets") { return .datasets(try Cloudflare.DatasetScope.Datasets.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("default") { return .`default`(try Cloudflare.DatasetScope.Default.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Cloudflare.DatasetScope.Default.coder.json(value)
                case .datasets(let value): try Cloudflare.DatasetScope.Datasets.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DatasetScope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Default: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.DatasetScope.Default.TypeValue

        public init() {
            self.type = .`default`
        }

        private init(type: Cloudflare.DatasetScope.Default.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.DatasetScope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        public var datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public let type: Cloudflare.DatasetScope.Datasets.TypeValue

        public init(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.datasetIds = datasetIds
            self.type = .datasets
        }

        private init(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], type: Cloudflare.DatasetScope.Datasets.TypeValue) {
            self.datasetIds = datasetIds
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclusions: Hashable, Sendable, JSON.Coded {
        public var actors: [String]
        public var attackerCountries: [String]
        public var categories: [String]
        public var cves: [String]
        public var keywords: [String]
        public var targetCountries: [String]
        public var targetIndustries: [String]
        public var techniques: [String]

        public init(
            actors: [String],
            attackerCountries: [String],
            categories: [String],
            cves: [String],
            keywords: [String],
            targetCountries: [String],
            targetIndustries: [String],
            techniques: [String]
        ) {
            self.actors = actors
            self.attackerCountries = attackerCountries
            self.categories = categories
            self.cves = cves
            self.keywords = keywords
            self.targetCountries = targetCountries
            self.targetIndustries = targetIndustries
            self.techniques = techniques
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAt: Hashable, Sendable, JSON.Coded {
        public var nullable: Bool
        public var type: String

        public init(nullable: Bool, type: String) {
            self.nullable = nullable
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counts: Hashable, Sendable, JSON.Coded {
        public var failed: Int64
        public var notRecorded: Int64
        public var pending: Int64
        public var running: Int64
        public var skipped: Int64
        public var succeeded: Int64
        public var total: Int64

        public init(failed: Int64, notRecorded: Int64, pending: Int64, running: Int64, skipped: Int64, succeeded: Int64, total: Int64) {
            self.failed = failed
            self.notRecorded = notRecorded
            self.pending = pending
            self.running = running
            self.skipped = skipped
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Feeds: Hashable, Sendable, JSON.Coded {
        public var articles: Cloudflare.Feeds.Articles
        public var createdAt: String
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var issues: [Cloudflare.Feeds.Issues]
        public var poll: Cloudflare.Feeds.Poll
        public var pollIntervalS: Int64
        public var sourceType: String
        public var status: String
        public var taggingEnabled: Bool
        public var updatedAt: String
        public var url: String
        public var categoryId: String?
        public var categoryName: String?
        public var curatedFeedId: String?
        public var displayName: String?
        public var lastPolledAt: String?
        public var subscribedAt: String?
        public var title: String?

        public init(
            articles: Cloudflare.Feeds.Articles,
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            issues: [Cloudflare.Feeds.Issues],
            poll: Cloudflare.Feeds.Poll,
            pollIntervalS: Int64,
            sourceType: String,
            status: String,
            taggingEnabled: Bool,
            updatedAt: String,
            url: String,
            categoryId: String? = nil,
            categoryName: String? = nil,
            curatedFeedId: String? = nil,
            displayName: String? = nil,
            lastPolledAt: String? = nil,
            subscribedAt: String? = nil,
            title: String? = nil
        ) {
            self.articles = articles
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.issues = issues
            self.poll = poll
            self.pollIntervalS = pollIntervalS
            self.sourceType = sourceType
            self.status = status
            self.taggingEnabled = taggingEnabled
            self.updatedAt = updatedAt
            self.url = url
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.curatedFeedId = curatedFeedId
            self.displayName = displayName
            self.lastPolledAt = lastPolledAt
            self.subscribedAt = subscribedAt
            self.title = title
        }
    }
}

extension Cloudflare.Feeds {
    @Coded(keys: .snake)
    public struct Articles: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var lastFetchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(total: Int64, lastFetchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.total = total
            self.lastFetchedAt = lastFetchedAt
        }
    }
}

extension Cloudflare.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare.Feeds {
    @Coded(keys: .snake)
    public struct Poll: Hashable, Sendable, JSON.Coded {
        public var consecutiveFailures: Int64
        public var lastSuccessAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(consecutiveFailures: Int64, lastSuccessAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.consecutiveFailures = consecutiveFailures
            self.lastSuccessAt = lastSuccessAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsDomainACLEntry: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.CwsDomainACLEntry.Action
        public var domain: String

        public init(action: Cloudflare.CwsDomainACLEntry.Action, domain: String) {
            self.action = action
            self.domain = domain
        }
    }
}

extension Cloudflare.CwsDomainACLEntry.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CwsDomainACLEntry {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsPolicySetPolicyInput: Hashable, Sendable, JSON.Coded {
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var enforce: Bool?

        public init(policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, enforce: Bool? = nil) {
            self.policyId = policyId
            self.enforce = enforce
        }
    }
}

extension Cloudflare {
    public enum CwsJSONValue: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Cloudflare.CwsJSONValue])
        indirect case list([Cloudflare.CwsJSONValue])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.CwsJSONValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.CwsJSONValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsTenantNodeBody: Hashable, Sendable, JSON.Coded {
        public var nativeId: String
        public var nodeKind: String
        public var name: String?
        public var parent: String?

        public init(nativeId: String, nodeKind: String, name: String? = nil, parent: String? = nil) {
            self.nativeId = nativeId
            self.nodeKind = nodeKind
            self.name = name
            self.parent = parent
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsTenantNodeBatchDelete: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsTenantNodeBatchUpdate: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String?
        public var parent: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String? = nil, parent: String? = nil) {
            self.id = id
            self.name = name
            self.parent = parent
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1TimeTravelRestoreResponse: Hashable, Sendable, JSON.Coded {
        public var bookmark: String?
        public var message: String?
        public var previousBookmark: String?

        public init(bookmark: String? = nil, message: String? = nil, previousBookmark: String? = nil) {
            self.bookmark = bookmark
            self.message = message
            self.previousBookmark = previousBookmark
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1DatabaseResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var jurisdiction: Cloudflare.D1DatabaseResponse.Jurisdiction?
        public var name: String?
        public var numTables: Double?
        public var recommendationCount: Int64?
        public var uuid: String?
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            jurisdiction: Cloudflare.D1DatabaseResponse.Jurisdiction? = nil,
            name: String? = nil,
            numTables: Double? = nil,
            recommendationCount: Int64? = nil,
            uuid: String? = nil,
            version: String? = nil
        ) {
            self.createdAt = createdAt
            self.fileSize = fileSize
            self.jurisdiction = jurisdiction
            self.name = name
            self.numTables = numTables
            self.recommendationCount = recommendationCount
            self.uuid = uuid
            self.version = version
        }
    }
}

extension Cloudflare.D1DatabaseResponse.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1DatabaseResponse {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1ReadReplicationDetailsForRequest: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.D1ReadReplicationDetailsForRequest.Mode

        public init(mode: Cloudflare.D1ReadReplicationDetailsForRequest.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.D1ReadReplicationDetailsForRequest.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1ReadReplicationDetailsForRequest {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1QueryMeta: Hashable, Sendable, JSON.Coded {
        public var changedDb: Bool?
        public var changes: Double?
        public var duration: Double?
        public var lastRowId: Double?
        public var rowsRead: Double?
        public var rowsWritten: Double?
        public var servedByColo: String?
        public var servedByPrimary: Bool?
        public var servedByRegion: Cloudflare.D1QueryMeta.ServedByRegion?
        public var sizeAfter: Double?
        public var timings: Cloudflare.D1QueryMeta.Timings?

        public init(
            changedDb: Bool? = nil,
            changes: Double? = nil,
            duration: Double? = nil,
            lastRowId: Double? = nil,
            rowsRead: Double? = nil,
            rowsWritten: Double? = nil,
            servedByColo: String? = nil,
            servedByPrimary: Bool? = nil,
            servedByRegion: Cloudflare.D1QueryMeta.ServedByRegion? = nil,
            sizeAfter: Double? = nil,
            timings: Cloudflare.D1QueryMeta.Timings? = nil
        ) {
            self.changedDb = changedDb
            self.changes = changes
            self.duration = duration
            self.lastRowId = lastRowId
            self.rowsRead = rowsRead
            self.rowsWritten = rowsWritten
            self.servedByColo = servedByColo
            self.servedByPrimary = servedByPrimary
            self.servedByRegion = servedByRegion
            self.sizeAfter = sizeAfter
            self.timings = timings
        }
    }
}

extension Cloudflare.D1QueryMeta.ServedByRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEUR": .weur
            case "EEUR": .eeur
            case "APAC": .apac
            case "OC": .oc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weur: "WEUR"
        case .eeur: "EEUR"
        case .apac: "APAC"
        case .oc: "OC"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1QueryMeta {
    public enum ServedByRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weur
        case eeur
        case apac
        case oc
        case other(String)
    }
}

extension Cloudflare.D1QueryMeta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timings: Hashable, Sendable, JSON.Coded {
        public var sqlDurationMs: Double?

        public init(sqlDurationMs: Double? = nil) {
            self.sqlDurationMs = sqlDurationMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1InsightsDatabaseUsage: Hashable, Sendable, JSON.Coded {
        public var databaseId: String?
        public var databaseName: String?
        public var queries: Int64?
        public var rowsRead: Int64?
        public var rowsWritten: Int64?

        public init(databaseId: String? = nil, databaseName: String? = nil, queries: Int64? = nil, rowsRead: Int64? = nil, rowsWritten: Int64? = nil) {
            self.databaseId = databaseId
            self.databaseName = databaseName
            self.queries = queries
            self.rowsRead = rowsRead
            self.rowsWritten = rowsWritten
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1InsightsQueryUsage: Hashable, Sendable, JSON.Coded {
        public var avgDurationMs: Double?
        public var databaseId: String?
        public var executions: Int64?
        public var query: String?
        public var rowsRead: Int64?
        public var rowsReturned: Int64?
        public var rowsWritten: Int64?
        public var totalDurationMs: Double?

        public init(
            avgDurationMs: Double? = nil,
            databaseId: String? = nil,
            executions: Int64? = nil,
            query: String? = nil,
            rowsRead: Int64? = nil,
            rowsReturned: Int64? = nil,
            rowsWritten: Int64? = nil,
            totalDurationMs: Double? = nil
        ) {
            self.avgDurationMs = avgDurationMs
            self.databaseId = databaseId
            self.executions = executions
            self.query = query
            self.rowsRead = rowsRead
            self.rowsReturned = rowsReturned
            self.rowsWritten = rowsWritten
            self.totalDurationMs = totalDurationMs
        }
    }
}
