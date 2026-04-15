this.bbstories_rune_warrior_king_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_warrior_king";
		this.m.Name = "Rune of the Warrior King";
		this.m.Icon = "rune_sigils/rune_stone_5.png";
		this.m.Description = "If one truly seeks a glorious end, one cannot limit himself to a single facet of war.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/special.png", text = "Gain [color=%positive%]+2[/color] Melee and Ranged Skill for each weapon specialization, up to [color=%positive%]+8[/color]." });
		ret.push({ id = 11, type = "text", icon = "ui/icons/melee_defense.png", text = "Gain [color=%positive%]+1[/color] Melee and Ranged Defense for every two weapon specializations, up to [color=%positive%]+2[/color]." });
		return ret;
	}

	function onUpdate( _properties )
	{
		local n = 0;
		if (_properties.IsSpecializedInBows) ++n;
		if (_properties.IsSpecializedInCrossbows) ++n;
		if (_properties.IsSpecializedInThrowing) ++n;
		if (_properties.IsSpecializedInSlings) ++n;
		if (_properties.IsSpecializedInSwords) ++n;
		if (_properties.IsSpecializedInCleavers) ++n;
		if (_properties.IsSpecializedInMaces) ++n;
		if (_properties.IsSpecializedInHammers) ++n;
		if (_properties.IsSpecializedInAxes) ++n;
		if (_properties.IsSpecializedInFlails) ++n;
		if (_properties.IsSpecializedInSpears) ++n;
		if (_properties.IsSpecializedInPolearms) ++n;
		if (_properties.IsSpecializedInDaggers) ++n;
		if (_properties.IsSpecializedInFists) ++n;

		local effective = this.Math.min(4, n);
		local guard = this.Math.min(2, this.Math.floor(effective / 2));
		_properties.MeleeSkill += 2 * effective;
		_properties.RangedSkill += 2 * effective;
		_properties.MeleeDefense += guard;
		_properties.RangedDefense += guard;
	}
});
