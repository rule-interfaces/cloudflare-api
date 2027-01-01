#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_35
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Get.route) }
            Self.record("CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.PostQuantum.Tls.Support.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.PostQuantum.Tls.Support.Get.route) }
            Self.record("CloudflareContracts35.Radar.Quality.Iqi.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Quality.Iqi.Summary.Get.route) }
            Self.record("CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts35.Radar.Quality.Speed.Histogram.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Quality.Speed.Histogram.Get.route) }
            Self.record("CloudflareContracts35.Radar.Quality.Speed.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Quality.Speed.Summary.Get.route) }
            Self.record("CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Get.route) }
            Self.record("CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Get.route) }
            Self.record("CloudflareContracts35.Radar.Ranking.Domain.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Ranking.Domain.Get.route) }
            Self.record("CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.Ranking.InternetServices.Top.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Radar.Ranking.InternetServices.Top.Get.route) }
            Self.record("CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts35.Radar.Ranking.Top.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Ranking.Top.Get.route) }
            Self.record("CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.Search.Global.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Search.Global.Get.route) }
            Self.record("CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Get.route) }
            Self.record("CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.Tlds.Performance.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Tlds.Performance.Summary.Get.route) }
            Self.record("CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts35.Radar.Tlds.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Tlds.GetQuery.route) }
            Self.record("CloudflareContracts35.Radar.Tlds.GetTld.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.Tlds.GetTld.route) }
            Self.record("CloudflareContracts35.Radar.TrafficAnomalies.Locations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Radar.TrafficAnomalies.Locations.Get.route) }
            Self.record("CloudflareContracts35.Radar.TrafficAnomalies.GetQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Radar.TrafficAnomalies.GetQuery.route) }
            Self.record("CloudflareContracts35.Radar.TrafficAnomalies.GetUuid.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Radar.TrafficAnomalies.GetUuid.route) }
            Self.record("CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Get.route) }
            Self.record("CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Get.route) }
            Self.record("CloudflareContracts35.Radar.ZeroWire.Briefings.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.ZeroWire.Briefings.GetQuery.route) }
            Self.record("CloudflareContracts35.Radar.ZeroWire.Briefings.GetSlug.route", expected: 2) { Benchmark.consume(CloudflareContracts35.Radar.ZeroWire.Briefings.GetSlug.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Ca.List.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Ca.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Ca.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Ca.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Ca.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Ca.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Ca.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Ca.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Policies.List.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Policies.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Policies.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Policies.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Policies.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Policies.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Policies.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Policies.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Policies.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Policies.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Settings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Settings.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Settings.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Settings.Update.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.UserPolicyChecks.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.UserPolicyChecks.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Access.Apps.RevokeTokens.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Apps.RevokeTokens.route) }
            Self.record("CloudflareContracts35.Zones.Access.Certificates.Settings.List.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.Settings.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts35.Zones.Access.Certificates.Settings.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.Settings.Replace.route)
            }
            Self.record("CloudflareContracts35.Zones.Access.Certificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.Certificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.Certificates.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Certificates.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.Certificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Certificates.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Access.Groups.List.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Groups.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.Groups.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Groups.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.Groups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Groups.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Groups.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Groups.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.Groups.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Groups.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Access.IdentityProviders.List.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.IdentityProviders.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.IdentityProviders.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.IdentityProviders.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.IdentityProviders.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.IdentityProviders.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.IdentityProviders.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.IdentityProviders.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.IdentityProviders.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Access.IdentityProviders.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Create.route)
            }
            Self.record("CloudflareContracts35.Zones.Access.Organizations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Organizations.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.Organizations.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Organizations.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.Organizations.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.Organizations.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.ServiceTokens.List.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.ServiceTokens.List.route) }
            Self.record("CloudflareContracts35.Zones.Access.ServiceTokens.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.ServiceTokens.Create.route) }
            Self.record("CloudflareContracts35.Zones.Access.ServiceTokens.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.ServiceTokens.Get.route) }
            Self.record("CloudflareContracts35.Zones.Access.ServiceTokens.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.ServiceTokens.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Access.ServiceTokens.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Access.ServiceTokens.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Acm.CustomTrustStore.List.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Acm.CustomTrustStore.List.route) }
            Self.record("CloudflareContracts35.Zones.Acm.CustomTrustStore.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Acm.CustomTrustStore.Create.route) }
            Self.record("CloudflareContracts35.Zones.Acm.CustomTrustStore.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Acm.CustomTrustStore.Get.route) }
            Self.record("CloudflareContracts35.Zones.Acm.CustomTrustStore.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Acm.CustomTrustStore.Delete.route) }
            Self.record("CloudflareContracts35.Zones.Acm.TotalTls.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Acm.TotalTls.Get.route) }
            Self.record("CloudflareContracts35.Zones.Acm.TotalTls.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.Acm.TotalTls.Create.route) }
            Self.record("CloudflareContracts35.Zones.ActivationCheck.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.ActivationCheck.Replace.route) }
            Self.record("CloudflareContracts35.Zones.Addressing.RegionalHostnames.List.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Addressing.RegionalHostnames.List.route) }
            Self.record("CloudflareContracts35.Zones.Addressing.RegionalHostnames.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Create.route)
            }
            Self.record("CloudflareContracts35.Zones.Addressing.RegionalHostnames.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Get.route) }
            Self.record("CloudflareContracts35.Zones.Addressing.RegionalHostnames.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Update.route)
            }
            Self.record("CloudflareContracts35.Zones.Addressing.RegionalHostnames.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Delete.route)
            }
            Self.record("CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Create.route) }
            Self.record("CloudflareContracts35.Zones.AiAudit.Robots.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.AiAudit.Robots.Get.route) }
            Self.record("CloudflareContracts35.Zones.AiSecurity.CustomTopics.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.AiSecurity.CustomTopics.Get.route) }
            Self.record("CloudflareContracts35.Zones.AiSecurity.CustomTopics.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.AiSecurity.CustomTopics.Replace.route) }
            Self.record("CloudflareContracts35.Zones.AiSecurity.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.AiSecurity.Settings.Get.route) }
            Self.record("CloudflareContracts35.Zones.AiSecurity.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts35.Zones.AiSecurity.Settings.Replace.route) }
        }
    }
#endif
