public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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
    public struct TunnelActiveAccountRegionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelActiveAccountRegionResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelActiveAccountRegionResponseSingle.Messages]
        public var result: Cloudflare.TunnelActiveAccountRegion
        public let success: Cloudflare.TunnelActiveAccountRegionResponseSingle.Success

        public init(
            errors: [Cloudflare.TunnelActiveAccountRegionResponseSingle.Errors],
            messages: [Cloudflare.TunnelActiveAccountRegionResponseSingle.Messages],
            result: Cloudflare.TunnelActiveAccountRegion
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelActiveAccountRegionResponseSingle.Errors],
            messages: [Cloudflare.TunnelActiveAccountRegionResponseSingle.Messages],
            result: Cloudflare.TunnelActiveAccountRegion,
            success: Cloudflare.TunnelActiveAccountRegionResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelActiveAccountRegionResponseSingle.Success {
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

extension Cloudflare.TunnelActiveAccountRegionResponseSingle {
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

extension Cloudflare.TunnelActiveAccountRegionResponseSingle {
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

extension Cloudflare.TunnelActiveAccountRegionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelAccountRegionResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelAccountRegionResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelAccountRegionResponseCollection.Messages]
        public var result: [Cloudflare.TunnelAccountRegion]
        public let success: Cloudflare.TunnelAccountRegionResponseCollection.Success

        public init(
            errors: [Cloudflare.TunnelAccountRegionResponseCollection.Errors],
            messages: [Cloudflare.TunnelAccountRegionResponseCollection.Messages],
            result: [Cloudflare.TunnelAccountRegion]
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelAccountRegionResponseCollection.Errors],
            messages: [Cloudflare.TunnelAccountRegionResponseCollection.Messages],
            result: [Cloudflare.TunnelAccountRegion],
            success: Cloudflare.TunnelAccountRegionResponseCollection.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelAccountRegionResponseCollection.Success {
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

extension Cloudflare.TunnelAccountRegionResponseCollection {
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

extension Cloudflare.TunnelAccountRegionResponseCollection {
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

extension Cloudflare.TunnelAccountRegionResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRouteResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelHostnameRouteResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelHostnameRouteResponseCollection.Messages]
        public var result: [Cloudflare.TunnelHostnameRoute]
        public let success: Cloudflare.TunnelHostnameRouteResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelHostnameRouteResponseCollection.Errors],
            messages: [Cloudflare.TunnelHostnameRouteResponseCollection.Messages],
            result: [Cloudflare.TunnelHostnameRoute],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelHostnameRouteResponseCollection.Errors],
            messages: [Cloudflare.TunnelHostnameRouteResponseCollection.Messages],
            result: [Cloudflare.TunnelHostnameRoute],
            success: Cloudflare.TunnelHostnameRouteResponseCollection.Success,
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

extension Cloudflare.TunnelHostnameRouteResponseCollection.Success {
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

extension Cloudflare.TunnelHostnameRouteResponseCollection {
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

extension Cloudflare.TunnelHostnameRouteResponseCollection {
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

extension Cloudflare.TunnelHostnameRouteResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRouteResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelHostnameRouteResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelHostnameRouteResponseSingle.Messages]
        public var result: Cloudflare.TunnelHostnameRoute
        public let success: Cloudflare.TunnelHostnameRouteResponseSingle.Success

        public init(errors: [Cloudflare.TunnelHostnameRouteResponseSingle.Errors], messages: [Cloudflare.TunnelHostnameRouteResponseSingle.Messages], result: Cloudflare.TunnelHostnameRoute) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelHostnameRouteResponseSingle.Errors],
            messages: [Cloudflare.TunnelHostnameRouteResponseSingle.Messages],
            result: Cloudflare.TunnelHostnameRoute,
            success: Cloudflare.TunnelHostnameRouteResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelHostnameRouteResponseSingle.Success {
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

extension Cloudflare.TunnelHostnameRouteResponseSingle {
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

extension Cloudflare.TunnelHostnameRouteResponseSingle {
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

extension Cloudflare.TunnelHostnameRouteResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TunnelSubnetResponseSingleNullable: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelSubnetResponseSingleNullable.Errors]
        public var messages: [Cloudflare.TunnelSubnetResponseSingleNullable.Messages]
        public let success: Cloudflare.TunnelSubnetResponseSingleNullable.Success
        public var result: Cloudflare.TunnelSubnetResponseSingleNullable.Result?

        public init(
            errors: [Cloudflare.TunnelSubnetResponseSingleNullable.Errors],
            messages: [Cloudflare.TunnelSubnetResponseSingleNullable.Messages],
            result: Cloudflare.TunnelSubnetResponseSingleNullable.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelSubnetResponseSingleNullable.Errors],
            messages: [Cloudflare.TunnelSubnetResponseSingleNullable.Messages],
            success: Cloudflare.TunnelSubnetResponseSingleNullable.Success,
            result: Cloudflare.TunnelSubnetResponseSingleNullable.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TunnelSubnetResponseSingleNullable.Result.SubnetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare_source": .cloudflareSource
            case "initial_resolved_ip": .initialResolvedIp
            case "warp": .warp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflareSource: "cloudflare_source"
        case .initialResolvedIp: "initial_resolved_ip"
        case .warp: "warp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelSubnetResponseSingleNullable.Result {
    public enum SubnetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflareSource
        case initialResolvedIp
        case warp
        case other(String)
    }
}

extension Cloudflare.TunnelSubnetResponseSingleNullable.Success {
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

extension Cloudflare.TunnelSubnetResponseSingleNullable {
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

extension Cloudflare.TunnelSubnetResponseSingleNullable {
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

extension Cloudflare.TunnelSubnetResponseSingleNullable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var capacity: Cloudflare.TunnelSubnetCapacity?
        public var comment: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isDefaultNetwork: Bool?
        public var name: String?
        public var network: String?
        public var subnetType: Cloudflare.TunnelSubnetResponseSingleNullable.Result.SubnetType?

        public init(
            capacity: Cloudflare.TunnelSubnetCapacity? = nil,
            comment: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isDefaultNetwork: Bool? = nil,
            name: String? = nil,
            network: String? = nil,
            subnetType: Cloudflare.TunnelSubnetResponseSingleNullable.Result.SubnetType? = nil
        ) {
            self.capacity = capacity
            self.comment = comment
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.id = id
            self.isDefaultNetwork = isDefaultNetwork
            self.name = name
            self.network = network
            self.subnetType = subnetType
        }
    }
}

extension Cloudflare.TunnelSubnetResponseSingleNullable {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2OrgHistoryResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors]
        public var result: [Cloudflare.AaaAuditLogsV2Org]
        public var resultInfo: Cloudflare.AaaAuditLogsV2HistoryResultInfo
        public let success: Cloudflare.AaaAuditLogsV2OrgHistoryResponseCollection.Success

        public init(errors: [Cloudflare.Errors], result: [Cloudflare.AaaAuditLogsV2Org], resultInfo: Cloudflare.AaaAuditLogsV2HistoryResultInfo) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors],
            result: [Cloudflare.AaaAuditLogsV2Org],
            resultInfo: Cloudflare.AaaAuditLogsV2HistoryResultInfo,
            success: Cloudflare.AaaAuditLogsV2OrgHistoryResponseCollection.Success
        ) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.AaaAuditLogsV2OrgHistoryResponseCollection.Success {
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

extension Cloudflare.AaaAuditLogsV2OrgHistoryResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2OrgResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors]?
        public var resultInfo: Cloudflare.AaaResultInfo?
        public var success: Bool?
        public var result: [Cloudflare.AaaAuditLogsV2Org]?

        public init(errors: [Cloudflare.Errors]? = nil, resultInfo: Cloudflare.AaaResultInfo? = nil, success: Bool? = nil, result: [Cloudflare.AaaAuditLogsV2Org]? = nil) {
            self.errors = errors
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TrafficAnomalies: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: String
        public var type: String
        public var uuid: String
        @Named("asnDetails")
        public var asnDetails: Cloudflare.TrafficAnomalies.AsnDetails?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("locationDetails")
        public var locationDetails: Cloudflare.Location?
        @Named("originDetails")
        public var originDetails: Cloudflare.TrafficAnomalies.OriginDetails?
        @Named("outageId")
        public var outageId: String?
        @Named("visibleInDataSources")
        public var visibleInDataSources: [String]?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: String,
            type: String,
            uuid: String,
            asnDetails: Cloudflare.TrafficAnomalies.AsnDetails? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locationDetails: Cloudflare.Location? = nil,
            originDetails: Cloudflare.TrafficAnomalies.OriginDetails? = nil,
            outageId: String? = nil,
            visibleInDataSources: [String]? = nil
        ) {
            self.startDate = startDate
            self.status = status
            self.type = type
            self.uuid = uuid
            self.asnDetails = asnDetails
            self.endDate = endDate
            self.locationDetails = locationDetails
            self.originDetails = originDetails
            self.outageId = outageId
            self.visibleInDataSources = visibleInDataSources
        }
    }
}

