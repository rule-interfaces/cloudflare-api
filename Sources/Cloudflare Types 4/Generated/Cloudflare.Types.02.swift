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
    public struct RankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: String?
        public var scoreThreshold: Double?

        public init(ranker: String? = nil, scoreThreshold: Double? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reranking2: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var model: String?

        public init(enabled: Bool? = nil, model: String? = nil) {
            self.enabled = enabled
            self.model = model
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result30: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.Result30.Status

        public init(status: Cloudflare.Result30.Status) {
            self.status = status
        }
    }
}

extension Cloudflare.Result30.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "absent": .absent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .absent: "absent"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result30 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case absent
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result31: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var offenseCount: Int64?

        public init(cidr: String? = nil, date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, offenseCount: Int64? = nil) {
            self.cidr = cidr
            self.date = date
            self.offenseCount = offenseCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result32: Hashable, Sendable, JSON.Coded {
        public var asn: Int64?

        public init(asn: Int64? = nil) {
            self.asn = asn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringMatches: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var maxEditDistance: Int64?

        public init(pattern: String, maxEditDistance: Int64? = nil) {
            self.pattern = pattern
            self.maxEditDistance = maxEditDistance
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormat2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var jsonSchema: JSON?

        public init(type: String, jsonSchema: JSON? = nil) {
            self.type = type
            self.jsonSchema = jsonSchema
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raw: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var source: String?
        public var tlp: String?

        public init(data: JSON? = nil, source: String? = nil, tlp: String? = nil) {
            self.data = data
            self.source = source
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedEvents2: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        @Named("eventId")
        public var eventId: String

        public init(datasetId: String, eventId: String) {
            self.datasetId = datasetId
            self.eventId = eventId
        }
    }
}

extension Cloudflare {
    public enum Tags2: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Cloudflare.Tags2.Object)
        case other(JSON)
    }
}

extension Cloudflare.Tags2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["value"]) { return .object(try Cloudflare.Tags2.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Cloudflare.Tags2.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Tags2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("categoryName")
        public var categoryName: String?

        public init(value: String, categoryName: String? = nil) {
            self.value = value
            self.categoryName = categoryName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raw2: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var source: String?
        public var tlp: String?

        public init(data: JSON? = nil, source: String? = nil, tlp: String? = nil) {
            self.data = data
            self.source = source
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    public enum Search: Hashable, Sendable, JSON.Coded {
        indirect case object(Cloudflare.Search.Object)
        indirect case object2(Cloudflare.Search.Object2)
        indirect case object3(Cloudflare.Search.Object3)
        indirect case killChain(Cloudflare.Search.KillChain)
        indirect case killChain2(Cloudflare.Search.KillChain2)
        indirect case hasChildren(Cloudflare.Search.HasChildren)
        indirect case hasChildren2(Cloudflare.Search.HasChildren2)
        case other(JSON)
    }
}

extension Cloudflare.Search.Object.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attacker": .attacker
            case "attackerCountry": .attackerCountry
            case "category": .category
            case "createdAt": .createdAt
            case "date": .date
            case "event": .event
            case "indicator": .indicator
            case "indicatorType": .indicatorType
            case "mitreAttack": .mitreAttack
            case "mitreCapec": .mitreCapec
            case "tags": .tags
            case "targetCountry": .targetCountry
            case "targetIndustry": .targetIndustry
            case "tlp": .tlp
            case "uuid": .uuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attacker: "attacker"
        case .attackerCountry: "attackerCountry"
        case .category: "category"
        case .createdAt: "createdAt"
        case .date: "date"
        case .event: "event"
        case .indicator: "indicator"
        case .indicatorType: "indicatorType"
        case .mitreAttack: "mitreAttack"
        case .mitreCapec: "mitreCapec"
        case .tags: "tags"
        case .targetCountry: "targetCountry"
        case .targetIndustry: "targetIndustry"
        case .tlp: "tlp"
        case .uuid: "uuid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.Object.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not": .not
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            case "like": .like
            case "contains": .contains
            case "startsWith": .startsWith
            case "endsWith": .endsWith
            case "find": .find
            case "notContains": .notContains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .not: "not"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .like: "like"
        case .contains: "contains"
        case .startsWith: "startsWith"
        case .endsWith: "endsWith"
        case .find: "find"
        case .notContains: "notContains"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.Object {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case date
        case event
        case indicator
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
        case other(String)
    }
}

extension Cloudflare.Search.Object {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case like
        case contains
        case startsWith
        case endsWith
        case find
        case notContains
        case other(String)
    }
}

extension Cloudflare.Search.Object2.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attacker": .attacker
            case "attackerCountry": .attackerCountry
            case "category": .category
            case "createdAt": .createdAt
            case "date": .date
            case "event": .event
            case "indicator": .indicator
            case "indicatorType": .indicatorType
            case "mitreAttack": .mitreAttack
            case "mitreCapec": .mitreCapec
            case "tags": .tags
            case "targetCountry": .targetCountry
            case "targetIndustry": .targetIndustry
            case "tlp": .tlp
            case "uuid": .uuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attacker: "attacker"
        case .attackerCountry: "attackerCountry"
        case .category: "category"
        case .createdAt: "createdAt"
        case .date: "date"
        case .event: "event"
        case .indicator: "indicator"
        case .indicatorType: "indicatorType"
        case .mitreAttack: "mitreAttack"
        case .mitreCapec: "mitreCapec"
        case .tags: "tags"
        case .targetCountry: "targetCountry"
        case .targetIndustry: "targetIndustry"
        case .tlp: "tlp"
        case .uuid: "uuid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.Object2.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "notIn": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "notIn"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.Object2 {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case date
        case event
        case indicator
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
        case other(String)
    }
}

