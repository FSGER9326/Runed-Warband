this.bbstories_rune_berserker_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_berserker";
		this.m.Name = "Rune of the Berserker";
		this.m.Icon = "rune_sigils/rune_stone_4.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_berserker_trait";
		this.m.TooltipLines = [
			"[color=%positive%]+1[/color] Hitpoints recovered per turn for each active soul rune.",
			"Once per turn, killing an opponent lowers current Fatigue by [color=%positive%]5[/color].",
			"Threshold to receive injuries is [color=%positive%]20%[/color] harder to reach."
		];
	}
});
