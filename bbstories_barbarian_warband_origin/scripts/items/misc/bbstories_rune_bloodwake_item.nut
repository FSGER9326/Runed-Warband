this.bbstories_rune_bloodwake_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_bloodwake";
		this.m.Name = "Rune of Bloodwake";
		this.m.Icon = "rune_sigils/rune_stone_2.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_bloodwake_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+4[/color] Melee Skill.",
			"Gain [color=%positive%]+6[/color] Resolve.",
			"Gain [color=%positive%]+6[/color] Hitpoints.",
			"Gain [color=%positive%]+5%[/color] Direct Damage."
		];
	}
});
