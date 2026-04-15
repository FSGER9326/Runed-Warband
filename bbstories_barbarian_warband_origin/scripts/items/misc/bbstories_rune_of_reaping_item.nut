this.bbstories_rune_of_reaping_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_of_reaping";
		this.m.Name = "Rune of Reaping";
		this.m.Icon = "skills/status_effect_79.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_of_reaping_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+10%[/color] Damage.",
			"Gain [color=%positive%]+10%[/color] Armor Damage."
		];
	}
});
