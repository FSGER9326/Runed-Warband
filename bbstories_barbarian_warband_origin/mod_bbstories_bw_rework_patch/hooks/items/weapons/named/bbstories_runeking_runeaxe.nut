::BBStoriesBWRP.HooksMod.hook("scripts/items/weapons/named/bbstories_runeking_runeaxe", function(q) {
	q.create = @(__original) function()
	{
		__original();
		this.m.IsAoE = true;
		this.m.Value += 2500;
		this.m.RegularDamage += 12;
		this.m.RegularDamageMax += 18;
		this.m.ArmorDamageMult += 0.20;
		this.m.DirectDamageMult += 0.10;
		this.m.StaminaModifier += 2;
		this.m.FatigueOnSkillUse = this.Math.max(0, this.m.FatigueOnSkillUse - 2);
	}

	q.onEquip = @(__original) function()
	{
		__original();

		local sweep = this.new("scripts/skills/actives/swing");
		if ("setApplyAxeMastery" in sweep)
		{
			sweep.setApplyAxeMastery(true);
		}
		sweep.m.Name = "Rune Sweep";
		sweep.m.Icon = "skills/active_55.png";
		sweep.m.IconDisabled = "skills/active_55_sw.png";
		sweep.m.Overlay = "active_55";
		this.addSkill(sweep);

		this.addSkill(this.new("scripts/skills/effects/bbstories_runeking_resonance_effect"));
	}
});
