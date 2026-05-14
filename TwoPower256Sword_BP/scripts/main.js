import {
  world,
  EntityComponentTypes,
  EquipmentSlot,
  EntityDamageCause
} from "@minecraft/server";

const SWORD_ID = "let32k:32k_sword";

const DAMAGE_32K_SWORD = 16392;

// Infinite durability: this custom item intentionally has no minecraft:durability component.
// Since it is not damaged by vanilla durability mechanics, it will not break from use.
const INFINITE_DURABILITY = true;

// Set false if you do not want this sword to affect players.
const AFFECT_PLAYERS = true;

function isEntityStillUsable(entity) {
  try {
    return !!entity && entity.isValid;
  } catch {
    return false;
  }
}

function isHolding32kSword(entity) {
  try {
    const equippable = entity.getComponent(EntityComponentTypes.Equippable);
    const item = equippable?.getEquipment(EquipmentSlot.Mainhand);
    return item?.typeId === SWORD_ID;
  } catch {
    return false;
  }
}

world.afterEvents.entityHitEntity.subscribe((event) => {
  const attacker = event.damagingEntity;
  const target = event.hitEntity;

  if (!attacker || attacker.typeId !== "minecraft:player") return;
  if (!isEntityStillUsable(target)) return;
  if (!AFFECT_PLAYERS && target.typeId === "minecraft:player") return;
  if (!isHolding32kSword(attacker)) return;

  try {
    const didDamage = target.applyDamage(DAMAGE_32K_SWORD, {
      cause: EntityDamageCause.entityAttack,
      damagingEntity: attacker
    });

    if (!didDamage && isEntityStillUsable(target)) {
      target.kill();
    }
  } catch {
    try {
      if (isEntityStillUsable(target)) target.kill();
    } catch {
      // Ignore entities that cannot be killed or became invalid during the hit.
    }
  }
});
