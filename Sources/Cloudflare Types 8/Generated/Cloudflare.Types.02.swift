public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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
    public struct Result21: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var publicEndpointId: String?
        public var publicEndpointParams: Cloudflare.Result21.PublicEndpointParams?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            publicEndpointId: String? = nil,
            publicEndpointParams: Cloudflare.Result21.PublicEndpointParams? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.description = description
            self.publicEndpointId = publicEndpointId
            self.publicEndpointParams = publicEndpointParams
        }
    }
}

extension Cloudflare.Result21 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEndpointParams: Hashable, Sendable, JSON.Coded {
        public var authorizedHosts: [String]?
        public var chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2?
        public var customDomains: [String]?
        public var defaultDomainEnabled: Bool?
        public var enabled: Bool?
        public var instancesAllowed: [String]?
        public var mcp: Cloudflare.Mcp?
        public var rateLimit: Cloudflare.RateLimit?
        public var searchEndpoint: Cloudflare.ChatCompletionsEndpoint2?

        public init(
            authorizedHosts: [String]? = nil,
            chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil,
            customDomains: [String]? = nil,
            defaultDomainEnabled: Bool? = nil,
            enabled: Bool? = nil,
            instancesAllowed: [String]? = nil,
            mcp: Cloudflare.Mcp? = nil,
            rateLimit: Cloudflare.RateLimit? = nil,
            searchEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil
        ) {
            self.authorizedHosts = authorizedHosts
            self.chatCompletionsEndpoint = chatCompletionsEndpoint
            self.customDomains = customDomains
            self.defaultDomainEnabled = defaultDomainEnabled
            self.enabled = enabled
            self.instancesAllowed = instancesAllowed
            self.mcp = mcp
            self.rateLimit = rateLimit
            self.searchEndpoint = searchEndpoint
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters2: Hashable, Sendable, JSON.Coded {
        public var properties: [String: Cloudflare.Properties2]
        public var type: String
        public var required: [String]?

        public init(properties: [String: Cloudflare.Properties2], type: String, required: [String]? = nil) {
            self.properties = properties
            self.type = type
            self.required = required
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result28: Hashable, Sendable, JSON.Coded {
        public var author: Cloudflare.Author
        @Named("authoredAt")
        public var authoredAt: Int64
        @Named("committedAt")
        public var committedAt: Int64
        public var committer: Cloudflare.Author
        public var hash: String
        public var message: String
        public var parents: [String]
        @Named("treeHash")
        public var treeHash: String

        public init(author: Cloudflare.Author, authoredAt: Int64, committedAt: Int64, committer: Cloudflare.Author, hash: String, message: String, parents: [String], treeHash: String) {
            self.author = author
            self.authoredAt = authoredAt
            self.committedAt = committedAt
            self.committer = committer
            self.hash = hash
            self.message = message
            self.parents = parents
            self.treeHash = treeHash
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalogMaintenanceConfig: Hashable, Sendable, JSON.Coded {
        public var compaction: Cloudflare.R2DataCatalogCatalogCompactionConfig?
        public var interval: String?
        public var snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationConfig?

        public init(compaction: Cloudflare.R2DataCatalogCatalogCompactionConfig? = nil, interval: String? = nil, snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationConfig? = nil) {
            self.compaction = compaction
            self.interval = interval
            self.snapshotExpiration = snapshotExpiration
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogTableMaintenanceConfig: Hashable, Sendable, JSON.Coded {
        public var compaction: Cloudflare.R2DataCatalogTableCompactionConfig?
        public var interval: String?
        public var snapshotExpiration: Cloudflare.R2DataCatalogTableSnapshotExpirationConfig?

        public init(compaction: Cloudflare.R2DataCatalogTableCompactionConfig? = nil, interval: String? = nil, snapshotExpiration: Cloudflare.R2DataCatalogTableSnapshotExpirationConfig? = nil) {
            self.compaction = compaction
            self.interval = interval
            self.snapshotExpiration = snapshotExpiration
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogGetTableResponse: Hashable, Sendable, JSON.Coded {
        public var identifier: Cloudflare.R2DataCatalogTableIdentifier
        public var metadata: JSON
        public var returnedSnapshots: Int64
        public var tableUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var totalSnapshots: Int64
        public var metadataLocation: String?

        public init(
            identifier: Cloudflare.R2DataCatalogTableIdentifier,
            metadata: JSON,
            returnedSnapshots: Int64,
            tableUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            totalSnapshots: Int64,
            metadataLocation: String? = nil
        ) {
            self.identifier = identifier
            self.metadata = metadata
            self.returnedSnapshots = returnedSnapshots
            self.tableUuid = tableUuid
            self.totalSnapshots = totalSnapshots
            self.metadataLocation = metadataLocation
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogNamespaceListResponse: Hashable, Sendable, JSON.Coded {
        public var namespaces: [[String]]
        public var details: [Cloudflare.R2DataCatalogNamespaceDetails]?
        public var namespaceUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var nextPageToken: String?

        public init(
            namespaces: [[String]],
            details: [Cloudflare.R2DataCatalogNamespaceDetails]? = nil,
            namespaceUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            nextPageToken: String? = nil
        ) {
            self.namespaces = namespaces
            self.details = details
            self.namespaceUuids = namespaceUuids
            self.nextPageToken = nextPageToken
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalog: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var status: Cloudflare.R2DataCatalogCatalog.Status
        public var catalogUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var credentialStatus: Cloudflare.R2DataCatalogCatalog.CredentialStatus?
        public var jurisdiction: Cloudflare.R2DataCatalogCatalog.Jurisdiction?
        public var maintenanceConfig: Cloudflare.R2DataCatalogCatalog.MaintenanceConfig?

        public init(
            bucket: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            status: Cloudflare.R2DataCatalogCatalog.Status,
            catalogUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            credentialStatus: Cloudflare.R2DataCatalogCatalog.CredentialStatus? = nil,
            jurisdiction: Cloudflare.R2DataCatalogCatalog.Jurisdiction? = nil,
            maintenanceConfig: Cloudflare.R2DataCatalogCatalog.MaintenanceConfig? = nil
        ) {
            self.bucket = bucket
            self.id = id
            self.name = name
            self.status = status
            self.catalogUri = catalogUri
            self.credentialStatus = credentialStatus
            self.jurisdiction = jurisdiction
            self.maintenanceConfig = maintenanceConfig
        }
    }
}

extension Cloudflare.R2DataCatalogCatalog.CredentialStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "present": .present
            case "absent": .absent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .present: "present"
        case .absent: "absent"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCatalog.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCatalog.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCatalog {
    public enum CredentialStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case present
        case absent
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogCatalog {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case fedramp
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogCatalog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceConfig: Hashable, Sendable, JSON.Coded {
        public var compaction: Cloudflare.R2DataCatalogCatalogCompactionConfig?
        public var interval: String?
        public var snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationConfig?

        public init(compaction: Cloudflare.R2DataCatalogCatalogCompactionConfig? = nil, interval: String? = nil, snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationConfig? = nil) {
            self.compaction = compaction
            self.interval = interval
            self.snapshotExpiration = snapshotExpiration
        }
    }
}

extension Cloudflare.R2DataCatalogCatalog {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PdfOptions: Hashable, Sendable, JSON.Coded {
        @Named("displayHeaderFooter")
        public var displayHeaderFooter: Bool?
        @Named("footerTemplate")
        public var footerTemplate: String?
        public var format: Cloudflare.PdfOptions.Format?
        @Named("headerTemplate")
        public var headerTemplate: String?
        public var height: Cloudflare.PdfOptions.Height?
        public var landscape: Bool?
        public var margin: Cloudflare.Margin?
        @Named("omitBackground")
        public var omitBackground: Bool?
        public var outline: Bool?
        @Named("pageRanges")
        public var pageRanges: String?
        @Named("preferCSSPageSize")
        public var preferCssPageSize: Bool?
        @Named("printBackground")
        public var printBackground: Bool?
        public var scale: Double?
        public var tagged: Bool?
        public var timeout: Int64?
        public var width: Cloudflare.PdfOptions.Width?

        public init(
            displayHeaderFooter: Bool? = nil,
            footerTemplate: String? = nil,
            format: Cloudflare.PdfOptions.Format? = nil,
            headerTemplate: String? = nil,
            height: Cloudflare.PdfOptions.Height? = nil,
            landscape: Bool? = nil,
            margin: Cloudflare.Margin? = nil,
            omitBackground: Bool? = nil,
            outline: Bool? = nil,
            pageRanges: String? = nil,
            preferCssPageSize: Bool? = nil,
            printBackground: Bool? = nil,
            scale: Double? = nil,
            tagged: Bool? = nil,
            timeout: Int64? = nil,
            width: Cloudflare.PdfOptions.Width? = nil
        ) {
            self.displayHeaderFooter = displayHeaderFooter
            self.footerTemplate = footerTemplate
            self.format = format
            self.headerTemplate = headerTemplate
            self.height = height
            self.landscape = landscape
            self.margin = margin
            self.omitBackground = omitBackground
            self.outline = outline
            self.pageRanges = pageRanges
            self.preferCssPageSize = preferCssPageSize
            self.printBackground = printBackground
            self.scale = scale
            self.tagged = tagged
            self.timeout = timeout
            self.width = width
        }
    }
}

extension Cloudflare.PdfOptions.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "letter": .letter
            case "legal": .legal
            case "tabloid": .tabloid
            case "ledger": .ledger
            case "a0": .a0
            case "a1": .a1
            case "a2": .a2
            case "a3": .a3
            case "a4": .a4
            case "a5": .a5
            case "a6": .a6
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .letter: "letter"
        case .legal: "legal"
        case .tabloid: "tabloid"
        case .ledger: "ledger"
        case .a0: "a0"
        case .a1: "a1"
        case .a2: "a2"
        case .a3: "a3"
        case .a4: "a4"
        case .a5: "a5"
        case .a6: "a6"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PdfOptions.Height {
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

extension Cloudflare.PdfOptions.Width {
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

extension Cloudflare.PdfOptions {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case letter
        case legal
        case tabloid
        case ledger
        case a0
        case a1
        case a2
        case a3
        case a4
        case a5
        case a6
        case other(String)
    }
}

extension Cloudflare.PdfOptions {
    public enum Height: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.PdfOptions {
    public enum Width: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotOptions: Hashable, Sendable, JSON.Coded {
        @Named("captureBeyondViewport")
        public var captureBeyondViewport: Bool?
        public var clip: Cloudflare.Clip?
        @Named("fromSurface")
        public var fromSurface: Bool?
        @Named("fullPage")
        public var fullPage: Bool?
        @Named("omitBackground")
        public var omitBackground: Bool?
        @Named("optimizeForSpeed")
        public var optimizeForSpeed: Bool?
        public var quality: Double?
        public var type: Cloudflare.ScreenshotOptions.TypeValue?

        public init(
            captureBeyondViewport: Bool? = nil,
            clip: Cloudflare.Clip? = nil,
            fromSurface: Bool? = nil,
            fullPage: Bool? = nil,
            omitBackground: Bool? = nil,
            optimizeForSpeed: Bool? = nil,
            quality: Double? = nil,
            type: Cloudflare.ScreenshotOptions.TypeValue? = nil
        ) {
            self.captureBeyondViewport = captureBeyondViewport
            self.clip = clip
            self.fromSurface = fromSurface
            self.fullPage = fullPage
            self.omitBackground = omitBackground
            self.optimizeForSpeed = optimizeForSpeed
            self.quality = quality
            self.type = type
        }
    }
}

extension Cloudflare.ScreenshotOptions.TypeValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("png")].contains(json) { return .png(try String.coder.parse(json: json)) }
                if json.isString && [.string("jpeg")].contains(json) { return .jpeg(try String.coder.parse(json: json)) }
                if json.isString && [.string("webp")].contains(json) { return .webp(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .png(let value): try String.coder.json(value)
                case .jpeg(let value): try String.coder.json(value)
                case .webp(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ScreenshotOptions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case png(String)
        indirect case jpeg(String)
        indirect case webp(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PdfOptions2: Hashable, Sendable, JSON.Coded {
        @Named("displayHeaderFooter")
        public var displayHeaderFooter: Bool?
        @Named("footerTemplate")
        public var footerTemplate: String?
        public var format: Cloudflare.PdfOptions2.Format?
        @Named("headerTemplate")
        public var headerTemplate: String?
        public var height: Cloudflare.PdfOptions2.Height?
        public var landscape: Bool?
        public var margin: Cloudflare.Margin?
        @Named("omitBackground")
        public var omitBackground: Bool?
        public var outline: Bool?
        @Named("pageRanges")
        public var pageRanges: String?
        @Named("preferCSSPageSize")
        public var preferCssPageSize: Bool?
        @Named("printBackground")
        public var printBackground: Bool?
        public var scale: Double?
        public var tagged: Bool?
        public var timeout: Int64?
        public var width: Cloudflare.PdfOptions2.Width?

        public init(
            displayHeaderFooter: Bool? = nil,
            footerTemplate: String? = nil,
            format: Cloudflare.PdfOptions2.Format? = nil,
            headerTemplate: String? = nil,
            height: Cloudflare.PdfOptions2.Height? = nil,
            landscape: Bool? = nil,
            margin: Cloudflare.Margin? = nil,
            omitBackground: Bool? = nil,
            outline: Bool? = nil,
            pageRanges: String? = nil,
            preferCssPageSize: Bool? = nil,
            printBackground: Bool? = nil,
            scale: Double? = nil,
            tagged: Bool? = nil,
            timeout: Int64? = nil,
            width: Cloudflare.PdfOptions2.Width? = nil
        ) {
            self.displayHeaderFooter = displayHeaderFooter
            self.footerTemplate = footerTemplate
            self.format = format
            self.headerTemplate = headerTemplate
            self.height = height
            self.landscape = landscape
            self.margin = margin
            self.omitBackground = omitBackground
            self.outline = outline
            self.pageRanges = pageRanges
            self.preferCssPageSize = preferCssPageSize
            self.printBackground = printBackground
            self.scale = scale
            self.tagged = tagged
            self.timeout = timeout
            self.width = width
        }
    }
}

extension Cloudflare.PdfOptions2.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "letter": .letter
            case "legal": .legal
            case "tabloid": .tabloid
            case "ledger": .ledger
            case "a0": .a0
            case "a1": .a1
            case "a2": .a2
            case "a3": .a3
            case "a4": .a4
            case "a5": .a5
            case "a6": .a6
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .letter: "letter"
        case .legal: "legal"
        case .tabloid: "tabloid"
        case .ledger: "ledger"
        case .a0: "a0"
        case .a1: "a1"
        case .a2: "a2"
        case .a3: "a3"
        case .a4: "a4"
        case .a5: "a5"
        case .a6: "a6"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PdfOptions2.Height {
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

extension Cloudflare.PdfOptions2.Width {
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

extension Cloudflare.PdfOptions2 {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case letter
        case legal
        case tabloid
        case ledger
        case a0
        case a1
        case a2
        case a3
        case a4
        case a5
        case a6
        case other(String)
    }
}

extension Cloudflare.PdfOptions2 {
    public enum Height: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.PdfOptions2 {
    public enum Width: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotOptions2: Hashable, Sendable, JSON.Coded {
        @Named("captureBeyondViewport")
        public var captureBeyondViewport: Bool?
        public var clip: Cloudflare.Clip?
        public var encoding: Cloudflare.ScreenshotOptions2.Encoding?
        @Named("fromSurface")
        public var fromSurface: Bool?
        @Named("fullPage")
        public var fullPage: Bool?
        @Named("omitBackground")
        public var omitBackground: Bool?
        @Named("optimizeForSpeed")
        public var optimizeForSpeed: Bool?
        public var quality: Double?
        public var type: Cloudflare.ScreenshotOptions2.TypeValue?

        public init(
            captureBeyondViewport: Bool? = nil,
            clip: Cloudflare.Clip? = nil,
            encoding: Cloudflare.ScreenshotOptions2.Encoding? = nil,
            fromSurface: Bool? = nil,
            fullPage: Bool? = nil,
            omitBackground: Bool? = nil,
            optimizeForSpeed: Bool? = nil,
            quality: Double? = nil,
            type: Cloudflare.ScreenshotOptions2.TypeValue? = nil
        ) {
            self.captureBeyondViewport = captureBeyondViewport
            self.clip = clip
            self.encoding = encoding
            self.fromSurface = fromSurface
            self.fullPage = fullPage
            self.omitBackground = omitBackground
            self.optimizeForSpeed = optimizeForSpeed
            self.quality = quality
            self.type = type
        }
    }
}

extension Cloudflare.ScreenshotOptions2.Encoding {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("binary")].contains(json) { return .binary(try String.coder.parse(json: json)) }
                if json.isString && [.string("base64")].contains(json) { return .base64(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .binary(let value): try String.coder.json(value)
                case .base64(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ScreenshotOptions2.TypeValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("png")].contains(json) { return .png(try String.coder.parse(json: json)) }
                if json.isString && [.string("jpeg")].contains(json) { return .jpeg(try String.coder.parse(json: json)) }
                if json.isString && [.string("webp")].contains(json) { return .webp(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .png(let value): try String.coder.json(value)
                case .jpeg(let value): try String.coder.json(value)
                case .webp(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ScreenshotOptions2 {
    public enum Encoding: Hashable, Sendable, JSON.Coded {
        indirect case binary(String)
        indirect case base64(String)
        case other(JSON)
    }
}

extension Cloudflare.ScreenshotOptions2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case png(String)
        indirect case jpeg(String)
        indirect case webp(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotOptions3: Hashable, Sendable, JSON.Coded {
        @Named("captureBeyondViewport")
        public var captureBeyondViewport: Bool?
        public var clip: Cloudflare.Clip?
        @Named("fromSurface")
        public var fromSurface: Bool?
        @Named("fullPage")
        public var fullPage: Bool?
        @Named("omitBackground")
        public var omitBackground: Bool?
        @Named("optimizeForSpeed")
        public var optimizeForSpeed: Bool?
        public var quality: Double?
        public var type: Cloudflare.ScreenshotOptions3.TypeValue?

        public init(
            captureBeyondViewport: Bool? = nil,
            clip: Cloudflare.Clip? = nil,
            fromSurface: Bool? = nil,
            fullPage: Bool? = nil,
            omitBackground: Bool? = nil,
            optimizeForSpeed: Bool? = nil,
            quality: Double? = nil,
            type: Cloudflare.ScreenshotOptions3.TypeValue? = nil
        ) {
            self.captureBeyondViewport = captureBeyondViewport
            self.clip = clip
            self.fromSurface = fromSurface
            self.fullPage = fullPage
            self.omitBackground = omitBackground
            self.optimizeForSpeed = optimizeForSpeed
            self.quality = quality
            self.type = type
        }
    }
}

extension Cloudflare.ScreenshotOptions3.TypeValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("png")].contains(json) { return .png(try String.coder.parse(json: json)) }
                if json.isString && [.string("jpeg")].contains(json) { return .jpeg(try String.coder.parse(json: json)) }
                if json.isString && [.string("webp")].contains(json) { return .webp(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .png(let value): try String.coder.json(value)
                case .jpeg(let value): try String.coder.json(value)
                case .webp(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ScreenshotOptions3 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case png(String)
        indirect case jpeg(String)
        indirect case webp(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostIndicatorCreateReply: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("indicatorType")
        public var indicatorType: String
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uuid: String
        public var value: String
        @Named("datasetId")
        public var datasetId: String?
        @Named("relatedEvents")
        public var relatedEvents: [Cloudflare.RelatedEvents]?
        @Named("relatedEventsHasMore")
        public var relatedEventsHasMore: Bool?
        public var tags: [Cloudflare.Tags]?
        public var tlp: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            indicatorType: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uuid: String,
            value: String,
            datasetId: String? = nil,
            relatedEvents: [Cloudflare.RelatedEvents]? = nil,
            relatedEventsHasMore: Bool? = nil,
            tags: [Cloudflare.Tags]? = nil,
            tlp: String? = nil
        ) {
            self.createdAt = createdAt
            self.indicatorType = indicatorType
            self.updatedAt = updatedAt
            self.uuid = uuid
            self.value = value
            self.datasetId = datasetId
            self.relatedEvents = relatedEvents
            self.relatedEventsHasMore = relatedEventsHasMore
            self.tags = tags
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags3: Hashable, Sendable, JSON.Coded {
        public var uuid: String
        public var value: String
        @Named("activeDuration")
        public var activeDuration: String?
        @Named("activeDuration_annotated")
        public var activeDurationAnnotated: Cloudflare.Tags3.ActiveDurationAnnotated?
        @Named("actorCategory")
        public var actorCategory: String?
        @Named("actorCategory_annotated")
        public var actorCategoryAnnotated: Cloudflare.ActorCategoryAnnotated?
        @Named("aliasGroupNames")
        public var aliasGroupNames: [String]?
        @Named("aliasGroupNamesInternal")
        public var aliasGroupNamesInternal: [String]?
        public var aliases: [Cloudflare.Aliases]?
        @Named("attributionOrganization")
        public var attributionOrganization: String?
        @Named("attributionOrganization_annotated")
        public var attributionOrganizationAnnotated: Cloudflare.ActorCategoryAnnotated?
        @Named("categoryName")
        public var categoryName: String?
        @Named("categoryUuid")
        public var categoryUuid: String?
        public var confidence: Int64?
        @Named("createdAt")
        public var createdAt: String?
        @Named("dateOfDiscovery")
        public var dateOfDiscovery: String?
        public var description: String?
        @Named("externalReferenceLinks")
        public var externalReferenceLinks: [String]?
        @Named("externalReferences")
        public var externalReferences: [Cloudflare.ExternalReferences]?
        @Named("externalReferences_annotated")
        public var externalReferencesAnnotated: [Cloudflare.Tags3.ExternalReferencesAnnotated]?
        @Named("internalAliases")
        public var internalAliases: [Cloudflare.Aliases]?
        @Named("internalDescription")
        public var internalDescription: String?
        @Named("lastSeen")
        public var lastSeen: String?
        public var motive: String?
        public var motiveAnnotated: Cloudflare.ActorCategoryAnnotated?
        @Named("opsecLevel")
        public var opsecLevel: String?
        @Named("opsecLevel_annotated")
        public var opsecLevelAnnotated: Cloudflare.ActorCategoryAnnotated?
        @Named("originCountryISO")
        public var originCountryIso: String?
        @Named("originCountryISO_annotated")
        public var originCountryIsoAnnotated: Cloudflare.Tags3.OriginCountryISOAnnotated?
        public var priority: Int64?
        public var priorityAnnotated: Cloudflare.Tags3.PriorityAnnotated?
        public var properties: JSON?
        @Named("sophisticationLevel")
        public var sophisticationLevel: String?
        @Named("sophisticationLevel_annotated")
        public var sophisticationLevelAnnotated: Cloudflare.ActorCategoryAnnotated?
        public var tlp: String?
        @Named("updatedAt")
        public var updatedAt: String?
        public var version: Double?

        @inline(never)
        public init(
            uuid: String,
            value: String,
            activeDuration: String? = nil,
            activeDurationAnnotated: Cloudflare.Tags3.ActiveDurationAnnotated? = nil,
            actorCategory: String? = nil,
            actorCategoryAnnotated: Cloudflare.ActorCategoryAnnotated? = nil,
            aliasGroupNames: [String]? = nil,
            aliasGroupNamesInternal: [String]? = nil,
            aliases: [Cloudflare.Aliases]? = nil,
            attributionOrganization: String? = nil,
            attributionOrganizationAnnotated: Cloudflare.ActorCategoryAnnotated? = nil,
            categoryName: String? = nil,
            categoryUuid: String? = nil,
            confidence: Int64? = nil,
            createdAt: String? = nil,
            dateOfDiscovery: String? = nil,
            description: String? = nil,
            externalReferenceLinks: [String]? = nil,
            externalReferences: [Cloudflare.ExternalReferences]? = nil,
            externalReferencesAnnotated: [Cloudflare.Tags3.ExternalReferencesAnnotated]? = nil,
            internalAliases: [Cloudflare.Aliases]? = nil,
            internalDescription: String? = nil,
            lastSeen: String? = nil,
            motive: String? = nil,
            motiveAnnotated: Cloudflare.ActorCategoryAnnotated? = nil,
            opsecLevel: String? = nil,
            opsecLevelAnnotated: Cloudflare.ActorCategoryAnnotated? = nil,
            originCountryIso: String? = nil,
            originCountryIsoAnnotated: Cloudflare.Tags3.OriginCountryISOAnnotated? = nil,
            priority: Int64? = nil,
            priorityAnnotated: Cloudflare.Tags3.PriorityAnnotated? = nil,
            properties: JSON? = nil,
            sophisticationLevel: String? = nil,
            sophisticationLevelAnnotated: Cloudflare.ActorCategoryAnnotated? = nil,
            tlp: String? = nil,
            updatedAt: String? = nil,
            version: Double? = nil
        ) {
            self.uuid = uuid
            self.value = value
            self.activeDuration = activeDuration
            self.activeDurationAnnotated = activeDurationAnnotated
            self.actorCategory = actorCategory
            self.actorCategoryAnnotated = actorCategoryAnnotated
            self.aliasGroupNames = aliasGroupNames
            self.aliasGroupNamesInternal = aliasGroupNamesInternal
            self.aliases = aliases
            self.attributionOrganization = attributionOrganization
            self.attributionOrganizationAnnotated = attributionOrganizationAnnotated
            self.categoryName = categoryName
            self.categoryUuid = categoryUuid
            self.confidence = confidence
            self.createdAt = createdAt
            self.dateOfDiscovery = dateOfDiscovery
            self.description = description
            self.externalReferenceLinks = externalReferenceLinks
            self.externalReferences = externalReferences
            self.externalReferencesAnnotated = externalReferencesAnnotated
            self.internalAliases = internalAliases
            self.internalDescription = internalDescription
            self.lastSeen = lastSeen
            self.motive = motive
            self.motiveAnnotated = motiveAnnotated
            self.opsecLevel = opsecLevel
            self.opsecLevelAnnotated = opsecLevelAnnotated
            self.originCountryIso = originCountryIso
            self.originCountryIsoAnnotated = originCountryIsoAnnotated
            self.priority = priority
            self.priorityAnnotated = priorityAnnotated
            self.properties = properties
            self.sophisticationLevel = sophisticationLevel
            self.sophisticationLevelAnnotated = sophisticationLevelAnnotated
            self.tlp = tlp
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension Cloudflare.Tags3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveDurationAnnotated: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var tlp: String?

        public init(value: String, tlp: String? = nil) {
            self.value = value
            self.tlp = tlp
        }
    }
}

extension Cloudflare.Tags3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalReferencesAnnotated: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var tlp: String?

        public init(value: String, tlp: String? = nil) {
            self.value = value
            self.tlp = tlp
        }
    }
}

extension Cloudflare.Tags3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginCountryISOAnnotated: Hashable, Sendable, JSON.Coded {
        public var confidence: Double?
        public var tlp: String?
        public var value: String?

        public init(confidence: Double? = nil, tlp: String? = nil, value: String? = nil) {
            self.confidence = confidence
            self.tlp = tlp
            self.value = value
        }
    }
}

extension Cloudflare.Tags3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriorityAnnotated: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var tlp: String?

        public init(value: Double, tlp: String? = nil) {
            self.value = value
            self.tlp = tlp
        }
    }
}
