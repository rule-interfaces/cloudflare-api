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
    public struct R2DataCatalogTableCompactionConfig: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.R2DataCatalogTableCompactionConfig.State
        public var targetSizeMb: Cloudflare.R2DataCatalogTableCompactionConfig.TargetSizeMb
        public var nextEligibleAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nextEligibleReason: Cloudflare.R2DataCatalogTableCompactionConfig.NextEligibleReason?

        public init(
            state: Cloudflare.R2DataCatalogTableCompactionConfig.State,
            targetSizeMb: Cloudflare.R2DataCatalogTableCompactionConfig.TargetSizeMb,
            nextEligibleAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextEligibleReason: Cloudflare.R2DataCatalogTableCompactionConfig.NextEligibleReason? = nil
        ) {
            self.state = state
            self.targetSizeMb = targetSizeMb
            self.nextEligibleAt = nextEligibleAt
            self.nextEligibleReason = nextEligibleReason
        }
    }
}

extension Cloudflare.R2DataCatalogTableCompactionConfig.NextEligibleReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "held_after_user_error": .heldAfterUserError
            case "running": .running
            case "no_credential": .noCredential
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .heldAfterUserError: "held_after_user_error"
        case .running: "running"
        case .noCredential: "no_credential"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogTableCompactionConfig.State {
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

extension Cloudflare.R2DataCatalogTableCompactionConfig.TargetSizeMb {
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

extension Cloudflare.R2DataCatalogTableCompactionConfig {
    public enum NextEligibleReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case heldAfterUserError
        case running
        case noCredential
        case scheduled
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogTableCompactionConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogTableCompactionConfig {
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
    public struct R2DataCatalogTableSnapshotExpirationConfig: Hashable, Sendable, JSON.Coded {
        public var maxSnapshotAge: String
        public var minSnapshotsToKeep: Int64
        public var state: Cloudflare.R2DataCatalogTableSnapshotExpirationConfig.State
        public var nextEligibleAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nextEligibleReason: Cloudflare.R2DataCatalogTableSnapshotExpirationConfig.NextEligibleReason?

        public init(
            maxSnapshotAge: String,
            minSnapshotsToKeep: Int64,
            state: Cloudflare.R2DataCatalogTableSnapshotExpirationConfig.State,
            nextEligibleAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextEligibleReason: Cloudflare.R2DataCatalogTableSnapshotExpirationConfig.NextEligibleReason? = nil
        ) {
            self.maxSnapshotAge = maxSnapshotAge
            self.minSnapshotsToKeep = minSnapshotsToKeep
            self.state = state
            self.nextEligibleAt = nextEligibleAt
            self.nextEligibleReason = nextEligibleReason
        }
    }
}

extension Cloudflare.R2DataCatalogTableSnapshotExpirationConfig.NextEligibleReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "held_after_user_error": .heldAfterUserError
            case "running": .running
            case "no_credential": .noCredential
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .heldAfterUserError: "held_after_user_error"
        case .running: "running"
        case .noCredential: "no_credential"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogTableSnapshotExpirationConfig.State {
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

extension Cloudflare.R2DataCatalogTableSnapshotExpirationConfig {
    public enum NextEligibleReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case heldAfterUserError
        case running
        case noCredential
        case scheduled
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogTableSnapshotExpirationConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogTableIdentifier: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: [String]

        public init(name: String, namespace: [String]) {
            self.name = name
            self.namespace = namespace
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogNamespaceDetails: Hashable, Sendable, JSON.Coded {
        public var namespace: [String]
        public var namespaceUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            namespace: [String],
            namespaceUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.namespace = namespace
            self.namespaceUuid = namespaceUuid
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta2: Hashable, Sendable, JSON.Coded {
        @Named("finalUrl")
        public var finalUrl: String?
        public var headers: [String: String]?
        @Named("redirectChain")
        public var redirectChain: [Cloudflare.Meta2.RedirectChain]?
        public var status: Double?
        public var title: String?

        public init(finalUrl: String? = nil, headers: [String: String]? = nil, redirectChain: [Cloudflare.Meta2.RedirectChain]? = nil, status: Double? = nil, title: String? = nil) {
            self.finalUrl = finalUrl
            self.headers = headers
            self.redirectChain = redirectChain
            self.status = status
            self.title = title
        }
    }
}

extension Cloudflare.Meta2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectChain: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]
        public var status: Double
        public var url: String

        public init(headers: [String: String], status: Double, url: String) {
            self.headers = headers
            self.status = status
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Margin: Hashable, Sendable, JSON.Coded {
        public var bottom: Cloudflare.Margin.Bottom?
        public var left: Cloudflare.Margin.Left?
        public var right: Cloudflare.Margin.Right?
        public var top: Cloudflare.Margin.Top?

        public init(bottom: Cloudflare.Margin.Bottom? = nil, left: Cloudflare.Margin.Left? = nil, right: Cloudflare.Margin.Right? = nil, top: Cloudflare.Margin.Top? = nil) {
            self.bottom = bottom
            self.left = left
            self.right = right
            self.top = top
        }
    }
}

extension Cloudflare.Margin.Bottom {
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

extension Cloudflare.Margin.Left {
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

extension Cloudflare.Margin.Right {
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

extension Cloudflare.Margin.Top {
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

extension Cloudflare.Margin {
    public enum Bottom: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.Margin {
    public enum Left: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.Margin {
    public enum Right: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.Margin {
    public enum Top: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata4: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public var url: String
        @Named("lastModified")
        public var lastModified: String?
        @Named("og:description")
        public var ogDescription: String?
        @Named("og:image")
        public var ogImage: String?
        @Named("og:site_name")
        public var ogSiteName: String?
        @Named("og:title")
        public var ogTitle: String?
        @Named("og:type")
        public var ogType: String?
        public var title: String?

        public init(
            status: Double,
            url: String,
            lastModified: String? = nil,
            ogDescription: String? = nil,
            ogImage: String? = nil,
            ogSiteName: String? = nil,
            ogTitle: String? = nil,
            ogType: String? = nil,
            title: String? = nil
        ) {
            self.status = status
            self.url = url
            self.lastModified = lastModified
            self.ogDescription = ogDescription
            self.ogImage = ogImage
            self.ogSiteName = ogSiteName
            self.ogTitle = ogTitle
            self.ogType = ogType
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pdf: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String
        public var size: Int64

        public init(contentType: String, size: Int64) {
            self.contentType = contentType
            self.size = size
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta3: Hashable, Sendable, JSON.Coded {
        public var console: [Cloudflare.Meta3.Console]
        @Named("consoleTruncated")
        public var consoleTruncated: Bool

        public init(console: [Cloudflare.Meta3.Console], consoleTruncated: Bool) {
            self.console = console
            self.consoleTruncated = consoleTruncated
        }
    }
}

extension Cloudflare.Meta3.Console.Args.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Meta3.Console.Args {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.Meta3.Console.Args.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.Meta3.Console.Args.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Meta3.Console.Args {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.Meta3.Console.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "info": .info
            case "warn": .warn
            case "error": .error
            case "debug": .debug
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .debug: "debug"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Meta3.Console {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([Cloudflare.Meta3.Console.Args.List])
        case other(JSON)
    }
}

extension Cloudflare.Meta3.Console {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case info
        case warn
        case error
        case debug
        case other(String)
    }
}

extension Cloudflare.Meta3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Console: Hashable, Sendable, JSON.Coded {
        public var args: [Cloudflare.Meta3.Console.Args]
        public var level: Cloudflare.Meta3.Console.Level
        public var timestamp: Double

        public init(args: [Cloudflare.Meta3.Console.Args], level: Cloudflare.Meta3.Console.Level, timestamp: Double) {
            self.args = args
            self.level = level
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscInterconnectCreatePhysicalBody: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var type: String
        public var slotId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var speed: String?

        public init(account: String, type: String, slotId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, speed: String? = nil) {
            self.account = account
            self.type = type
            self.slotId = slotId
            self.speed = speed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscInterconnectCreateGcpPartnerBody: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var type: String
        public var bandwidth: Cloudflare.NscInterconnectCreateGcpPartnerBody.Bandwidth
        public var pairingKey: String

        public init(account: String, type: String, bandwidth: Cloudflare.NscInterconnectCreateGcpPartnerBody.Bandwidth, pairingKey: String) {
            self.account = account
            self.type = type
            self.bandwidth = bandwidth
            self.pairingKey = pairingKey
        }
    }
}

extension Cloudflare.NscInterconnectCreateGcpPartnerBody.Bandwidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "50M": ._50M
            case "100M": ._100M
            case "200M": ._200M
            case "300M": ._300M
            case "400M": ._400M
            case "500M": ._500M
            case "1G": ._1G
            case "2G": ._2G
            case "5G": ._5G
            case "10G": ._10G
            case "20G": ._20G
            case "50G": ._50G
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._50M: "50M"
        case ._100M: "100M"
        case ._200M: "200M"
        case ._300M: "300M"
        case ._400M: "400M"
        case ._500M: "500M"
        case ._1G: "1G"
        case ._2G: "2G"
        case ._5G: "5G"
        case ._10G: "10G"
        case ._20G: "20G"
        case ._50G: "50G"
        case .other(let value): value
        }
    }
}

extension Cloudflare.NscInterconnectCreateGcpPartnerBody {
    public enum Bandwidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _50M
        case _100M
        case _200M
        case _300M
        case _400M
        case _500M
        case _1G
        case _2G
        case _5G
        case _10G
        case _20G
        case _50G
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscInterconnectGcpPartnerBody: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var region: String
        public var virtualPortReservationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var speed: Cloudflare.NscInterconnectGcpPartnerBody.Speed?

        public init(name: String, type: String, region: String, virtualPortReservationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, speed: Cloudflare.NscInterconnectGcpPartnerBody.Speed? = nil) {
            self.name = name
            self.type = type
            self.region = region
            self.virtualPortReservationId = virtualPortReservationId
            self.speed = speed
        }
    }
}

extension Cloudflare.NscInterconnectGcpPartnerBody.Speed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "50M": ._50M
            case "100M": ._100M
            case "200M": ._200M
            case "300M": ._300M
            case "400M": ._400M
            case "500M": ._500M
            case "1G": ._1G
            case "2G": ._2G
            case "5G": ._5G
            case "10G": ._10G
            case "20G": ._20G
            case "50G": ._50G
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._50M: "50M"
        case ._100M: "100M"
        case ._200M: "200M"
        case ._300M: "300M"
        case ._400M: "400M"
        case ._500M: "500M"
        case ._1G: "1G"
        case ._2G: "2G"
        case ._5G: "5G"
        case ._10G: "10G"
        case ._20G: "20G"
        case ._50G: "50G"
        case .other(let value): value
        }
    }
}

extension Cloudflare.NscInterconnectGcpPartnerBody {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _50M
        case _100M
        case _200M
        case _300M
        case _400M
        case _500M
        case _1G
        case _2G
        case _5G
        case _10G
        case _20G
        case _50G
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscFacilityInfo: Hashable, Sendable, JSON.Coded {
        public var address: [String]
        public var name: String

        public init(address: [String], name: String) {
            self.address = address
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetRemediationJobFailure: Hashable, Sendable, JSON.Coded {
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var error: String

        public init(assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, error: String) {
            self.assetId = assetId
            self.error = error
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetActionType: Hashable, Sendable, JSON.Coded {
        public var actionType: String
        public var assetClass: String
        public var description: String
        public var displayName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(actionType: String, assetClass: String, description: String, displayName: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.actionType = actionType
            self.assetClass = assetClass
            self.description = description
            self.displayName = displayName
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetSchemaDetail: Hashable, Sendable, JSON.Coded {
        public var assetClass: String
        public var origin: Cloudflare.PostureAssetSchemaDetail.Origin
        public var schema: JSON
        public var contentSchema: JSON?
        public var displayName: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var version: Int64?

        public init(
            assetClass: String,
            origin: Cloudflare.PostureAssetSchemaDetail.Origin,
            schema: JSON,
            contentSchema: JSON? = nil,
            displayName: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            version: Int64? = nil
        ) {
            self.assetClass = assetClass
            self.origin = origin
            self.schema = schema
            self.contentSchema = contentSchema
            self.displayName = displayName
            self.id = id
            self.version = version
        }
    }
}

extension Cloudflare.PostureAssetSchemaDetail.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "cloudflare": .cloudflare
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .cloudflare: "cloudflare"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureAssetSchemaDetail {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case cloudflare
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureDLPProfileEntry: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.name = name
            self.profileId = profileId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureExportJob: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Cloudflare.PostureExportJob.Status
        public var type: Cloudflare.PostureExportJob.TypeValue
        public var userId: String
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var errors: String?
        public var fileName: String?
        public var filePath: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Cloudflare.PostureExportJob.Status,
            type: Cloudflare.PostureExportJob.TypeValue,
            userId: String,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            errors: String? = nil,
            fileName: String? = nil,
            filePath: String? = nil
        ) {
            self.id = id
            self.status = status
            self.type = type
            self.userId = userId
            self.downloadUrl = downloadUrl
            self.errors = errors
            self.fileName = fileName
            self.filePath = filePath
        }
    }
}

extension Cloudflare.PostureExportJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Success": .success
            case "Failure": .failure
            case "Rescheduled": .rescheduled
            case "In-Progress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .success: "Success"
        case .failure: "Failure"
        case .rescheduled: "Rescheduled"
        case .inProgress: "In-Progress"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureExportJob.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "finding": .finding
            case "findingInstance": .findingInstance
            case "content": .content
            case "remediationJob": .remediationJob
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finding: "finding"
        case .findingInstance: "findingInstance"
        case .content: "content"
        case .remediationJob: "remediationJob"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureExportJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failure
        case rescheduled
        case inProgress
        case other(String)
    }
}

extension Cloudflare.PostureExportJob {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finding
        case findingInstance
        case content
        case remediationJob
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationType: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var displayName: String
        public var findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var remediationType: String

        public init(description: String, displayName: String, findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, remediationType: String) {
            self.description = description
            self.displayName = displayName
            self.findingTypeId = findingTypeId
            self.id = id
            self.remediationType = remediationType
        }
    }
}
