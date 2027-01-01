public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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
    public struct WorkersKvBulkGetResultWithMetadata: Hashable, Sendable, JSON.Coded {
        public var values: [String: Cloudflare.WorkersKvBulkGetResultWithMetadata.Values?]?

        public init(values: [String: Cloudflare.WorkersKvBulkGetResultWithMetadata.Values?]? = nil) {
            self.values = values
        }
    }
}

extension Cloudflare.WorkersKvBulkGetResultWithMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Values: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.WorkersKvAny
        public var value: Cloudflare.WorkersKvAny
        public var expiration: Int64?

        public init(metadata: Cloudflare.WorkersKvAny, value: Cloudflare.WorkersKvAny, expiration: Int64? = nil) {
            self.metadata = metadata
            self.value = value
            self.expiration = expiration
        }
    }
}

extension Cloudflare {
    public enum WorkersKvListMetadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([Cloudflare.WorkersKvAny])
        case other(JSON)
    }
}

extension Cloudflare.WorkersKvListMetadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.WorkersKvAny.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.WorkersKvAny.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum WorkersKvMetadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([Cloudflare.WorkersKvAny])
        case other(JSON)
    }
}

extension Cloudflare.WorkersKvMetadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.WorkersKvAny.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.WorkersKvAny.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTeamnetResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelTeamnetResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelTeamnetResponseSingle.Messages]
        public var result: Cloudflare.TunnelTeamnet
        public let success: Cloudflare.TunnelTeamnetResponseSingle.Success

        public init(errors: [Cloudflare.TunnelTeamnetResponseSingle.Errors], messages: [Cloudflare.TunnelTeamnetResponseSingle.Messages], result: Cloudflare.TunnelTeamnet) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelTeamnetResponseSingle.Errors],
            messages: [Cloudflare.TunnelTeamnetResponseSingle.Messages],
            result: Cloudflare.TunnelTeamnet,
            success: Cloudflare.TunnelTeamnetResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelTeamnetResponseSingle.Success {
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

extension Cloudflare.TunnelTeamnetResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelTeamnetResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelTeamnetResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelRouteResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelRouteResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelRouteResponseSingle.Messages]
        public var result: Cloudflare.TunnelRoute
        public let success: Cloudflare.TunnelRouteResponseSingle.Success

        public init(errors: [Cloudflare.TunnelRouteResponseSingle.Errors], messages: [Cloudflare.TunnelRouteResponseSingle.Messages], result: Cloudflare.TunnelRoute) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelRouteResponseSingle.Errors],
            messages: [Cloudflare.TunnelRouteResponseSingle.Messages],
            result: Cloudflare.TunnelRoute,
            success: Cloudflare.TunnelRouteResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelRouteResponseSingle.Success {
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

extension Cloudflare.TunnelRouteResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelRouteResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelRouteResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTeamnetResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelTeamnetResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelTeamnetResponseCollection.Messages]
        public var result: [Cloudflare.TunnelTeamnet]
        public let success: Cloudflare.TunnelTeamnetResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelTeamnetResponseCollection.Errors],
            messages: [Cloudflare.TunnelTeamnetResponseCollection.Messages],
            result: [Cloudflare.TunnelTeamnet],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelTeamnetResponseCollection.Errors],
            messages: [Cloudflare.TunnelTeamnetResponseCollection.Messages],
            result: [Cloudflare.TunnelTeamnet],
            success: Cloudflare.TunnelTeamnetResponseCollection.Success,
            resultInfo: Cloudflare.TunnelResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TunnelTeamnetResponseCollection.Success {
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

extension Cloudflare.TunnelTeamnetResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelTeamnetResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelTeamnetResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelVnetResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelVnetResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelVnetResponseCollection.Messages]
        public var result: [Cloudflare.TunnelVirtualNetwork]
        public let success: Cloudflare.TunnelVnetResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelVnetResponseCollection.Errors],
            messages: [Cloudflare.TunnelVnetResponseCollection.Messages],
            result: [Cloudflare.TunnelVirtualNetwork],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelVnetResponseCollection.Errors],
            messages: [Cloudflare.TunnelVnetResponseCollection.Messages],
            result: [Cloudflare.TunnelVirtualNetwork],
            success: Cloudflare.TunnelVnetResponseCollection.Success,
            resultInfo: Cloudflare.TunnelResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TunnelVnetResponseCollection.Success {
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

extension Cloudflare.TunnelVnetResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelVnetResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelVnetResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelVnetResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelVnetResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelVnetResponseSingle.Messages]
        public var result: Cloudflare.TunnelVirtualNetwork
        public let success: Cloudflare.TunnelVnetResponseSingle.Success

        public init(errors: [Cloudflare.TunnelVnetResponseSingle.Errors], messages: [Cloudflare.TunnelVnetResponseSingle.Messages], result: Cloudflare.TunnelVirtualNetwork) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelVnetResponseSingle.Errors],
            messages: [Cloudflare.TunnelVnetResponseSingle.Messages],
            result: Cloudflare.TunnelVirtualNetwork,
            success: Cloudflare.TunnelVnetResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelVnetResponseSingle.Success {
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

extension Cloudflare.TunnelVnetResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelVnetResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelVnetResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorGetScriptTriggersReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.WorGetScriptTriggersReply.Result
        public let success: Cloudflare.WorGetScriptTriggersReply.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.WorGetScriptTriggersReply.Result, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.WorGetScriptTriggersReply.Result,
            success: Cloudflare.WorGetScriptTriggersReply.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WorGetScriptTriggersReply.Success {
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

extension Cloudflare.WorGetScriptTriggersReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var scriptName: String
        public var triggers: [Cloudflare.Triggers]

        public init(scriptName: String, triggers: [Cloudflare.Triggers]) {
            self.scriptName = scriptName
            self.triggers = triggers
        }
    }
}

