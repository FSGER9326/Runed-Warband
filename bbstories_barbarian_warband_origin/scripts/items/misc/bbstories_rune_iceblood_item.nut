this.bbstories_rune_iceblood_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_iceblood";
		this.m.Name = "Rune of Iceblood";
		this.m.Icon = "rune_sigils/rune_stone_4.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_iceblood_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+4[/color] Melee Defense.",
			"Gain [color=%positive%]+4[/color] Ranged Defense.",
			"Gain [color=%positive%]+8[/color] Initiative.",
			"Become immune to harsh weather debuffs."
		];
	}
});
