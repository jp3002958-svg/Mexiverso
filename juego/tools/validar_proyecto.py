"""Comprobacion estructural; no sustituye compilacion ni pruebas de juego."""
from pathlib import Path
import json,re,sys
root=Path(__file__).resolve().parents[1]
def load(p):return json.loads(re.sub(r",\s*([}\]])",r"\1",p.read_text(encoding="utf-8-sig")))
p=load(root/"mexiverso.yyp");errors=[];names=set();folders={f["folderPath"] for f in p["Folders"]}
for entry in p["resources"]:
 ref=entry["id"];path=root/ref["path"];name=ref["name"]
 if name in names:errors.append("Recurso duplicado: "+name)
 names.add(name)
 if not path.is_file():errors.append("Falta: "+str(path));continue
 d=load(path)
 if d.get("name")!=name:errors.append("Nombre incoherente: "+name)
 if d.get("parent",{}).get("path") not in folders:errors.append("Carpeta inexistente: "+name)
 if d["resourceType"]=="GMSound" and not (path.parent/d["soundFile"]).is_file():errors.append("Audio ausente: "+name)
 if d["resourceType"]=="GMSprite":
  for f in d["frames"]:
   if not (path.parent/(f["name"]+".png")).is_file():errors.append("Frame ausente: "+name)
 if d["resourceType"]=="GMScript" and not path.with_suffix(".gml").is_file():errors.append("Script ausente: "+name)
 def refs(value):
  if isinstance(value,dict):
   rp=value.get("path","")
   if isinstance(rp,str) and rp.endswith(".yy") and not rp.startswith("folders/") and not (root/rp).is_file():errors.append("Referencia ausente en "+name+": "+rp)
   for v in value.values():refs(v)
  elif isinstance(value,list):
   for v in value:refs(v)
 refs(d)
functions=[]
for s in (root/"scripts").rglob("*.gml"):functions+=re.findall(r"function\s+(\w+)\(",s.read_text(encoding="utf-8"))
if len(functions)!=len(set(functions)):errors.append("Funciones duplicadas")
for error in errors:print("ERROR:",error)
print(f"{len(names)} recursos, {len(folders)} carpetas, {len(functions)} funciones; {len(errors)} errores estructurales.")
sys.exit(bool(errors))
