"""Apply subtle groupbar fills from the committed wallpaper palette."""
import json
import os
from pathlib import Path
import re
import subprocess


def options(colors):
    roles = ("surface", "foreground", "muted")
    if any(not re.fullmatch(r"#[0-9A-Fa-f]{6}", colors.get(role, "")) for role in roles):
        raise ValueError("Invalid groupbar theme colors")

    def mix(left, right, amount):
        return "".join(f"{round(int(left[i:i+2], 16) * (1 - amount) + int(right[i:i+2], 16) * amount):02X}"
                       for i in (1, 3, 5))

    # Shade the semantic surface toward black instead of lifting it with text.
    # Selection stays visible through a small fill difference and font weight.
    return {
        "col.active": f"rgba({mix('#000000', colors['surface'], 0.75)}E6)",
        "col.inactive": f"rgba({mix('#000000', colors['surface'], 0.40)}BF)",
        "text_color": f"rgba({colors['foreground'][1:]}FF)",
        "text_color_inactive": f"rgba({colors['muted'][1:]}FF)",
    }


def main():
    state = Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state")
    path = state / "walltheme/current.json"
    if not path.exists() or not os.environ.get("HYPRLAND_INSTANCE_SIGNATURE"):
        return
    values = options(json.loads(path.read_text())["colors"])
    command = (
        'hl.config({group = {groupbar = {'
        f'col = {{active = "{values["col.active"]}", inactive = "{values["col.inactive"]}"}}, '
        f'text_color = "{values["text_color"]}", text_color_inactive = "{values["text_color_inactive"]}"'
        '}}})'
    )
    result = subprocess.run(["hyprctl", "eval", command], capture_output=True, text=True, timeout=5)
    if result.returncode or any(line.strip() != "ok" for line in result.stdout.splitlines() if line.strip()):
        raise RuntimeError(result.stderr.strip() or result.stdout.strip() or "Groupbar theme failed")


if __name__ == "__main__":
    main()
