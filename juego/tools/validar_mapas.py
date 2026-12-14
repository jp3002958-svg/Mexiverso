"""Validate authored level collision footprints and grounded assets, independent of room generator."""
from pathlib import Path
import json, math
R=Path(__file__).resolve().parents[1]
load=lambda p:json.loads(p.read_text(encoding='utf-8-sig'))
previous=0
for rn in ['Room1','rm_barranca','rm_templo','rm_alebrijes']:
 room=load(R/f'rooms/{rn}/{rn}.yy');w=room['roomSettings']['Width'];assert w>previous;previous=w
 items=[i for l in room['layers'] for i in l.get('instances',[])]
 solids=set();platforms=[];count=0
 for i in items:
  n=i['objectId']['name']
  if n=='obj_ed_bloque_piedra':
   assert i['scaleX']==i['scaleY']==0.5,(rn,'block scale')
   x,y=i['x'],i['y'];assert x%32==y%32==0
   assert (x,y) not in solids,(rn,'duplicate',x,y)
   solids.add((x,y))
 def hit(x,y,bw=28,bh=44):
  return any((xx,yy) in solids for xx in range(math.floor(x/32)*32,math.ceil((x+bw)/32)*32,32) for yy in range(math.floor(y/32)*32,math.ceil((y+bh)/32)*32,32))
 def support(x,y,bw):
  return all(hit(xx,y,1,1) for xx in range(int(x),int(x+bw)))
 # Check the entire main route, not only its endpoints.
 for x in range(0,w-28,4):assert not hit(x,660) and support(x,704,28),(rn,'blocked route',x)
 assert sum(i['objectId']['name']=='obj_player' for i in items)==1
 assert sum(i['objectId']['name']=='obj_world' for i in items)==1
 assert sum(i['objectId']['name']=='obj_ed_puerta_jefe' for i in items)==1
 ladder_spans=[]
 for i in items:
  n=i['objectId']['name'];x,y=i['x'],i['y']
  if n in ['obj_enemy','obj_player']:
   bw,bh=(32,38) if n=='obj_enemy' else (28,44)
   assert not hit(x,y,bw,bh) and support(x,y+bh,bw),(rn,'actor not grounded',n,x,y)
  if n.startswith('obj_ed_npc_'):assert support(x,y,16),(rn,'npc floating',x,y)
  if n=='obj_ed_escalera':
   bottom=y+32*i['scaleY'];cx=x+16
   assert support(x,bottom,32) and support(x,y,32),(rn,'ladder endpoints',x,y)
   # The only allowed overlap is the 32px top lip, traversed by the climbing code.
   assert not hit(x,y+32,32,bottom-y-32),(rn,'blocked shaft',x,y)
   for dx in [0,32,64]:assert not hit(cx-14+dx,y-44),(rn,'ladder exit',x,y)
   ladder_spans.append((x,y,bottom))
  if n in ['obj_ed_casa','obj_ed_mercado','obj_ed_arbol','obj_ed_columna','obj_ed_guardado','obj_ed_puerta_jefe','obj_ed_antorcha']:
   obj=load(R/i['objectId']['path']);spr=load(R/obj['spriteId']['path']);bw=spr['width']*i['scaleX'];bh=spr['height']*i['scaleY']
   assert support(x,y+bh,bw),(rn,'floating prop',n,x,y)
   if n in ['obj_ed_casa','obj_ed_mercado','obj_ed_arbol','obj_ed_columna']:
    assert not hit(x,y,bw,bh),(rn,'platform intersects scenery',n,x,y)
 # Every raised contiguous platform has a climb connection from the reachable base.
 for y in sorted({y for x,y in solids if y<704}):
  xs=sorted(x for x,yy in solids if yy==y);runs=[]
  for x in xs:
   if not runs or x!=runs[-1][1]:runs.append([x,x+32])
   else:runs[-1][1]+=32
  for a,b in runs:
   assert any(a<=x<b and top==y and bottom==704 for x,top,bottom in ladder_spans),(rn,'unreachable platform',a,y)
 # Detect stale instance creation references and orphan scripts separately from geometry.
 ids={i['name'] for i in items}
 assert {i['name'] for i in room['instanceCreationOrder']}==ids
 for i in items:
  if i['hasCreationCode']:assert (R/f'rooms/{rn}/InstanceCreationCode_{i["name"]}.gml').exists()
 print(f'PASS {rn}: {w}px, {len(solids)} blocks, {len(ladder_spans)} ladders; route, actor footing, scenery and exits checked')
print('PASS: all four authored maps; runtime combat and visual checks are separate.')
