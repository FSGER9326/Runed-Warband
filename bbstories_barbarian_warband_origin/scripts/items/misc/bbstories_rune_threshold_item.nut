this.bbstories_rune_threshold_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_threshold";
		this.m.Name = "Rune of the Threshold";
		this.m.Icon = "rune_sigils/rune_stone_1.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_threshold_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+8[/color] Hitpoints.",
			"Greatly increases the chance to survive being struck down.",
			"While below half hitpoints gain [color=%positive%]+5[/color] Melee Defense, [color=%positive%]+5[/color] Ranged Defense and [color=%positive%]+6[/color] Resolve."
		];
	}
});
