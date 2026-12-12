#!/usr/bin/env bash
set -euo pipefail

# Run inside your new pack's /dev/ folder after running init-pack.sh
MODRINTH_SLUGS=(
  "hex-casting"
  "irons-spells-n-spellbooks"
  "the-twilight-forest-dungeons-villages"
  "create"
  "mekanism"
  "lootr"
  "waystones"
  "explorify"
  "yungs-better-dungeons"
  "yungs-better-strongholds"
  "yungs-better-mineshafts"
  "yungs-better-nether-fortresses"
  "yungs-better-ocean-monuments"
  "towns-and-towers"
  "when-dungeons-arise"
  "natures-compass"
  "explorers-compass"
  "artifacts"
  "embeddium"
  "ferrite-core"
  "modernfix"
  "entityculling"
  "immediatelyfast"
  "jei"
  "jade"
  "configured-defaults"
  "paxi"
)

CURSEFORGE_SLUGS=(
  "the-twilight-forest"
  "alexs-mobs"
  "alexs-caves"
  "lendercataclysm"
  "naturalist"
  "creeper-overhaul"
  "enderman-overhaul"
  "hexal"
  "moreiotas"
)

for slug in "${MODRINTH_SLUGS[@]}"; do
  echo "=== Adding (Modrinth): $slug ==="
  packwiz modrinth add "$slug" -y || echo "FAILED: $slug" >> failed-mods.txt
done

for slug in "${CURSEFORGE_SLUGS[@]}"; do
  echo "=== Adding (CurseForge): $slug ==="
  packwiz curseforge add "$slug" -y || echo "FAILED: $slug" >> failed-mods.txt
done

packwiz refresh
echo "Done! Check failed-mods.txt if any slug differed."
