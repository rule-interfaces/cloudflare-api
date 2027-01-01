public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirSelections: Hashable, Sendable, JSON.Coded {
        public var actorNotes: String?
        public var actorTypes: Cloudflare.CloudforceOneEventsPirSelections.ActorTypes?
        public var actors: Cloudflare.CloudforceOneEventsPirSelections.Actors?
        public var attributedCountries: [String]?
        public var countries: Cloudflare.CloudforceOneEventsPirSelections.Countries?
        public var cves: [String]?
        public var excludedActors: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var keySuppliers: Cloudflare.KeySuppliers?
        public var malwareTools: [String]?
        public var motivations: Cloudflare.CloudforceOneEventsPirSelections.Motivations?
        public var peers: Cloudflare.KeySuppliers?
        public var sectors: Cloudflare.CloudforceOneEventsPirSelections.Sectors?
        public var targets: Cloudflare.CloudforceOneEventsPirSelections.Targets?
        public var techniqueIds: [String]?
        public var technologies: Cloudflare.CloudforceOneEventsPirSelections.Technologies?

        public init(
            actorNotes: String? = nil,
            actorTypes: Cloudflare.CloudforceOneEventsPirSelections.ActorTypes? = nil,
            actors: Cloudflare.CloudforceOneEventsPirSelections.Actors? = nil,
            attributedCountries: [String]? = nil,
            countries: Cloudflare.CloudforceOneEventsPirSelections.Countries? = nil,
            cves: [String]? = nil,
            excludedActors: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            keySuppliers: Cloudflare.KeySuppliers? = nil,
            malwareTools: [String]? = nil,
            motivations: Cloudflare.CloudforceOneEventsPirSelections.Motivations? = nil,
            peers: Cloudflare.KeySuppliers? = nil,
            sectors: Cloudflare.CloudforceOneEventsPirSelections.Sectors? = nil,
            targets: Cloudflare.CloudforceOneEventsPirSelections.Targets? = nil,
            techniqueIds: [String]? = nil,
            technologies: Cloudflare.CloudforceOneEventsPirSelections.Technologies? = nil
        ) {
            self.actorNotes = actorNotes
            self.actorTypes = actorTypes
            self.actors = actors
            self.attributedCountries = attributedCountries
            self.countries = countries
            self.cves = cves
            self.excludedActors = excludedActors
            self.keySuppliers = keySuppliers
            self.malwareTools = malwareTools
            self.motivations = motivations
            self.peers = peers
            self.sectors = sectors
            self.targets = targets
            self.techniqueIds = techniqueIds
            self.technologies = technologies
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Value {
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

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.ActorTypes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Mode
        public var value: [Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Value]

        public init(value: [Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Value]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Mode, value: [Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace.Value]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Countries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace.Mode
        public var value: [String]

        public init(value: [String]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace.Mode, value: [String]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Value {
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

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Motivations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Mode
        public var value: [Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Value]

        public init(value: [Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Value]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Mode, value: [Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace.Value]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Value {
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

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Sectors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Mode
        public var value: [Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Value]

        public init(value: [Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Value]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Mode, value: [Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace.Value]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "customers": .customers
            case "employees": .employees
            case "executives": .executives
            case "partners": .partners
            case "events": .events
            case "products-infrastructure": .productsInfrastructure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .customers: "customers"
        case .employees: "employees"
        case .executives: "executives"
        case .partners: "partners"
        case .events: "events"
        case .productsInfrastructure: "products-infrastructure"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case customers
        case employees
        case executives
        case partners
        case events
        case productsInfrastructure
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Mode
        public var value: [Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Value]

        public init(value: [Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Value]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Mode, value: [Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace.Value]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections.Technologies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace.Mode
        public var value: [String]

        public init(value: [String]) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace.Mode, value: [String]) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    public enum ActorTypes: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirSelections.ActorTypes.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actors: Hashable, Sendable, JSON.Coded {
        public var add: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var remove: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(add: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, remove: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    public enum Countries: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirSelections.Countries.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirSelections.Countries.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    public enum Motivations: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirSelections.Motivations.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirSelections.Motivations.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    public enum Sectors: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirSelections.Sectors.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirSelections.Sectors.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    public enum Targets: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirSelections.Targets.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirSelections.Targets.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirSelections {
    public enum Technologies: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirSelections.Technologies.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirSelections.Technologies.Replace)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectApplication: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var createdAt: String
        public var durableObjects: Cloudflare.CcDurableObjectsConfigurationNamespaceId
        public var id: String
        public var name: String
        public let schedulingPolicy: Cloudflare.CcDurableObjectApplication.SchedulingPolicy
        public var updatedAt: String
        public var activeRolloutId: String?
        public var configuration: Cloudflare.CcDurableObjectApplicationConfiguration?
        public var constraints: Cloudflare.CcDurableObjectApplicationConstraints?
        public var health: Cloudflare.CcDurableObjectApplicationHealth?
        public var observability: Cloudflare.CcDurableObjectApplicationObservability?
        public var version: Int64?

        public init(
            accountId: String,
            createdAt: String,
            durableObjects: Cloudflare.CcDurableObjectsConfigurationNamespaceId,
            id: String,
            name: String,
            updatedAt: String,
            activeRolloutId: String? = nil,
            configuration: Cloudflare.CcDurableObjectApplicationConfiguration? = nil,
            constraints: Cloudflare.CcDurableObjectApplicationConstraints? = nil,
            health: Cloudflare.CcDurableObjectApplicationHealth? = nil,
            observability: Cloudflare.CcDurableObjectApplicationObservability? = nil,
            version: Int64? = nil
        ) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.durableObjects = durableObjects
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.activeRolloutId = activeRolloutId
            self.configuration = configuration
            self.constraints = constraints
            self.health = health
            self.observability = observability
            self.version = version
            self.schedulingPolicy = .durableObject
        }

        private init(
            accountId: String,
            createdAt: String,
            durableObjects: Cloudflare.CcDurableObjectsConfigurationNamespaceId,
            id: String,
            name: String,
            schedulingPolicy: Cloudflare.CcDurableObjectApplication.SchedulingPolicy,
            updatedAt: String,
            activeRolloutId: String?,
            configuration: Cloudflare.CcDurableObjectApplicationConfiguration?,
            constraints: Cloudflare.CcDurableObjectApplicationConstraints?,
            health: Cloudflare.CcDurableObjectApplicationHealth?,
            observability: Cloudflare.CcDurableObjectApplicationObservability?,
            version: Int64?
        ) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.durableObjects = durableObjects
            self.id = id
            self.name = name
            self.schedulingPolicy = schedulingPolicy
            self.updatedAt = updatedAt
            self.activeRolloutId = activeRolloutId
            self.configuration = configuration
            self.constraints = constraints
            self.health = health
            self.observability = observability
            self.version = version
        }
    }
}

extension Cloudflare.CcDurableObjectApplication.SchedulingPolicy {
    public var description: String { rawValue }
}

extension Cloudflare.CcDurableObjectApplication {
    public enum SchedulingPolicy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable_object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersCreateDurableObjectApplicationRequest: Hashable, Sendable, JSON.Coded {
        public var durableObjects: Cloudflare.CcDurableObjectsConfiguration
        public var name: String
        public let schedulingPolicy: Cloudflare.CcContainersCreateDurableObjectApplicationRequest.SchedulingPolicy
        public var configuration: Cloudflare.CcDurableObjectApplicationConfiguration?
        public var constraints: Cloudflare.CcDurableObjectApplicationConstraints?
        public var observability: Cloudflare.CcDurableObjectApplicationObservability?

        public init(
            durableObjects: Cloudflare.CcDurableObjectsConfiguration,
            name: String,
            configuration: Cloudflare.CcDurableObjectApplicationConfiguration? = nil,
            constraints: Cloudflare.CcDurableObjectApplicationConstraints? = nil,
            observability: Cloudflare.CcDurableObjectApplicationObservability? = nil
        ) {
            self.durableObjects = durableObjects
            self.name = name
            self.configuration = configuration
            self.constraints = constraints
            self.observability = observability
            self.schedulingPolicy = .durableObject
        }

        private init(
            durableObjects: Cloudflare.CcDurableObjectsConfiguration,
            name: String,
            schedulingPolicy: Cloudflare.CcContainersCreateDurableObjectApplicationRequest.SchedulingPolicy,
            configuration: Cloudflare.CcDurableObjectApplicationConfiguration?,
            constraints: Cloudflare.CcDurableObjectApplicationConstraints?,
            observability: Cloudflare.CcDurableObjectApplicationObservability?
        ) {
            self.durableObjects = durableObjects
            self.name = name
            self.schedulingPolicy = schedulingPolicy
            self.configuration = configuration
            self.constraints = constraints
            self.observability = observability
        }
    }
}

extension Cloudflare.CcContainersCreateDurableObjectApplicationRequest.SchedulingPolicy {
    public var description: String { rawValue }
}

extension Cloudflare.CcContainersCreateDurableObjectApplicationRequest {
    public enum SchedulingPolicy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable_object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationHealth: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CcApplicationHealthError]
        public var instances: Cloudflare.CcApplicationHealthInstances
        public var summary: Cloudflare.CcApplicationHealth.Summary?

        public init(errors: [Cloudflare.CcApplicationHealthError], instances: Cloudflare.CcApplicationHealthInstances, summary: Cloudflare.CcApplicationHealth.Summary? = nil) {
            self.errors = errors
            self.instances = instances
            self.summary = summary
        }
    }
}

extension Cloudflare.CcApplicationHealth.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "healthy": .healthy
            case "degraded": .degraded
            case "unhealthy": .unhealthy
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthy: "healthy"
        case .degraded: "degraded"
        case .unhealthy: "unhealthy"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcApplicationHealth {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case degraded
        case unhealthy
        case pending
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsResponseMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var details: Cloudflare.CwsErrorDetails?
        public var source: Cloudflare.CwsMessageSource?

        public init(code: Int64, message: String, details: Cloudflare.CwsErrorDetails? = nil, source: Cloudflare.CwsMessageSource? = nil) {
            self.code = code
            self.message = message
            self.details = details
            self.source = source
        }
    }
}
