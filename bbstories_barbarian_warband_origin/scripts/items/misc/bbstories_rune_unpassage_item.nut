this.bbstories_rune_unpassage_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_unpassage";
		this.m.Name = "Unpassage Rune";
		this.m.Icon = "rune_sigils/rune_stone_2.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_unpassage_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+4[/color] Melee Defense.",
			"Greatly increases [color=%positive%]Threat[/color].",
			"While adjacent to enemies gain [color=%positive%]+6[/color] Resolve.",
			"Recovers [color=%positive%]10[/color] Hitpoints after each battle."
		];
	}
});
