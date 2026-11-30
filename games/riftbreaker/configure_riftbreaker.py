"""Render game settings without expanding config values as shell code."""

import json
import os
from pathlib import Path
import re
import sys
from tempfile import NamedTemporaryFile


MANUAL = "riftbreaker.cfg"
MANAGED = "riftbreaker-panel.cfg"
OPEN_BIOMES = ("jungle", "metallic", "acid", "ice", "swamp", "caverns", "desert")
SURVIVAL_BIOMES = ("jungle", "acid", "desert", "magma", "ice", "metallic", "caverns", "swamp", "swamp_lakes")


def choice(env, name, default, allowed):
    value = env.get(name, default)
    if value not in allowed:
        raise ValueError(f"{name} must be one of {', '.join(allowed)}.")
    return value


def config_value(name, value, *, required=False):
    if (not isinstance(value, str) or (required and not value.strip())
            or len(value) > 128 or '"' in value or "\\" in value
            or "//" in value or (value and not value.isprintable())):
        raise ValueError(f"{name} contains an unsupported value.")
    return value


def world_settings(env):
    mode = choice(env, "RB_WORLD", "open", ("open", "story", "survival", "save"))
    if mode == "save":
        return {"mission_save": config_value("RB_SAVE", env.get("RB_SAVE", ""), required=True)}
    difficulty = choice(env, "RB_DIFFICULTY", "normal", ("easy", "normal", "hard", "brutal"))
    if mode == "story":
        return {"campaign": "mp_story/mp_story", "difficulty": f"coop_campaign_{difficulty}"}
    if mode == "survival":
        biome = choice(env, "RB_BIOME", "", ("", *SURVIVAL_BIOMES)) or "jungle"
        return {"campaign": "mp_survival/mp_survival", "mission": f"survival/{biome}",
                "difficulty": f"coop_{difficulty}"}
    biome = choice(env, "RB_BIOME", "", ("", *OPEN_BIOMES)) or "desert"
    return {"campaign": "open/open", "mission": f"campaigns/open/headquarters_{biome}",
            "difficulty": difficulty}


def read_passwords(server):
    path = server / "riftbreaker-secrets.json"
    try:
        with path.open(encoding="utf-8") as stream:
            passwords = json.load(stream)
    except FileNotFoundError:
        return {}
    except (UnicodeError, ValueError) as error:
        raise ValueError("riftbreaker-secrets.json is not valid UTF-8 JSON.") from error
    keys = ("join_password", "rcon_password")
    if not isinstance(passwords, dict) or passwords.keys() - set(keys):
        raise ValueError("riftbreaker-secrets.json accepts join_password and rcon_password.")
    return {setting: config_value(key, passwords[key]) for key, setting in
            zip(keys, ("server_password", "server_rcon_password")) if key in passwords}


def configure(server, env):
    mode = choice(env, "RB_CONFIG_MODE", "panel", ("panel", "manual"))
    network = choice(env, "RB_NETWORK", "direct", ("direct", "steam"))
    disable_steam = "1" if network == "direct" else "0"
    if mode == "manual":
        manual = server / MANUAL
        if not manual.is_file() or not manual.stat().st_size:
            raise ValueError(f"Manual mode requires {MANUAL} in the server directory.")
        lines = manual.read_text(encoding="utf-8-sig")
        overrides = re.findall(r'^\s*set[ \t]+disable_steam[ \t]+"([01])"[ \t]*(?://.*)?$',
                               lines, re.MULTILINE)
        if (overrides or ["0"])[-1] != disable_steam:
            raise ValueError("Manual disable_steam must match RB_NETWORK.")
        return MANUAL

    broadcast = choice(env, "RB_BROADCAST", "0", ("0", "1"))
    if network == "direct" and broadcast == "1":
        raise ValueError("Server browser broadcast requires Steam networking.")
    settings = {
        "app_mode": "server",
        "server_name": config_value("RB_NAME", env.get("RB_NAME", "Riftbreaker LAN Test"), required=True),
        "server_max_players_count": choice(env, "RB_PLAYERS", "4", ("1", "2", "3", "4")),
        "server_pause_game_when_empty": choice(env, "RB_PAUSE_EMPTY", "1", ("0", "1")),
        "server_broadcast_enabled": broadcast,
        "disable_steam": disable_steam,
        **world_settings(env),
        **read_passwords(server),
    }
    with NamedTemporaryFile(dir=server, prefix=".riftbreaker-config-", mode="w",
                            encoding="utf-8", delete=False) as stream:
        pending = Path(stream.name)
        try:
            stream.writelines(f'set {key} "{value}"\n' for key, value in settings.items())
            stream.close()
            pending.replace(server / MANAGED)
        finally:
            pending.unlink(missing_ok=True)
    return MANAGED


if __name__ == "__main__":
    try:
        print(configure(Path(sys.argv[1]), os.environ))
    except (OSError, ValueError) as error:
        sys.exit(f"Riftbreaker configuration failed: {error}")
