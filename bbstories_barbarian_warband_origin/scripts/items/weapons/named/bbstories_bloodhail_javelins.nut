this.bbstories_bloodhail_javelins <- this.inherit("scripts/items/weapons/named/legend_named_heavy_javelin", {
	m = {},

	function create()
	{
		this.legend_named_heavy_javelin.create();
		this.m.ID = "weapon.bbstories_bloodhail_javelins";
		this.m.Name = "Bloodhail Javelins";
		this.m.Description = "Heavy rune-notched javelins bound for a skirmisher who opens men faster than the line can properly close.";
		this.m.Value = 3600;
		this.m.Ammo = 10;
		this.m.AmmoMax = 10;
		this.m.RangeMax = 5;
		this.m.RangeIdeal = 5;
		this.m.StaminaModifier = -9;
		this.m.RegularDamage = 40;
		this.m.RegularDamageMax = 56;
		this.m.ArmorDamageMult = 0.90;
		this.m.DirectDamageMult = 0.50;
		this.m.AdditionalAccuracy = 0;
	}

	function getTooltip()
	{
		local result = this.legend_named_heavy_javelin.getTooltip();
		result.push({
			id = 11,
			type = "text",
			icon = "ui/icons/ammo.png",
			text = "Carries [color=%positive%]10[/color] heavy javelins"
		});
		result.push({
			id = 12,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Hits that deal hitpoint damage inflict [color=%damage%]4[/color] bleeding damage for 2 turns"
		});
		return result;
	}

	function onDamageDealt( _target, _skill, _hitInfo )
	{
		this.legend_named_heavy_javelin.onDamageDealt(_target, _skill, _hitInfo);

		if (_target == null || !_target.isAlive() || _target.isDying() || _target.getCurrentProperties().IsImmuneToBleeding || _hitInfo.DamageInflictedHitpoints <= this.Const.Combat.MinDamageToApplyBleeding || _target.getHitpoints() <= 0)
		{
			return;
		}

		::Legends.Effects.grant(_target, ::Legends.Effect.Bleeding, function(_effect) {
			local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
			if (actor != null && actor.getFaction() == this.Const.Faction.Player)
			{
				_effect.setActor(actor);
			}
			_effect.setDamage(4);
		}.bindenv(this));
	}
});
