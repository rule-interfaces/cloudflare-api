public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_38
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import Domain
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Cloudflare.Path.Zone.Hostnames {
    public struct Setting: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let settingId: String
    }
}

extension Cloudflare.Path.Zone.Hostnames {
    public func setting(_ settingId: String) -> Cloudflare.Path.Zone.Hostnames.Setting { .init(contract: contract, zoneId: zoneId, settingId: settingId) }
}

extension Cloudflare.Path.Zone.Hostnames.Setting {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection {
        try await self.contract.zones.hostnames.settings.list(
            zoneId: self.zoneId,
            settingId: self.settingId,
            CloudflareContracts38.Zones.Hostnames.Settings.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }
}

extension Cloudflare.Path.Zone.Hostnames {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let settingId: String
        package let hostname: String
    }
}

extension Cloudflare.Path.Zone.Hostnames {
    public func hostname(_ settingId: String, _ hostname: String) -> Cloudflare.Path.Zone.Hostnames.Hostname { .init(contract: contract, zoneId: zoneId, settingId: settingId, hostname: hostname) }
}

extension Cloudflare.Path.Zone.Hostnames.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse {
        try await self.contract.zones.hostnames.settings.get(zoneId: self.zoneId, settingId: self.settingId, hostname: self.hostname)
    }

    public func replace(value: Cloudflare.TlsCertificatesAndHostnamesValue) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse {
        try await self.contract.zones.hostnames.settings.replace(
            zoneId: self.zoneId,
            settingId: self.settingId,
            hostname: self.hostname,
            CloudflareContracts38.Zones.Hostnames.Settings.Request.Replace(value: value)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete {
        try await self.contract.zones.hostnames.settings.delete(zoneId: self.zoneId, settingId: self.settingId, hostname: self.hostname)
    }
}

extension Cloudflare.Path.Zone {
    public struct Images: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var images: Cloudflare.Path.Zone.Images { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Images {
    public struct V1: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Images {
    public var v1: Cloudflare.Path.Zone.Images.V1 { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Images.V1 {
    public struct Flows: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Images.V1 {
    public var flows: Cloudflare.Path.Zone.Images.V1.Flows { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Images.V1.Flows {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetFlowsGetReply { try await self.contract.zones.images.v1.flows.get(zoneId: self.zoneId) }

    public func replace(
        flows: [CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows],
        version: Int64,
        etag: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetFlowsGetReply {
        try await self.contract.zones.images.v1.flows.replace(zoneId: self.zoneId, CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace(flows: flows, version: version, etag: etag))
    }
}

extension Cloudflare.Path.Zone {
    public struct Intel: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var intel: Cloudflare.Path.Zone.Intel { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Intel {
    public struct Sinkholes: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Intel {
    public var sinkholes: Cloudflare.Path.Zone.Intel.Sinkholes { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Intel {
    public struct Sinkhole: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let sinkholeId: String
    }
}

extension Cloudflare.Path.Zone.Intel {
    public func sinkhole(_ sinkholeId: String) -> Cloudflare.Path.Zone.Intel.Sinkhole { .init(contract: contract, zoneId: zoneId, sinkholeId: sinkholeId) }
}

extension Cloudflare.Path.Zone.Intel.Sinkhole {
    public struct Ingresses: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let sinkholeId: String
    }
}

extension Cloudflare.Path.Zone.Intel.Sinkhole {
    public var ingresses: Cloudflare.Path.Zone.Intel.Sinkhole.Ingresses { .init(contract: contract, zoneId: zoneId, sinkholeId: sinkholeId) }
}

extension Cloudflare.Path.Zone.Intel.Sinkhole.Ingresses {
    public func create(cidr: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesIngressSingleResponse {
        try await self.contract.zones.intel.sinkholes.ingresses.create(
            zoneId: self.zoneId,
            sinkholeId: self.sinkholeId,
            CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Create(cidr: cidr)
        ).body
    }

    public func createReply(
        cidr: String
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply.CreateHeaders, Cloudflare.IntelSinkholesIngressSingleResponse> {
        try await self.contract.zones.intel.sinkholes.ingresses.create(
            zoneId: self.zoneId,
            sinkholeId: self.sinkholeId,
            CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Create(cidr: cidr)
        )
    }
}

extension Cloudflare.Path.Zone.Intel.Sinkhole {
    public struct Ingress: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let sinkholeId: String
        package let ingressId: String
    }
}

extension Cloudflare.Path.Zone.Intel.Sinkhole {
    public func ingress(_ ingressId: String) -> Cloudflare.Path.Zone.Intel.Sinkhole.Ingress { .init(contract: contract, zoneId: zoneId, sinkholeId: sinkholeId, ingressId: ingressId) }
}

extension Cloudflare.Path.Zone.Intel.Sinkhole.Ingress {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesIngressSingleResponse {
        try await self.contract.zones.intel.sinkholes.ingresses.get(zoneId: self.zoneId, sinkholeId: self.sinkholeId, ingressId: self.ingressId)
    }

    public func replace(cidr: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty {
        try await self.contract.zones.intel.sinkholes.ingresses.replace(
            zoneId: self.zoneId,
            sinkholeId: self.sinkholeId,
            ingressId: self.ingressId,
            CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Replace(cidr: cidr)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty {
        try await self.contract.zones.intel.sinkholes.ingresses.delete(zoneId: self.zoneId, sinkholeId: self.sinkholeId, ingressId: self.ingressId)
    }
}

extension Cloudflare.Path.Zone {
    public struct KeylessCertificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var keylessCertificates: Cloudflare.Path.Zone.KeylessCertificates { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.KeylessCertificates {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection {
        try await self.contract.zones.keylessCertificates.list(zoneId: self.zoneId, CloudflareContracts38.Zones.KeylessCertificates.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        certificate: String,
        host: Coder::Coder.Text<Domain::Domain>,
        port: Int64,
        bundleMethod: CloudflareContracts38.Zones.KeylessCertificates.Request.Create.BundleMethod? = nil,
        name: String? = nil,
        tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle {
        try await self.contract.zones.keylessCertificates.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.KeylessCertificates.Request.Create(certificate: certificate, host: host, port: port, bundleMethod: bundleMethod, name: name, tunnel: tunnel)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct LeakedCredentialChecks: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var leakedCredentialChecks: Cloudflare.Path.Zone.LeakedCredentialChecks { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus { try await self.contract.zones.leakedCredentialChecks.get(zoneId: self.zoneId) }

    public func create(enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus {
        try await self.contract.zones.leakedCredentialChecks.create(zoneId: self.zoneId, CloudflareContracts38.Zones.LeakedCredentialChecks.Request.Create(enabled: enabled))
    }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks {
    public struct Detections: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks {
    public var detections: Cloudflare.Path.Zone.LeakedCredentialChecks.Detections { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks.Detections {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetectionCollection {
        try await self.contract.zones.leakedCredentialChecks.detections.list(zoneId: self.zoneId)
    }

    public func create(id: String? = nil, password: String? = nil, username: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetection {
        try await self.contract.zones.leakedCredentialChecks.detections.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request.Create(id: id, password: password, username: username)
        )
    }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks {
    public struct Detection: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let detectionId: String
    }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks {
    public func detection(_ detectionId: String) -> Cloudflare.Path.Zone.LeakedCredentialChecks.Detection { .init(contract: contract, zoneId: zoneId, detectionId: detectionId) }
}

extension Cloudflare.Path.Zone.LeakedCredentialChecks.Detection {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetection {
        try await self.contract.zones.leakedCredentialChecks.detections.get(zoneId: self.zoneId, detectionId: self.detectionId)
    }

    public func replace(id: String? = nil, password: String? = nil, username: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetection {
        try await self.contract.zones.leakedCredentialChecks.detections.replace(
            zoneId: self.zoneId,
            detectionId: self.detectionId,
            CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request.Replace(id: id, password: password, username: username)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicApiResponseCommon {
        try await self.contract.zones.leakedCredentialChecks.detections.delete(zoneId: self.zoneId, detectionId: self.detectionId)
    }
}

extension Cloudflare.Path.Zone {
    public struct LoadBalancers: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var loadBalancers: Cloudflare.Path.Zone.LoadBalancers { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.LoadBalancers {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection {
        try await self.contract.zones.loadBalancers.list(zoneId: self.zoneId, CloudflareContracts38.Zones.LoadBalancers.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset))
    }

    public func create(
        defaultPools: [String],
        fallbackPool: String,
        name: String,
        adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
        countryPools: [String: [String]]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
        networks: [String]? = nil,
        poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
        popPools: [String: [String]]? = nil,
        proxied: Bool? = nil,
        randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
        regionPools: [String: [String]]? = nil,
        rules: [CloudflareContracts38.Zones.LoadBalancers.Request.Create.Rules]? = nil,
        sessionAffinity: CloudflareContracts38.Zones.LoadBalancers.Request.Create.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts38.Zones.LoadBalancers.Request.Create.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.zones.loadBalancers.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.LoadBalancers.Request.Create(
                defaultPools: defaultPools,
                fallbackPool: fallbackPool,
                name: name,
                adaptiveRouting: adaptiveRouting,
                countryPools: countryPools,
                description: description,
                enabled: enabled,
                locationStrategy: locationStrategy,
                networks: networks,
                poolSets: poolSets,
                popPools: popPools,
                proxied: proxied,
                randomSteering: randomSteering,
                regionPools: regionPools,
                rules: rules,
                sessionAffinity: sessionAffinity,
                sessionAffinityAttributes: sessionAffinityAttributes,
                sessionAffinityTtl: sessionAffinityTtl,
                steeringPolicy: steeringPolicy,
                ttl: ttl
            )
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Logpush: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var logpush: Cloudflare.Path.Zone.Logpush { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public var datasets: Cloudflare.Path.Zone.Logpush.Datasets { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush {
    public struct Edge: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public var edge: Cloudflare.Path.Zone.Logpush.Edge { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Edge {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Edge {
    public var jobs: Cloudflare.Path.Zone.Logpush.Edge.Jobs { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Edge.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushInstantLogsJobResponseCollection { try await self.contract.zones.logpush.edge.jobs.list(zoneId: self.zoneId) }

    public func create(fields: String? = nil, filter: String? = nil, sample: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushInstantLogsJobResponseSingle {
        try await self.contract.zones.logpush.edge.jobs.create(zoneId: self.zoneId, CloudflareContracts38.Zones.Logpush.Edge.Jobs.Request.Create(fields: fields, filter: filter, sample: sample))
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public var jobs: Cloudflare.Path.Zone.Logpush.Jobs { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection { try await self.contract.zones.logpush.jobs.list(zoneId: self.zoneId) }

    public func create(
        destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        dataset: CloudflareContracts38.Zones.Logpush.Jobs.Request.Create.Dataset? = nil,
        enabled: Bool? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil,
        frequency: CloudflareContracts38.Zones.Logpush.Jobs.Request.Create.Frequency? = nil,
        kind: String? = nil,
        logpullOptions: String? = nil,
        maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
        maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
        maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
        name: String? = nil,
        outputOptions: Cloudflare.LogpushOutputOptions? = nil,
        ownershipChallenge: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.zones.logpush.jobs.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Logpush.Jobs.Request.Create(
                destinationConf: destinationConf,
                dataset: dataset,
                enabled: enabled,
                filter: filter,
                filterAttackTraffic: filterAttackTraffic,
                frequency: frequency,
                kind: kind,
                logpullOptions: logpullOptions,
                maxUploadBytes: maxUploadBytes,
                maxUploadIntervalSeconds: maxUploadIntervalSeconds,
                maxUploadRecords: maxUploadRecords,
                name: name,
                outputOptions: outputOptions,
                ownershipChallenge: ownershipChallenge
            )
        )
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public struct Ownership: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public var ownership: Cloudflare.Path.Zone.Logpush.Ownership { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Ownership {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushGetOwnershipResponse {
        try await self.contract.zones.logpush.ownership.create(zoneId: self.zoneId, CloudflareContracts38.Zones.Logpush.Ownership.Request.Create(destinationConf: destinationConf))
    }
}

extension Cloudflare.Path.Zone.Logpush.Ownership {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Ownership {
    public var validate: Cloudflare.Path.Zone.Logpush.Ownership.Validate { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Ownership.Validate {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>, ownershipChallenge: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateOwnershipResponse {
        try await self.contract.zones.logpush.ownership.validate.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Logpush.Ownership.Validate.Request.Create(destinationConf: destinationConf, ownershipChallenge: ownershipChallenge)
        )
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public var validate: Cloudflare.Path.Zone.Logpush.Validate { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Validate {
    public struct Destination: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Validate {
    public var destination: Cloudflare.Path.Zone.Logpush.Validate.Destination { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Validate.Destination {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse {
        try await self.contract.zones.logpush.validate.destination.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Logpush.Validate.Destination.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Zone.Logpush.Validate.Destination {
    public struct Exists: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Validate.Destination {
    public var exists: Cloudflare.Path.Zone.Logpush.Validate.Destination.Exists { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Validate.Destination.Exists {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushDestinationExistsResponse {
        try await self.contract.zones.logpush.validate.destination.exists.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Zone.Logpush.Validate {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Validate {
    public var origin: Cloudflare.Path.Zone.Logpush.Validate.Origin { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logpush.Validate.Origin {
    public func create(logpullOptions: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse {
        try await self.contract.zones.logpush.validate.origin.create(zoneId: self.zoneId, CloudflareContracts38.Zones.Logpush.Validate.Origin.Request.Create(logpullOptions: logpullOptions))
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public func dataset(_ datasetId: String) -> Cloudflare.Path.Zone.Logpush.Dataset { .init(contract: contract, zoneId: zoneId, datasetId: datasetId) }
}

extension Cloudflare.Path.Zone.Logpush.Dataset {
    public struct Fields: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Dataset {
    public var fields: Cloudflare.Path.Zone.Logpush.Dataset.Fields { .init(contract: contract, zoneId: zoneId, datasetId: datasetId) }
}

extension Cloudflare.Path.Zone.Logpush.Dataset.Fields {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushFieldResponseCollection {
        try await self.contract.zones.logpush.datasets.fields.get(zoneId: self.zoneId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Zone.Logpush.Dataset {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Zone.Logpush.Dataset {
    public var jobs: Cloudflare.Path.Zone.Logpush.Dataset.Jobs { .init(contract: contract, zoneId: zoneId, datasetId: datasetId) }
}

extension Cloudflare.Path.Zone.Logpush.Dataset.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection {
        try await self.contract.zones.logpush.datasets.jobs.list(zoneId: self.zoneId, datasetId: self.datasetId)
    }
}