extension Cloudflare.Search.Object2 {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}

extension Cloudflare.Search.Object3.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attacker": .attacker
            case "attackerCountry": .attackerCountry
            case "category": .category
            case "createdAt": .createdAt
            case "event": .event
            case "indicatorType": .indicatorType
            case "mitreAttack": .mitreAttack
            case "mitreCapec": .mitreCapec
            case "tags": .tags
            case "targetCountry": .targetCountry
            case "targetIndustry": .targetIndustry
            case "tlp": .tlp
            case "uuid": .uuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attacker: "attacker"
        case .attackerCountry: "attackerCountry"
        case .category: "category"
        case .createdAt: "createdAt"
        case .event: "event"
        case .indicatorType: "indicatorType"
        case .mitreAttack: "mitreAttack"
        case .mitreCapec: "mitreCapec"
        case .tags: "tags"
        case .targetCountry: "targetCountry"
        case .targetIndustry: "targetIndustry"
        case .tlp: "tlp"
        case .uuid: "uuid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.Object3.Op {
    public var description: String { rawValue }
}

extension Cloudflare.Search.Object3 {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case event
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
        case other(String)
    }
}

extension Cloudflare.Search.Object3 {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containsAny
    }
}

extension Cloudflare.Search.KillChain.Field {
    public var description: String { rawValue }
}

extension Cloudflare.Search.KillChain.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not": .not
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .not: "not"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.KillChain.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Search.KillChain {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case killChain
    }
}

