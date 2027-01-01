public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterShadowZonesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SecurityCenterShadowZonesResponse.Success
        public var result: Cloudflare.SecurityCenterShadowZonesResponse.Result?
        public var resultInfo: Cloudflare.SecurityCenterPartnerAssetResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: Cloudflare.SecurityCenterShadowZonesResponse.Result? = nil,
            resultInfo: Cloudflare.SecurityCenterPartnerAssetResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SecurityCenterShadowZonesResponse.Success,
            result: Cloudflare.SecurityCenterShadowZonesResponse.Result?,
            resultInfo: Cloudflare.SecurityCenterPartnerAssetResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.SecurityCenterShadowZonesResponse.Success {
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

extension Cloudflare.SecurityCenterShadowZonesResponse.Result.Entitlement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "baseline": .baseline
            case "premium": .premium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseline: "baseline"
        case .premium: "premium"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterShadowZonesResponse.Result {
    public enum Entitlement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseline
        case premium
        case other(String)
    }
}

extension Cloudflare.SecurityCenterShadowZonesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SecurityCenterShadowZonesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var collectionTruncated: Bool
        public var entitlement: Cloudflare.SecurityCenterShadowZonesResponse.Result.Entitlement
        public var items: [Cloudflare.SecurityCenterShadowZone]
        public var totalCount: Int64

        public init(collectionTruncated: Bool, entitlement: Cloudflare.SecurityCenterShadowZonesResponse.Result.Entitlement, items: [Cloudflare.SecurityCenterShadowZone], totalCount: Int64) {
            self.collectionTruncated = collectionTruncated
            self.entitlement = entitlement
            self.items = items
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvKey: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiration: Int64?
        public var metadata: Cloudflare.WorkersKvListMetadata?

        public init(name: String, expiration: Int64? = nil, metadata: Cloudflare.WorkersKvListMetadata? = nil) {
            self.name = name
            self.expiration = expiration
            self.metadata = metadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTunnelResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelTunnelResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelTunnelResponseCollection.Messages]
        public var result: [Cloudflare.TunnelTunnelResponseCollection.Result]
        public let success: Cloudflare.TunnelTunnelResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelTunnelResponseCollection.Errors],
            messages: [Cloudflare.TunnelTunnelResponseCollection.Messages],
            result: [Cloudflare.TunnelTunnelResponseCollection.Result],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelTunnelResponseCollection.Errors],
            messages: [Cloudflare.TunnelTunnelResponseCollection.Messages],
            result: [Cloudflare.TunnelTunnelResponseCollection.Result],
            success: Cloudflare.TunnelTunnelResponseCollection.Success,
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

extension Cloudflare.TunnelTunnelResponseCollection.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tunnelCfdTunnel(try Cloudflare.TunnelCfdTunnel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .tunnelWarpConnectorTunnel(try Cloudflare.TunnelWarpConnectorTunnel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tunnelCfdTunnel(let value): try Cloudflare.TunnelCfdTunnel.coder.json(value)
                case .tunnelWarpConnectorTunnel(let value): try Cloudflare.TunnelWarpConnectorTunnel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.TunnelTunnelResponseCollection.Success {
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

extension Cloudflare.TunnelTunnelResponseCollection {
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

extension Cloudflare.TunnelTunnelResponseCollection {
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

extension Cloudflare.TunnelTunnelResponseCollection {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case tunnelCfdTunnel(Cloudflare.TunnelCfdTunnel)
        indirect case tunnelWarpConnectorTunnel(Cloudflare.TunnelWarpConnectorTunnel)
        case other(JSON)
    }
}

extension Cloudflare.TunnelTunnelResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerEmptyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.VulnScannerEmptyResponse.Success
        public var result: JSON?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.VulnScannerEmptyResponse.Success, result: JSON?, resultInfo: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.VulnScannerEmptyResponse.Success {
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

extension Cloudflare.VulnScannerEmptyResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WaitingroomResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.WaitingroomWaitingroom]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.WaitingroomWaitingroom]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.WaitingroomResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.WaitingroomWaitingroom]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.WaitingroomResponseCollection.Success {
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

extension Cloudflare.WaitingroomResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTunnelWarpConnectorConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Errors]
        public var messages: [Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Messages]
        public var result: [Cloudflare.TunnelTunnelWarpConnectorClient]
        public let success: Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Errors],
            messages: [Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Messages],
            result: [Cloudflare.TunnelTunnelWarpConnectorClient],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Errors],
            messages: [Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Messages],
            result: [Cloudflare.TunnelTunnelWarpConnectorClient],
            success: Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Success,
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

extension Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Success {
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

extension Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse {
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

extension Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse {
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

extension Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTunnelWarpConnectorClientResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelTunnelWarpConnectorClientResponse.Errors]
        public var messages: [Cloudflare.TunnelTunnelWarpConnectorClientResponse.Messages]
        public var result: Cloudflare.TunnelTunnelWarpConnectorClient
        public let success: Cloudflare.TunnelTunnelWarpConnectorClientResponse.Success

