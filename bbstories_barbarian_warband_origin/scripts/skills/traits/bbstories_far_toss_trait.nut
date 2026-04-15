this.bbstories_far_toss_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_far_toss";
		this.m.Name = "Far-Toss";
		this.m.Icon = "ui/traits/trait_icon_06.png";
		this.m.Description = "This character has spent years learning how to drop iron over distance, weather and panic without wasting the breath needed for another cast.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/ranged_skill.png", text = "[color=%positive%]+6[/color] Ranged Skill" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/vision.png", text = "Qualifies throwing skills for [color=%positive%]+1[/color] maximum range and lowers their Fatigue cost by [color=%positive%]2[/color]" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/special.png", text = "The range bonus does [color=%negative%]not[/color] stack past [color=%positive%]+1[/color] with Stormcrow" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/special.png", text = "Throwing attacks that deal hitpoint damage inflict [color=%damage%]4[/color] bleeding damage for 2 turns" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.RangedSkill += 6;
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_skill == null || _targetEntity == null)
		{
			return;
		}

		local id = _skill.getID();
		if (id != "actives.throw_axe" && id != "actives.throw_javelin" && id != "actives.throw_spear")
		{
			return;
		}

		if (_targetEntity.getCurrentProperties().IsImmuneToBleeding || _damageInflictedHitpoints <= this.Const.Combat.MinDamageToApplyBleeding || _targetEntity.getHitpoints() <= 0 || !_targetEntity.isAlive())
		{
			return;
		}

		::Legends.Effects.grant(_targetEntity, ::Legends.Effect.Bleeding, function (_effect) {
			local actor = this.getContainer().getActor();
			if (actor != null && actor.getFaction() == this.Const.Faction.Player)
			{
				_effect.setActor(actor);
			}
			_effect.setDamage(4);
		}.bindenv(this));
	}
});