extension Cloudflare.WorGetScriptTriggersReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlscannerGetScanReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: Cloudflare.UrlscannerGetScanReply.Result
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: Cloudflare.UrlscannerGetScanReply.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.UrlscannerGetScanReply.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        @Named("effectiveUrl")
        public var effectiveUrl: String
        public var errors: [Cloudflare.Errors5]
        public var location: String
        public var region: String
        public var status: String
        public var success: Bool
        public var time: String
        public var url: String
        public var uuid: String
        public var visibility: String

        public init(effectiveUrl: String, errors: [Cloudflare.Errors5], location: String, region: String, status: String, success: Bool, time: String, url: String, uuid: String, visibility: String) {
            self.effectiveUrl = effectiveUrl
            self.errors = errors
            self.location = location
            self.region = region
            self.status = status
            self.success = success
            self.time = time
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
        }
    }
}

extension Cloudflare.UrlscannerGetScanReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scan: Hashable, Sendable, JSON.Coded {
        public var task: Cloudflare.UrlscannerGetScanReply.Result.Scan.Task

        public init(task: Cloudflare.UrlscannerGetScanReply.Result.Scan.Task) {
            self.task = task
        }
    }
}

extension Cloudflare.UrlscannerGetScanReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var scan: Cloudflare.UrlscannerGetScanReply.Result.Scan

        public init(scan: Cloudflare.UrlscannerGetScanReply.Result.Scan) {
            self.scan = scan
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexListVectorsResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Named("isTruncated")
        public var isTruncated: Bool
        @Named("totalCount")
        public var totalCount: Int64
        public var vectors: [Cloudflare.VectorizeVectorListItem]
        @Named("cursorExpirationTimestamp")
        public var cursorExpirationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextCursor")
        public var nextCursor: String?

        public init(
            count: Int64,
            isTruncated: Bool,
            totalCount: Int64,
            vectors: [Cloudflare.VectorizeVectorListItem],
            cursorExpirationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextCursor: String? = nil
        ) {
            self.count = count
            self.isTruncated = isTruncated
            self.totalCount = totalCount
            self.vectors = vectors
            self.cursorExpirationTimestamp = cursorExpirationTimestamp
            self.nextCursor = nextCursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerCreateBolaScanRequest: Hashable, Sendable, JSON.Coded {
        public var credentialSets: Cloudflare.VulnScannerBolaCredentialSets
        public var openApi: String
        public let scanType: Cloudflare.VulnScannerCreateBolaScanRequest.ScanType
        public var targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(credentialSets: Cloudflare.VulnScannerBolaCredentialSets, openApi: String, targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.credentialSets = credentialSets
            self.openApi = openApi
            self.targetEnvironmentId = targetEnvironmentId
            self.scanType = .bola
        }

        private init(
            credentialSets: Cloudflare.VulnScannerBolaCredentialSets,
            openApi: String,
            scanType: Cloudflare.VulnScannerCreateBolaScanRequest.ScanType,
            targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.credentialSets = credentialSets
            self.openApi = openApi
            self.scanType = scanType
            self.targetEnvironmentId = targetEnvironmentId
        }
    }
}

extension Cloudflare.VulnScannerCreateBolaScanRequest.ScanType {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerCreateBolaScanRequest {
    public enum ScanType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bola
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerTargetEnvironment: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var target: Cloudflare.VulnScannerZoneTarget
        public var description: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, target: Cloudflare.VulnScannerZoneTarget, description: String? = nil) {
            self.id = id
            self.name = name
            self.target = target
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRecordResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelHostnameRecordResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelHostnameRecordResponseCollection.Messages]
        public var result: [Cloudflare.TunnelHostnameRecord]
        public let success: Cloudflare.TunnelHostnameRecordResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelHostnameRecordResponseCollection.Errors],
            messages: [Cloudflare.TunnelHostnameRecordResponseCollection.Messages],
            result: [Cloudflare.TunnelHostnameRecord],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelHostnameRecordResponseCollection.Errors],
            messages: [Cloudflare.TunnelHostnameRecordResponseCollection.Messages],
            result: [Cloudflare.TunnelHostnameRecord],
            success: Cloudflare.TunnelHostnameRecordResponseCollection.Success,
            resultInfo: Cloudflare.TunnelResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TunnelHostnameRecordResponseCollection.Success {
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

extension Cloudflare.TunnelHostnameRecordResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelHostnameRecordResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelHostnameRecordResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRecordResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelHostnameRecordResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelHostnameRecordResponseSingle.Messages]
        public var result: Cloudflare.TunnelHostnameRecord
        public let success: Cloudflare.TunnelHostnameRecordResponseSingle.Success

        public init(errors: [Cloudflare.TunnelHostnameRecordResponseSingle.Errors], messages: [Cloudflare.TunnelHostnameRecordResponseSingle.Messages], result: Cloudflare.TunnelHostnameRecord) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelHostnameRecordResponseSingle.Errors],
            messages: [Cloudflare.TunnelHostnameRecordResponseSingle.Messages],
            result: Cloudflare.TunnelHostnameRecord,
            success: Cloudflare.TunnelHostnameRecordResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelHostnameRecordResponseSingle.Success {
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

extension Cloudflare.TunnelHostnameRecordResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelHostnameRecordResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelHostnameRecordResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelMeshLocalConfig: Hashable, Sendable, JSON.Coded {
        public var vips: [Cloudflare.TunnelMeshVipEntry]
        public var vipsPrevious: [Cloudflare.TunnelMeshVipEntry]?

        public init(vips: [Cloudflare.TunnelMeshVipEntry], vipsPrevious: [Cloudflare.TunnelMeshVipEntry]? = nil) {
            self.vips = vips
            self.vipsPrevious = vipsPrevious
        }
    }
}

