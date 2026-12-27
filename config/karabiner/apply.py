"""Merge the T3 model picker shortcut into both app-managed preferences."""
import argparse
import json
from pathlib import Path
from tempfile import NamedTemporaryFile

home = Path.home()
ke = home / ".config/karabiner/karabiner.json"
t3 = home / ".t3/userdata/keybindings.json"
rule = json.loads(Path(__file__).with_name("t3-model.json").read_text())
binding = {"key": "ctrl+alt+m", "command": "modelPicker.toggle", "when": "!terminalFocus"}


def save(path, data):
    path = path.resolve(strict=True)
    if json.loads(path.read_text()) == data:
        return
    with NamedTemporaryFile("w", dir=path.parent, delete=False) as tmp:
        json.dump(data, tmp, indent=2, ensure_ascii=False)
        tmp.write("\n")
    Path(tmp.name).replace(path)
    print(f"Updated {path}")


parser = argparse.ArgumentParser()
parser.add_argument("action", choices=("prepare", "enable", "disable"))
action = parser.parse_args().action

if action != "disable":
    bindings = json.loads(t3.read_text())
    if not isinstance(bindings, list):
        raise ValueError("Expected a list of T3 keybindings")
    for item in bindings:
        if item["key"] == binding["key"] and item != binding:
            raise ValueError(f"Conflicting T3 shortcut: {item}")
    if bindings.count(binding) > 1:
        raise ValueError("Duplicate model picker shortcut")
    if binding not in bindings:
        if action == "enable":
            raise ValueError("Run make karabiner and test Ctrl+Option+M in T3 first")
        if len(bindings) >= 256:
            raise ValueError("T3 keybinding limit reached")
        bindings.append(binding)
        save(t3, bindings)

if action == "prepare":
    print("Check each T3 environment and test Ctrl+Option+M before make karabiner-enable.")
else:
    config = json.loads(ke.read_text())
    profile, = [p for p in config["profiles"] if p.get("selected")]
    rules = profile.setdefault("complex_modifications", {}).setdefault("rules", [])
    if not isinstance(rules, list):
        raise ValueError("Expected a list of Karabiner rules")
    others = [r for r in rules if r.get("description") != rule["description"]]
    if action == "enable" or rules != others:
        rules[:] = [rule] + others if action == "enable" else others
        save(ke, config)
