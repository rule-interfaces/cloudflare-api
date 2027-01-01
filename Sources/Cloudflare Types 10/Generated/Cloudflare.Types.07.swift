public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetCrawlResultBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(result: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Checked {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Pressed {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Value {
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

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree {
    public enum Checked: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree {
    public enum Pressed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Json {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.BrapiCrawlJsonValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.BrapiCrawlJsonValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Cloudflare.BrapiCrawlJsonValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.BrapiCrawlJsonValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "robots_disallowed": .robotsDisallowed
            case "crawl_purpose_disallowed": .crawlPurposeDisallowed
            case "content_use_disallowed": .contentUseDisallowed
            case "connection_error": .connectionError
            case "timeout": .timeout
            case "browser_unavailable": .browserUnavailable
            case "format_generation_error": .formatGenerationError
            case "unsupported_content_type": .unsupportedContentType
            case "unclassified_error": .unclassifiedError
            case "page_error": .pageError
            case "too_large": .tooLarge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .robotsDisallowed: "robots_disallowed"
        case .crawlPurposeDisallowed: "crawl_purpose_disallowed"
        case .contentUseDisallowed: "content_use_disallowed"
        case .connectionError: "connection_error"
        case .timeout: "timeout"
        case .browserUnavailable: "browser_unavailable"
        case .formatGenerationError: "format_generation_error"
        case .unsupportedContentType: "unsupported_content_type"
        case .unclassifiedError: "unclassified_error"
        case .pageError: "page_error"
        case .tooLarge: "too_large"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "errored": .errored
            case "completed": .completed
            case "disallowed": .disallowed
            case "skipped": .skipped
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .errored: "errored"
        case .completed: "completed"
        case .disallowed: "disallowed"
        case .skipped: "skipped"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessibilityTree: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var autocomplete: String?
        public var checked: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Checked?
        public var children: [Cloudflare.BrapiSerializedAXNode]?
        public var description: String?
        public var disabled: Bool?
        public var expanded: Bool?
        public var focused: Bool?
        public var haspopup: String?
        public var invalid: String?
        public var keyshortcuts: String?
        public var level: Double?
        public var modal: Bool?
        public var multiline: Bool?
        public var multiselectable: Bool?
        public var name: String?
        public var orientation: String?
        public var pressed: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Pressed?
        public var readonly: Bool?
        public var required: Bool?
        public var roledescription: String?
        public var selected: Bool?
        public var value: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Value?
        public var valuemax: Double?
        public var valuemin: Double?
        public var valuetext: String?

        public init(
            role: String,
            autocomplete: String? = nil,
            checked: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Checked? = nil,
            children: [Cloudflare.BrapiSerializedAXNode]? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            expanded: Bool? = nil,
            focused: Bool? = nil,
            haspopup: String? = nil,
            invalid: String? = nil,
            keyshortcuts: String? = nil,
            level: Double? = nil,
            modal: Bool? = nil,
            multiline: Bool? = nil,
            multiselectable: Bool? = nil,
            name: String? = nil,
            orientation: String? = nil,
            pressed: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Pressed? = nil,
            readonly: Bool? = nil,
            required: Bool? = nil,
            roledescription: String? = nil,
            selected: Bool? = nil,
            value: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Value? = nil,
            valuemax: Double? = nil,
            valuemin: Double? = nil,
            valuetext: String? = nil
        ) {
            self.role = role
            self.autocomplete = autocomplete
            self.checked = checked
            self.children = children
            self.description = description
            self.disabled = disabled
            self.expanded = expanded
            self.focused = focused
            self.haspopup = haspopup
            self.invalid = invalid
            self.keyshortcuts = keyshortcuts
            self.level = level
            self.modal = modal
            self.multiline = multiline
            self.multiselectable = multiselectable
            self.name = name
            self.orientation = orientation
            self.pressed = pressed
            self.readonly = readonly
            self.required = required
            self.roledescription = roledescription
            self.selected = selected
            self.value = value
            self.valuemax = valuemax
            self.valuemin = valuemin
            self.valuetext = valuetext
        }
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records {
    public enum Json: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Cloudflare.BrapiCrawlJsonValue])
        indirect case list([Cloudflare.BrapiCrawlJsonValue])
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case robotsDisallowed
        case crawlPurposeDisallowed
        case contentUseDisallowed
        case connectionError
        case timeout
        case browserUnavailable
        case formatGenerationError
        case unsupportedContentType
        case unclassifiedError
        case pageError
        case tooLarge
        case other(String)
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case errored
        case completed
        case disallowed
        case skipped
        case cancelled
        case other(String)
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var status: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Status
        public var url: String
        @Named("accessibilityTree")
        public var accessibilityTree: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree?
        public var html: String?
        public var json: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Json?
        public var links: [String]?
        public var markdown: String?
        public var metadata: Cloudflare.Metadata4?
        public var outcome: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Outcome?
        public var pdf: Cloudflare.Pdf?
        public var scrape: [Cloudflare.Scrape]?
        public var screenshot: Cloudflare.Pdf?

        @inline(never)
        public init(
            id: Int64,
            status: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Status,
            url: String,
            accessibilityTree: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree? = nil,
            html: String? = nil,
            json: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Json? = nil,
            links: [String]? = nil,
            markdown: String? = nil,
            metadata: Cloudflare.Metadata4? = nil,
            outcome: Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records.Outcome? = nil,
            pdf: Cloudflare.Pdf? = nil,
            scrape: [Cloudflare.Scrape]? = nil,
            screenshot: Cloudflare.Pdf? = nil
        ) {
            self.id = id
            self.status = status
            self.url = url
            self.accessibilityTree = accessibilityTree
            self.html = html
            self.json = json
            self.links = links
            self.markdown = markdown
            self.metadata = metadata
            self.outcome = outcome
            self.pdf = pdf
            self.scrape = scrape
            self.screenshot = screenshot
        }
    }
}

extension Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("browserSecondsUsed")
        public var browserSecondsUsed: Double
        public var finished: Double
        public var id: String
        public var records: [Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records]
        public var robots: [Cloudflare.Robots]
        public var skipped: Double
        public var status: String
        public var total: Double
        public var cursor: String?

        public init(
            browserSecondsUsed: Double,
            finished: Double,
            id: String,
            records: [Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Result.Records],
            robots: [Cloudflare.Robots],
            skipped: Double,
            status: String,
            total: Double,
            cursor: String? = nil
        ) {
            self.browserSecondsUsed = browserSecondsUsed
            self.finished = finished
            self.id = id
            self.records = records
            self.robots = robots
            self.skipped = skipped
            self.status = status
            self.total = total
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostSnapshotBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta2
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?
        public var result: Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Result?

        public init(meta: Cloudflare.Meta2, success: Bool, errors: [Cloudflare.Errors3]? = nil, result: Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Result? = nil) {
            self.meta = meta
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Result.Json {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Result {
    public enum Json: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("accessibilityTree")
        public var accessibilityTree: Cloudflare.BrapiSerializedAXNode?
        public var content: String?
        public var json: Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Result.Json?
        public var links: [String]?
        public var markdown: String?
        public var pdf: String?
        public var scrape: [Cloudflare.Scrape]?
        public var screenshot: String?

        public init(
            accessibilityTree: Cloudflare.BrapiSerializedAXNode? = nil,
            content: String? = nil,
            json: Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Result.Json? = nil,
            links: [String]? = nil,
            markdown: String? = nil,
            pdf: String? = nil,
            scrape: [Cloudflare.Scrape]? = nil,
            screenshot: String? = nil
        ) {
            self.accessibilityTree = accessibilityTree
            self.content = content
            self.json = json
            self.links = links
            self.markdown = markdown
            self.pdf = pdf
            self.scrape = scrape
            self.screenshot = screenshot
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsLatestBuildsResponse: Hashable, Sendable, JSON.Coded {
        public var builds: [String: Cloudflare.BuildsBuildResponse]?

        public init(builds: [String: Cloudflare.BuildsBuildResponse]? = nil) {
            self.builds = builds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsBuildsByVersionResponse: Hashable, Sendable, JSON.Coded {
        public var builds: [String: Cloudflare.BuildsBuildResponse]?

        public init(builds: [String: Cloudflare.BuildsBuildResponse]? = nil) {
            self.builds = builds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsBulkAccountSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsBulkAccountSubscriptionResponse.Result
        public let success: Cloudflare.BillSubsBulkAccountSubscriptionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsBulkAccountSubscriptionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsBulkAccountSubscriptionResponse.Result,
            success: Cloudflare.BillSubsBulkAccountSubscriptionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsBulkAccountSubscriptionResponse.Success {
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

extension Cloudflare.BillSubsBulkAccountSubscriptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientSecrets: [String]?
        public var subscriptions: [Cloudflare.BillSubsSubscription]?

        public init(clientSecrets: [String]? = nil, subscriptions: [Cloudflare.BillSubsSubscription]? = nil) {
            self.clientSecrets = clientSecrets
            self.subscriptions = subscriptions
        }
    }
}

extension Cloudflare.BillSubsBulkAccountSubscriptionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsAppSecretRotationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsAppSecretRotationResponse.Success
        public var result: Cloudflare.CallsAppSecretRotationResponse.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CallsAppSecretRotationResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CallsAppSecretRotationResponse.Success,
            result: Cloudflare.CallsAppSecretRotationResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsAppSecretRotationResponse.Success {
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

extension Cloudflare.CallsAppSecretRotationResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "secret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.CallsAppSecretRotationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.CallsAppSecretRotationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var secret: String

        public init(id: String, secret: String) {
            self.id = id
            self.secret = secret
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsAppResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsAppResponseCollection.Success
        public var result: [Cloudflare.CallsApp]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CallsApp]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CallsAppResponseCollection.Success, result: [Cloudflare.CallsApp]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsAppResponseCollection.Success {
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

extension Cloudflare.CallsAppResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsAppResponseSingleWithSecret: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsAppResponseSingleWithSecret.Success
        public var result: Cloudflare.CallsAppWithSecret?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CallsAppWithSecret? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CallsAppResponseSingleWithSecret.Success, result: Cloudflare.CallsAppWithSecret?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsAppResponseSingleWithSecret.Success {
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

extension Cloudflare.CallsAppResponseSingleWithSecret {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsAppResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsAppResponseSingle.Success
        public var result: Cloudflare.CallsApp?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CallsApp? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CallsAppResponseSingle.Success, result: Cloudflare.CallsApp?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsAppResponseSingle.Success {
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

extension Cloudflare.CallsAppResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsTurnKeyCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsTurnKeyCollection.Success
        public var result: [Cloudflare.CallsTurnKeyObject]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CallsTurnKeyObject]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CallsTurnKeyCollection.Success, result: [Cloudflare.CallsTurnKeyObject]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsTurnKeyCollection.Success {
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

extension Cloudflare.CallsTurnKeyCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsTurnKeySingleWithSecret: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsTurnKeySingleWithSecret.Success
        public var result: Cloudflare.CallsTurnKeyWithKey?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CallsTurnKeyWithKey? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CallsTurnKeySingleWithSecret.Success, result: Cloudflare.CallsTurnKeyWithKey?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsTurnKeySingleWithSecret.Success {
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

extension Cloudflare.CallsTurnKeySingleWithSecret {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsTurnKeyResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CallsTurnKeyResponseSingle.Success
        public var result: Cloudflare.CallsTurnKeyObject?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CallsTurnKeyObject? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CallsTurnKeyResponseSingle.Success, result: Cloudflare.CallsTurnKeyObject?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CallsTurnKeyResponseSingle.Success {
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

extension Cloudflare.CallsTurnKeyResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attackers: Hashable, Sendable, JSON.Coded {
        public var properties: Cloudflare.Attackers.Properties
        public var type: String

        public init(properties: Cloudflare.Attackers.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Attackers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var created: Cloudflare.Items
        public var errors: Cloudflare.GetAttackerListReply
        public var found: Cloudflare.GetAttackerListReply

        public init(created: Cloudflare.Items, errors: Cloudflare.GetAttackerListReply, found: Cloudflare.GetAttackerListReply) {
            self.created = created
            self.errors = errors
            self.found = found
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CloudforceOneRequestsApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CloudforceOneRequestsApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.CloudforceOneRequestsApiResponseCommon.Success {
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

extension Cloudflare.CloudforceOneRequestsApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