extension Cloudflare {
    public enum WorkersSecret: Hashable, Sendable, JSON.Coded {
        indirect case workersBindingKindSecretText(Cloudflare.WorkersBindingKindSecretText)
        indirect case workersBindingKindSecretKey(Cloudflare.WorkersBindingKindSecretKey)
        case other(JSON)
    }
}

extension Cloudflare.WorkersSecret {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("secret_key") { return .workersBindingKindSecretKey(try Cloudflare.WorkersBindingKindSecretKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret_text") { return .workersBindingKindSecretText(try Cloudflare.WorkersBindingKindSecretText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersBindingKindSecretText(let value): try Cloudflare.WorkersBindingKindSecretText.coder.json(value)
                case .workersBindingKindSecretKey(let value): try Cloudflare.WorkersBindingKindSecretKey.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersQueryResult: Hashable, Sendable, JSON.Coded {
        public var results: [Cloudflare.WorkersQueryResult.Results]
        public var error: String?

        public init(results: [Cloudflare.WorkersQueryResult.Results], error: String? = nil) {
            self.results = results
            self.error = error
        }
    }
}

extension Cloudflare.WorkersQueryResult.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var rowsRead: Double?
        public var rowsWritten: Double?

        public init(rowsRead: Double? = nil, rowsWritten: Double? = nil) {
            self.rowsRead = rowsRead
            self.rowsWritten = rowsWritten
        }
    }
}

