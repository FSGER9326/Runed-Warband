this.bbstories_rune_of_blackice_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_of_blackice";
		this.m.Name = "Rune of Black Ice";
		this.m.Icon = "skills/status_effect_68.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_of_blackice_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+5[/color] Resolve.",
			"Gain [color=%positive%]+3[/color] Melee Defense.",
			"Greatly increases [color=%positive%]Threat[/color].",
			"Become immune to harsh weather debuffs."
		];
	}
});
