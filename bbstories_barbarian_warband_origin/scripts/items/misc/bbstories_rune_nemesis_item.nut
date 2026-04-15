this.bbstories_rune_nemesis_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_nemesis";
		this.m.Name = "Nemesis Rune";
		this.m.Icon = "rune_sigils/rune_stone_4.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_nemesis_trait";
		this.m.TooltipLines = [
			"Gain combat poise while engaged in melee.",
			"Gain [color=%positive%]+15[/color] Resolve when enemy champions are present.",
		];
	}
});
