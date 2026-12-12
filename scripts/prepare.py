import json, pathlib, re, subprocess
root=pathlib.Path(__file__).resolve().parents[1]
sources=root/".sources"
sources.mkdir(exist_ok=True)
for repo,sha in json.loads((root/"pins.json").read_text()).items():
    if not re.fullmatch(r"Qevane-[a-z]+",repo) or not re.fullmatch(r"[0-9a-f]{40}",sha):
        raise ValueError("Invalid source pin")
    path=sources/repo
    if not (path/".git").exists():
        subprocess.run(["git","clone","--no-checkout","https://github.com/tryqevanedevs/"+repo+".git",str(path)],check=True)
    def git(*args):
        return subprocess.check_output(["git","-C",str(path),*args],text=True).strip()
    git("fetch","origin",sha)
    git("checkout","--detach",sha)
    if git("rev-parse","HEAD")!=sha or git("status","--porcelain","--untracked-files=no"):
        raise RuntimeError("Unexpected checkout state: "+repo)
    print(repo,sha)
