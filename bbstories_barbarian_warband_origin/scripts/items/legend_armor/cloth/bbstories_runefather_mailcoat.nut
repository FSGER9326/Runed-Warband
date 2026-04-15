this.bbstories_runefather_mailcoat <- this.inherit("scripts/items/legend_armor/cloth/legend_armor_gambeson_wolf", {
	m = {},
	function create()
	{
		this.legend_armor_gambeson_wolf.create();
		this.m.ID = "legend_armor.body.bbstories_runefather_mailcoat";
		this.m.Name = "Runefather's Mailcoat";
		this.m.Description = "A wolf-lined gambeson reinforced for a war-chief who expects winter, iron and treachery in equal measure.";
		this.m.Value += 900;
		this.m.Condition = 90;
		this.m.ConditionMax = 90;
		this.m.StaminaModifier = -10;
	}
});
