this.bbstories_rune_winterpath_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_winterpath";
		this.m.Name = "Rune of the Winter Path";
		this.m.Icon = "rune_sigils/rune_stone_7.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_winterpath_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+10[/color] Initiative.",
			"Immune to harsh weather debuffs.",
			"Gain [color=%positive%]+10[/color] Melee Defense on the first round of combat."
		];
	}
});