        public init(
            errors: [Cloudflare.TunnelTunnelWarpConnectorClientResponse.Errors],
            messages: [Cloudflare.TunnelTunnelWarpConnectorClientResponse.Messages],
            result: Cloudflare.TunnelTunnelWarpConnectorClient
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelTunnelWarpConnectorClientResponse.Errors],
            messages: [Cloudflare.TunnelTunnelWarpConnectorClientResponse.Messages],
            result: Cloudflare.TunnelTunnelWarpConnectorClient,
            success: Cloudflare.TunnelTunnelWarpConnectorClientResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelTunnelWarpConnectorClientResponse.Success {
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

extension Cloudflare.TunnelTunnelWarpConnectorClientResponse {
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

extension Cloudflare.TunnelTunnelWarpConnectorClientResponse {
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

extension Cloudflare.TunnelTunnelWarpConnectorClientResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelWarpConnectorResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelWarpConnectorResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelWarpConnectorResponseCollection.Messages]
        public var result: [Cloudflare.TunnelWarpConnectorTunnel]
        public let success: Cloudflare.TunnelWarpConnectorResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelWarpConnectorResponseCollection.Errors],
            messages: [Cloudflare.TunnelWarpConnectorResponseCollection.Messages],
            result: [Cloudflare.TunnelWarpConnectorTunnel],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelWarpConnectorResponseCollection.Errors],
            messages: [Cloudflare.TunnelWarpConnectorResponseCollection.Messages],
            result: [Cloudflare.TunnelWarpConnectorTunnel],
            success: Cloudflare.TunnelWarpConnectorResponseCollection.Success,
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

extension Cloudflare.TunnelWarpConnectorResponseCollection.Success {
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

extension Cloudflare.TunnelWarpConnectorResponseCollection {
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

extension Cloudflare.TunnelWarpConnectorResponseCollection {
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

extension Cloudflare.TunnelWarpConnectorResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelWarpConnectorResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelWarpConnectorResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelWarpConnectorResponseSingle.Messages]
        public var result: Cloudflare.TunnelWarpConnectorTunnel
        public let success: Cloudflare.TunnelWarpConnectorResponseSingle.Success

        public init(errors: [Cloudflare.TunnelWarpConnectorResponseSingle.Errors], messages: [Cloudflare.TunnelWarpConnectorResponseSingle.Messages], result: Cloudflare.TunnelWarpConnectorTunnel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelWarpConnectorResponseSingle.Errors],
            messages: [Cloudflare.TunnelWarpConnectorResponseSingle.Messages],
            result: Cloudflare.TunnelWarpConnectorTunnel,
            success: Cloudflare.TunnelWarpConnectorResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelWarpConnectorResponseSingle.Success {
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

extension Cloudflare.TunnelWarpConnectorResponseSingle {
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

extension Cloudflare.TunnelWarpConnectorResponseSingle {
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

extension Cloudflare.TunnelWarpConnectorResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersCompletedUploadAssetsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersCompletedUploadAssetsResponse.Success
        public var result: Cloudflare.WorkersCompletedUploadAssetsResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersCompletedUploadAssetsResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.WorkersCompletedUploadAssetsResponse.Success,
            result: Cloudflare.WorkersCompletedUploadAssetsResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersCompletedUploadAssetsResponse.Success {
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

extension Cloudflare.WorkersCompletedUploadAssetsResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "jwt": jwt.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.WorkersCompletedUploadAssetsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.WorkersCompletedUploadAssetsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var jwt: String?

        public init(jwt: String? = nil) {
            self.jwt = jwt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersUploadAssetsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersUploadAssetsResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersUploadAssetsResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersUploadAssetsResponse.Success {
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

extension Cloudflare.WorkersUploadAssetsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersApiResponseNullResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersApiResponseNullResult.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersApiResponseNullResult.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersApiResponseNullResult.Success {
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

extension Cloudflare.WorkersApiResponseNullResult {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersTagsKvResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersTagsKvResponse.Success
        public var result: [String: String]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: String]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersTagsKvResponse.Success, result: [String: String]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersTagsKvResponse.Success {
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

extension Cloudflare.WorkersTagsKvResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersCreateAssetsUploadSessionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersCreateAssetsUploadSessionResponse.Success
        public var result: Cloudflare.WorkersCreateAssetsUploadSessionResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersCreateAssetsUploadSessionResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.WorkersCreateAssetsUploadSessionResponse.Success,
            result: Cloudflare.WorkersCreateAssetsUploadSessionResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersCreateAssetsUploadSessionResponse.Success {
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

extension Cloudflare.WorkersCreateAssetsUploadSessionResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "buckets": buckets as Any,
                "jwt": jwt.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.WorkersCreateAssetsUploadSessionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.WorkersCreateAssetsUploadSessionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var buckets: [[String]]?
        public var jwt: String?

        public init(buckets: [[String]]? = nil, jwt: String? = nil) {
            self.buckets = buckets
            self.jwt = jwt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespaceListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersNamespaceListResponse.Success
        public var result: [Cloudflare.WorkersNamespaceResponse]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersNamespaceResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersNamespaceListResponse.Success, result: [Cloudflare.WorkersNamespaceResponse]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersNamespaceListResponse.Success {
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

extension Cloudflare.WorkersNamespaceListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespaceSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersNamespaceSingleResponse.Success
        public var result: Cloudflare.WorkersNamespaceResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersNamespaceResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersNamespaceSingleResponse.Success, result: Cloudflare.WorkersNamespaceResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersNamespaceSingleResponse.Success {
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

extension Cloudflare.WorkersNamespaceSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.WorkersApiResponseCommon.Success {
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

extension Cloudflare.WorkersApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
