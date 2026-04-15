this.bbstories_rune_warrior_king_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_warrior_king";
		this.m.Name = "Rune of the Warrior King";
		this.m.Icon = "rune_sigils/rune_stone_5.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_warrior_king_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+2[/color] Melee and Ranged Skill per weapon specialization, up to [color=%positive%]+8[/color].",
			"Gain [color=%positive%]+1[/color] Melee and Ranged Defense for every two weapon specializations, up to [color=%positive%]+2[/color]."
		];
	}
});
