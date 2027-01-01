public import Cloudflare_Calls_1
public import Cloudflare_Calls_9
public import Cloudflare_Contracts_45
public import Cloudflare_Namespace
public import Cloudflare_Types

extension Cloudflare.Path.Scope.Ruleset.RulesetVersion {
    public struct RuleTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
        package let rulesetVersion: String
        package let ruleTag: String
    }
}

extension Cloudflare.Path.Scope.Ruleset.RulesetVersion {
    public func ruleTag(_ ruleTag: String) -> Cloudflare.Path.Scope.Ruleset.RulesetVersion.RuleTag {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId, rulesetVersion: rulesetVersion, ruleTag: ruleTag)
    }
}

extension Cloudflare.Path.Scope.Ruleset.RulesetVersion.RuleTag {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get {
        try await self.contract.rulesets.versions.byTag.get(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            rulesetVersion: self.rulesetVersion,
            ruleTag: self.ruleTag
        )
    }
}
