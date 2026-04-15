this.bbstories_rune_deaths_door_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_deaths_door";
		this.m.Name = "Death's Door Rune";
		this.m.Icon = "rune_sigils/rune_stone_3.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_deaths_door_trait";
		this.m.TooltipLines = [
			"[color=%positive%]+15%[/color] damage below [color=%positive%]75%[/color] hitpoints.",
			"Gain extra Resolve and Initiative while wounded.",
		];
	}
});