extension Cloudflare.WorkersQueryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var columns: [String]
        public var meta: Cloudflare.WorkersQueryResult.Results.Meta
        public var rows: [[Cloudflare.WorkersQueryValue]]

        public init(columns: [String], meta: Cloudflare.WorkersQueryResult.Results.Meta, rows: [[Cloudflare.WorkersQueryValue]]) {
            self.columns = columns
            self.meta = meta
            self.rows = rows
        }
    }
}

extension Cloudflare {
    public enum WorkersObservabilityFilterNode: Hashable, Sendable, JSON.Coded {
        indirect case group(Cloudflare.WorkersObservabilityFilterNode.Group)
        indirect case workersObservabilityFilterLeaf(Cloudflare.WorkersObservabilityFilterLeaf)
        case other(JSON)
    }
}

extension Cloudflare.WorkersObservabilityFilterNode.Group.FilterCombination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            case "AND": .and2
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .and2: "AND"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityFilterNode.Group.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersObservabilityFilterNode.Group {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityFilterNode.Group {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

extension Cloudflare.WorkersObservabilityFilterNode {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("group") { return .group(try Cloudflare.WorkersObservabilityFilterNode.Group.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["key", "operation", "type"]) {
                    return .workersObservabilityFilterLeaf(try Cloudflare.WorkersObservabilityFilterLeaf.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .group(let value): try Cloudflare.WorkersObservabilityFilterNode.Group.coder.json(value)
                case .workersObservabilityFilterLeaf(let value): try Cloudflare.WorkersObservabilityFilterLeaf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityFilterNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        @Named("filterCombination")
        public var filterCombination: Cloudflare.WorkersObservabilityFilterNode.Group.FilterCombination
        public var filters: [Cloudflare.WorkersObservabilityFilterNode]
        public let kind: Cloudflare.WorkersObservabilityFilterNode.Group.Kind

        public init(filterCombination: Cloudflare.WorkersObservabilityFilterNode.Group.FilterCombination, filters: [Cloudflare.WorkersObservabilityFilterNode]) {
            self.filterCombination = filterCombination
            self.filters = filters
            self.kind = .group
        }

        private init(
            filterCombination: Cloudflare.WorkersObservabilityFilterNode.Group.FilterCombination,
            filters: [Cloudflare.WorkersObservabilityFilterNode],
            kind: Cloudflare.WorkersObservabilityFilterNode.Group.Kind
        ) {
            self.filterCombination = filterCombination
            self.filters = filters
            self.kind = kind
        }
    }
}