extension Cloudflare.TrafficAnomalies {
    @Coded(keys: .snake)
    public struct AsnDetails: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var location: Cloudflare.Location?
        public var name: String?

        public init(asn: String, location: Cloudflare.Location? = nil, name: String? = nil) {
            self.asn = asn
            self.location = location
            self.name = name
        }
    }
}

extension Cloudflare.TrafficAnomalies {
    @Coded(keys: .snake)
    public struct OriginDetails: Hashable, Sendable, JSON.Coded {
        public var origin: String
        public var name: String?

        public init(origin: String, name: String? = nil) {
            self.origin = origin
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyCheckResponse2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessPolicyCheckResponse2.Success
        public var result: Cloudflare.Result4?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessPolicyCheckResponse2.Success, result: Cloudflare.Result4?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessPolicyCheckResponse2.Success {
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

extension Cloudflare.AccessPolicyCheckResponse2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum AccessIdentityProviders2: Hashable, Sendable, JSON.Coded {
        indirect case accessAzureAd2(Cloudflare.AccessAzureAD2)
        indirect case accessCentrify2(Cloudflare.AccessCentrify2)
        indirect case accessFacebook2(Cloudflare.AccessFacebook2)
        indirect case accessGithub2(Cloudflare.AccessGithub2)
        indirect case accessGoogle2(Cloudflare.AccessGoogle2)
        indirect case accessGoogleApps2(Cloudflare.AccessGoogleApps2)
        indirect case accessLinkedin2(Cloudflare.AccessLinkedin2)
        indirect case accessOidc2(Cloudflare.AccessOidc2)
        indirect case accessDuo2(Cloudflare.AccessDuo2)
        indirect case accessOkta2(Cloudflare.AccessOkta2)
        indirect case accessOnelogin2(Cloudflare.AccessOnelogin2)
        indirect case accessPingone2(Cloudflare.AccessPingone2)
        indirect case accessSaml2(Cloudflare.AccessSaml2)
        indirect case accessYandex2(Cloudflare.AccessYandex2)
        indirect case accessCloudflare2(Cloudflare.AccessCloudflare2)
        case other(JSON)
    }
}

extension Cloudflare.AccessIdentityProviders2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("duo") { return .accessDuo2(try Cloudflare.AccessDuo2.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cloudflare") { return .accessCloudflare2(try Cloudflare.AccessCloudflare2.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessAzureAd2(try Cloudflare.AccessAzureAD2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessCentrify2(try Cloudflare.AccessCentrify2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessFacebook2(try Cloudflare.AccessFacebook2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGithub2(try Cloudflare.AccessGithub2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogle2(try Cloudflare.AccessGoogle2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogleApps2(try Cloudflare.AccessGoogleApps2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessLinkedin2(try Cloudflare.AccessLinkedin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOidc2(try Cloudflare.AccessOidc2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOkta2(try Cloudflare.AccessOkta2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOnelogin2(try Cloudflare.AccessOnelogin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessPingone2(try Cloudflare.AccessPingone2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessSaml2(try Cloudflare.AccessSaml2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) { return .accessYandex2(try Cloudflare.AccessYandex2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAzureAd2(let value): try Cloudflare.AccessAzureAD2.coder.json(value)
                case .accessCentrify2(let value): try Cloudflare.AccessCentrify2.coder.json(value)
                case .accessFacebook2(let value): try Cloudflare.AccessFacebook2.coder.json(value)
                case .accessGithub2(let value): try Cloudflare.AccessGithub2.coder.json(value)
                case .accessGoogle2(let value): try Cloudflare.AccessGoogle2.coder.json(value)
                case .accessGoogleApps2(let value): try Cloudflare.AccessGoogleApps2.coder.json(value)
                case .accessLinkedin2(let value): try Cloudflare.AccessLinkedin2.coder.json(value)
                case .accessOidc2(let value): try Cloudflare.AccessOidc2.coder.json(value)
                case .accessDuo2(let value): try Cloudflare.AccessDuo2.coder.json(value)
                case .accessOkta2(let value): try Cloudflare.AccessOkta2.coder.json(value)
                case .accessOnelogin2(let value): try Cloudflare.AccessOnelogin2.coder.json(value)
                case .accessPingone2(let value): try Cloudflare.AccessPingone2.coder.json(value)
                case .accessSaml2(let value): try Cloudflare.AccessSaml2.coder.json(value)
                case .accessYandex2(let value): try Cloudflare.AccessYandex2.coder.json(value)
                case .accessCloudflare2(let value): try Cloudflare.AccessCloudflare2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGetResponse2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessGetResponse2.Success
        public var result: Cloudflare.AccessGetResponse2.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessGetResponse2.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessGetResponse2.Success, result: Cloudflare.AccessGetResponse2.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessGetResponse2.Success {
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

extension Cloudflare.AccessGetResponse2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessGetResponse2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var authDomain: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var name: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userSeatExpirationInactiveTime: String?
        public var trustedAccounts: [String]?

        public init(
            authDomain: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            name: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userSeatExpirationInactiveTime: String? = nil,
            trustedAccounts: [String]? = nil
        ) {
            self.authDomain = authDomain
            self.createdAt = createdAt
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.name = name
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.updatedAt = updatedAt
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
            self.trustedAccounts = trustedAccounts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCreateResponse2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessCreateResponse2.Success
        public var result: Cloudflare.AccessCreateResponse2.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCreateResponse2.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessCreateResponse2.Success, result: Cloudflare.AccessCreateResponse2.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessCreateResponse2.Success {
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

extension Cloudflare.AccessCreateResponse2.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "createdAt": createdAt as Any,
                "duration": duration as Any,
                "enabled": enabled as Any,
                "id": id as Any,
                "name": name as Any,
                "tags": tags as Any,
                "updatedAt": updatedAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessCreateResponse2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessCreateResponse2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var enabled: Bool?
        public var id: String?
        public var name: String?
        public var tags: [String: String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            name: String? = nil,
            tags: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.createdAt = createdAt
            self.duration = duration
            self.enabled = enabled
            self.id = id
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseSettings: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.WadPublicSettings
        public let success: Cloudflare.WadPublicResponseSettings.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicSettings, success: Cloudflare.WadPublicResponseSettings.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseSettings.Success {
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

extension Cloudflare.WadPublicResponseSettings {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