extension Cloudflare.Search.KillChain {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension Cloudflare.Search.KillChain {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.Search.KillChain2.Field {
    public var description: String { rawValue }
}

extension Cloudflare.Search.KillChain2.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "notIn": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "notIn"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.KillChain2.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Search.KillChain2 {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case killChain
    }
}

extension Cloudflare.Search.KillChain2 {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}

extension Cloudflare.Search.KillChain2 {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.Search.HasChildren.Field {
    public var description: String { rawValue }
}

extension Cloudflare.Search.HasChildren.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not": .not
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .not: "not"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.HasChildren.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("true")].contains(json) { return .`true`(try String.coder.parse(json: json)) }
                if json.isString && [.string("false")].contains(json) { return .`false`(try String.coder.parse(json: json)) }
                if json.isString && [.string("1")].contains(json) { return ._1(try String.coder.parse(json: json)) }
                if json.isString && [.string("0")].contains(json) { return ._0(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number2(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .`true`(let value): try String.coder.json(value)
                case .`false`(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .number2(let value): try Double.coder.json(value)
                case ._1(let value): try String.coder.json(value)
                case ._0(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Search.HasChildren {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasChildren
    }
}

extension Cloudflare.Search.HasChildren {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension Cloudflare.Search.HasChildren {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case `true`(String)
        indirect case `false`(String)
        indirect case number(Double)
        indirect case number2(Double)
        indirect case _1(String)
        indirect case _0(String)
        case other(JSON)
    }
}

extension Cloudflare.Search.HasChildren2.Field {
    public var description: String { rawValue }
}

extension Cloudflare.Search.HasChildren2.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "notIn": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "notIn"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Search.HasChildren2.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("true")].contains(json) { return .`true`(try String.coder.parse(json: json)) }
                if json.isString && [.string("false")].contains(json) { return .`false`(try String.coder.parse(json: json)) }
                if json.isString && [.string("1")].contains(json) { return ._1(try String.coder.parse(json: json)) }
                if json.isString && [.string("0")].contains(json) { return ._0(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number2(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .`true`(let value): try String.coder.json(value)
                case .`false`(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .number2(let value): try Double.coder.json(value)
                case ._1(let value): try String.coder.json(value)
                case ._0(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Search.HasChildren2 {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasChildren
    }
}

extension Cloudflare.Search.HasChildren2 {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}

extension Cloudflare.Search.HasChildren2 {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case `true`(String)
        indirect case `false`(String)
        indirect case number(Double)
        indirect case number2(Double)
        indirect case _1(String)
        indirect case _0(String)
        case other(JSON)
    }
}

extension Cloudflare.Search {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("containsAny") { return .object3(try Cloudflare.Search.Object3.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("killChain") {
                    do throws(JSON.Error) {
                        return .killChain(try Cloudflare.Search.KillChain.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("killChain") { return .killChain2(try Cloudflare.Search.KillChain2.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("hasChildren") {
                    do throws(JSON.Error) {
                        return .hasChildren(try Cloudflare.Search.HasChildren.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("hasChildren") { return .hasChildren2(try Cloudflare.Search.HasChildren2.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .object(try Cloudflare.Search.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["field", "op", "value"]) { return .object2(try Cloudflare.Search.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Cloudflare.Search.Object.coder.json(value)
                case .object2(let value): try Cloudflare.Search.Object2.coder.json(value)
                case .object3(let value): try Cloudflare.Search.Object3.coder.json(value)
                case .killChain(let value): try Cloudflare.Search.KillChain.coder.json(value)
                case .killChain2(let value): try Cloudflare.Search.KillChain2.coder.json(value)
                case .hasChildren(let value): try Cloudflare.Search.HasChildren.coder.json(value)
                case .hasChildren2(let value): try Cloudflare.Search.HasChildren2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var field: Cloudflare.Search.Object.Field
        public var op: Cloudflare.Search.Object.Op
        public var value: String

        public init(field: Cloudflare.Search.Object.Field, op: Cloudflare.Search.Object.Op, value: String) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var field: Cloudflare.Search.Object2.Field
        public var op: Cloudflare.Search.Object2.Op
        public var value: [String]

        public init(field: Cloudflare.Search.Object2.Field, op: Cloudflare.Search.Object2.Op, value: [String]) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var field: Cloudflare.Search.Object3.Field
        public let op: Cloudflare.Search.Object3.Op
        public var value: [String]

        public init(field: Cloudflare.Search.Object3.Field, value: [String]) {
            self.field = field
            self.value = value
            self.op = .containsAny
        }

        private init(field: Cloudflare.Search.Object3.Field, op: Cloudflare.Search.Object3.Op, value: [String]) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KillChain: Hashable, Sendable, JSON.Coded {
        public let field: Cloudflare.Search.KillChain.Field
        public var op: Cloudflare.Search.KillChain.Op
        public var value: Cloudflare.Search.KillChain.Value

        public init(op: Cloudflare.Search.KillChain.Op, value: Cloudflare.Search.KillChain.Value) {
            self.op = op
            self.value = value
            self.field = .killChain
        }

        private init(field: Cloudflare.Search.KillChain.Field, op: Cloudflare.Search.KillChain.Op, value: Cloudflare.Search.KillChain.Value) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KillChain2: Hashable, Sendable, JSON.Coded {
        public let field: Cloudflare.Search.KillChain2.Field
        public var op: Cloudflare.Search.KillChain2.Op
        public var value: [Cloudflare.Search.KillChain2.Value]

        public init(op: Cloudflare.Search.KillChain2.Op, value: [Cloudflare.Search.KillChain2.Value]) {
            self.op = op
            self.value = value
            self.field = .killChain
        }

        private init(field: Cloudflare.Search.KillChain2.Field, op: Cloudflare.Search.KillChain2.Op, value: [Cloudflare.Search.KillChain2.Value]) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HasChildren: Hashable, Sendable, JSON.Coded {
        public let field: Cloudflare.Search.HasChildren.Field
        public var op: Cloudflare.Search.HasChildren.Op
        public var value: Cloudflare.Search.HasChildren.Value

        public init(op: Cloudflare.Search.HasChildren.Op, value: Cloudflare.Search.HasChildren.Value) {
            self.op = op
            self.value = value
            self.field = .hasChildren
        }

        private init(field: Cloudflare.Search.HasChildren.Field, op: Cloudflare.Search.HasChildren.Op, value: Cloudflare.Search.HasChildren.Value) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HasChildren2: Hashable, Sendable, JSON.Coded {
        public let field: Cloudflare.Search.HasChildren2.Field
        public var op: Cloudflare.Search.HasChildren2.Op
        public var value: [Cloudflare.Search.HasChildren2.Value]

        public init(op: Cloudflare.Search.HasChildren2.Op, value: [Cloudflare.Search.HasChildren2.Value]) {
            self.op = op
            self.value = value
            self.field = .hasChildren
        }

        private init(field: Cloudflare.Search.HasChildren2.Field, op: Cloudflare.Search.HasChildren2.Op, value: [Cloudflare.Search.HasChildren2.Value]) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Strings: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public let type: Cloudflare.Strings.TypeValue
        public var value: String
        public var matchType: Cloudflare.Strings.MatchType?
        public var modifiers: [Cloudflare.Strings.Modifiers]?

        public init(identifier: String, value: String, matchType: Cloudflare.Strings.MatchType? = nil, modifiers: [Cloudflare.Strings.Modifiers]? = nil) {
            self.identifier = identifier
            self.value = value
            self.matchType = matchType
            self.modifiers = modifiers
            self.type = .stringMatch
        }

        private init(identifier: String, type: Cloudflare.Strings.TypeValue, value: String, matchType: Cloudflare.Strings.MatchType?, modifiers: [Cloudflare.Strings.Modifiers]?) {
            self.identifier = identifier
            self.type = type
            self.value = value
            self.matchType = matchType
            self.modifiers = modifiers
        }
    }
}

extension Cloudflare.Strings.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "hex": .hex
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .hex: "hex"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Strings.Modifiers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nocase": .nocase
            case "wide": .wide
            case "ascii": .ascii
            case "fullword": .fullword
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nocase: "nocase"
        case .wide: "wide"
        case .ascii: "ascii"
        case .fullword: "fullword"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Strings.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Strings {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case hex
        case regex
        case other(String)
    }
}

extension Cloudflare.Strings {
    public enum Modifiers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nocase
        case wide
        case ascii
        case fullword
        case other(String)
    }
}

extension Cloudflare.Strings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringMatch = "string_match"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringMatches2: Hashable, Sendable, JSON.Coded {
        public var pattern: String

        public init(pattern: String) {
            self.pattern = pattern
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkippedUrls: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(url: String, urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.url = url
            self.urlId = urlId
        }
    }
}
