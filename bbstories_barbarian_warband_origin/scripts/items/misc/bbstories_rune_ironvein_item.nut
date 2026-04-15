this.bbstories_rune_ironvein_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_ironvein";
		this.m.Name = "Rune of Ironvein";
		this.m.Icon = "rune_sigils/rune_stone_5.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_ironvein_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+10[/color] Fatigue.",
			"Gain [color=%positive%]+3[/color] Melee Skill when specialized in axes or hammers.",
			"Deal [color=%positive%]+15%[/color] armor damage."
		];
	}
});
