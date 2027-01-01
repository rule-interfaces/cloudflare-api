public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TunnelConfigurationResponse.Success
        public var result: Cloudflare.TunnelConfiguration?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TunnelConfiguration? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.TunnelConfigurationResponse.Success, result: Cloudflare.TunnelConfiguration?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TunnelConfigurationResponse.Success {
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

extension Cloudflare.TunnelConfigurationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum InfraServiceConfig: Hashable, Sendable, JSON.Coded {
        indirect case infraHttpServiceConfig(Cloudflare.InfraHttpServiceConfig)
        indirect case infraTcpServiceConfig(Cloudflare.InfraTcpServiceConfig)
        case other(JSON)
    }
}

extension Cloudflare.InfraServiceConfig {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("http") { return .infraHttpServiceConfig(try Cloudflare.InfraHttpServiceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tcp") { return .infraTcpServiceConfig(try Cloudflare.InfraTcpServiceConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .infraHttpServiceConfig(let value): try Cloudflare.InfraHttpServiceConfig.coder.json(value)
                case .infraTcpServiceConfig(let value): try Cloudflare.InfraTcpServiceConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum CcContainersApplicationResponse: Hashable, Sendable, JSON.Coded {
        indirect case ccScheduledApplication(Cloudflare.CcScheduledApplication)
        indirect case ccDurableObjectApplication(Cloudflare.CcDurableObjectApplication)
        case other(JSON)
    }
}

extension Cloudflare.CcContainersApplicationResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheduling_policy"] == .string("default") { return .ccScheduledApplication(try Cloudflare.CcScheduledApplication.coder.parse(json: json)) }
                if json.isObject && json["scheduling_policy"] == .string("durable_object") { return .ccDurableObjectApplication(try Cloudflare.CcDurableObjectApplication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ccScheduledApplication(let value): try Cloudflare.CcScheduledApplication.coder.json(value)
                case .ccDurableObjectApplication(let value): try Cloudflare.CcDurableObjectApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum CcContainersCreateApplicationRequest: Hashable, Sendable, JSON.Coded {
        indirect case ccContainersCreateScheduledApplicationRequest(Cloudflare.CcContainersCreateScheduledApplicationRequest)
        indirect case ccContainersCreateDurableObjectApplicationRequest(Cloudflare.CcContainersCreateDurableObjectApplicationRequest)
        case other(JSON)
    }
}

extension Cloudflare.CcContainersCreateApplicationRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheduling_policy"] == .string("default") {
                    return .ccContainersCreateScheduledApplicationRequest(try Cloudflare.CcContainersCreateScheduledApplicationRequest.coder.parse(json: json))
                }
                if json.isObject && json["scheduling_policy"] == .string("durable_object") {
                    return .ccContainersCreateDurableObjectApplicationRequest(try Cloudflare.CcContainersCreateDurableObjectApplicationRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ccContainersCreateScheduledApplicationRequest(let value): try Cloudflare.CcContainersCreateScheduledApplicationRequest.coder.json(value)
                case .ccContainersCreateDurableObjectApplicationRequest(let value): try Cloudflare.CcContainersCreateDurableObjectApplicationRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitTracerouteResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.MagicTransitTracerouteResponseCollection.Success
        public var result: [Cloudflare.MagicTransitTargetResult]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.MagicTransitTargetResult]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.MagicTransitTracerouteResponseCollection.Success,
            result: [Cloudflare.MagicTransitTargetResult]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MagicTransitTracerouteResponseCollection.Success {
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

extension Cloudflare.MagicTransitTracerouteResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingLoadBalancerComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection.Success
        public var resultInfo: Cloudflare.LoadBalancingResultInfo
        public var result: [Cloudflare.LoadBalancingLoadBalancer]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.LoadBalancingResultInfo, result: [Cloudflare.LoadBalancingLoadBalancer]) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection.Success,
            resultInfo: Cloudflare.LoadBalancingResultInfo,
            result: [Cloudflare.LoadBalancingLoadBalancer]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
