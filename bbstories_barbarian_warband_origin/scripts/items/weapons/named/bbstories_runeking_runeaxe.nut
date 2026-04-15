this.bbstories_runeking_runeaxe <- this.inherit("scripts/items/weapons/named/named_longaxe", {
	m = {},
	function create()
	{
		this.named_longaxe.create();
		this.m.ID = "weapon.bbstories_runeking_runeaxe";
		this.m.Name = "Harrow of the Rune-King";
		this.m.Description = "A rune-cut longaxe made for a war-chief who expects the first rank to be an inconvenience rather than a barrier. The haft hums when blood is near and the edge bites like a sacrificial blade.";
		this.m.Value = 11500;
		this.m.RegularDamage = 88;
		this.m.RegularDamageMax = 114;
		this.m.ArmorDamageMult = 1.35;
		this.m.DirectDamageMult = 0.18;
		this.m.ChanceToHitHead = 25;
		this.m.ShieldDamage = 24;
		this.m.StaminaModifier = -10;
		this.m.IsAoE = true;
		this.m.Icon = "weapons/melee/longaxe_named_05_70x70.png";
		this.m.IconLarge = "weapons/melee/longaxe_named_05.png";
		this.m.ArmamentIcon = "icon_longaxe_01";
	}

	function getTooltip()
	{
		local ret = this.named_longaxe.getTooltip();
		ret.push({ id = 8, type = "text", icon = "ui/icons/action_points.png", text = "Carries [color=%positive%]Rune Hew[/color] at [color=%positive%]4[/color] AP and [color=%positive%]Rune Sweep[/color] at [color=%positive%]6[/color] AP" });
		ret.push({ id = 9, type = "text", icon = "ui/icons/regular_damage.png", text = "Bloodwake deepens direct damage, Ironvein deepens armor damage, and Reaping fattens the killing strokes" });
		return ret;
	}

	function onEquip()
	{
		this.named_longaxe.onEquip();

		::Legends.Actives.grant(this, ::Legends.Active.Chop, function (_skill) {
			_skill.m.Name = "Rune Hew";
			_skill.m.Description = "A quick rune-bright hew that turns the longaxe into a brutal close-range execution tool.";
			_skill.m.ActionPointCost = 4;
			_skill.setFatigueCost(11);
		}.bindenv(this));

		local sweep = this.new("scripts/skills/actives/swing");
		if ("setApplyAxeMastery" in sweep)
		{
			sweep.setApplyAxeMastery(true);
		}
		sweep.m.Name = "Rune Sweep";
		sweep.m.Description = "A broad cleaving sweep that carries the runeaxe through multiple targets in a single hateful arc.";
		sweep.m.ActionPointCost = 6;
		sweep.setFatigueCost(18);
		this.addSkill(sweep);

		this.addSkill(this.new("scripts/skills/effects/bbstories_runeking_resonance_effect"));
	}
});
