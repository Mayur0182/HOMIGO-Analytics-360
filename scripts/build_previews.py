"""Render static dashboard previews from the original HTML's supplied aggregate summary."""
from pathlib import Path
import json
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
ROOT=Path(__file__).resolve().parents[1]
html=(ROOT/"05_power_bi/HOMIGO_Intelligence_Dashboard.html").read_text()
D=json.loads(html.split("const D = ",1)[1].split(";\n",1)[0])
out=ROOT/"docs/assets"; out.mkdir(exist_ok=True)
plt.rcParams.update({"font.family":"DejaVu Sans","font.size":11,"axes.spines.top":False,"axes.spines.right":False,"axes.spines.left":False,"axes.spines.bottom":False,"xtick.color":"#506375","ytick.color":"#506375","text.color":"#142b42"})
navy="#102b43"; teal="#087f80"; blue="#4474a6"; gold="#d99a35"; gray="#edf2f6"
def base(title, subtitle):
 f=plt.figure(figsize=(14,8),facecolor=gray)
 f.patches.append(FancyBboxPatch((.025,.84),.95,.13,boxstyle="round,pad=0.006,rounding_size=0.015",transform=f.transFigure,facecolor=navy,edgecolor="none"))
 f.text(.048,.923,"HOMIGO  /  ANALYTICS 360",color="#b6dce1",fontsize=11,weight="bold")
 f.text(.048,.868,title,color="white",fontsize=25,weight="bold")
 f.text(.974,.817,subtitle,ha="right",fontsize=10,color="#506375")
 f.text(.035,.018,"STATIC AGGREGATE PREVIEW  •  Supplied source snapshot  •  Asking prices, not transactions",fontsize=9,color="#506375")
 return f
def cards(f, pairs):
 for i,(label,value) in enumerate(pairs):
  x=.035+i*.237
  f.patches.append(FancyBboxPatch((x,.67),.223,.125,boxstyle="round,pad=0.006,rounding_size=0.012",transform=f.transFigure,facecolor="white",edgecolor="#dbe4eb"))
  f.text(x+.012,.756,label,fontsize=11,color="#506375")
  f.text(x+.012,.702,value,fontsize=24,weight="bold",color=navy)
def panel(f, rect, title):
 x,y,w,h=rect
 f.patches.append(FancyBboxPatch((x,y),w,h,boxstyle="round,pad=0.006,rounding_size=0.012",transform=f.transFigure,facecolor="white",edgecolor="#dbe4eb",zorder=0))
 f.text(x+.016,y+h-.045,title,fontsize=15,weight="bold")
 a=f.add_axes([x+.15 if w>.46 else x+.11,y+.065,w-(.185 if w>.46 else .15),h-.14]);a.set_zorder(3);a.set_facecolor("white");a.set_axisbelow(True);return a
def bar(a,labels,values,fmt,colors):
 a.barh(range(len(values)),values,color=colors,height=.6)
 a.set_yticks(range(len(labels)),labels);a.invert_yaxis();a.tick_params(length=0)
 a.set_xlim(0,max(values)*1.24);a.set_xticks([])
 for i,v in enumerate(values): a.text(v+max(values)*.025,i,fmt(v),va="center",fontsize=10,weight="bold")
f=base("Executive overview","Pune real estate · six independent fact tables")
k=D["kpis"]
cards(f,[("Cleaned observations",f'{k["total_observations"]:,}'),("Sale asking median","₹1.30 Cr"),("Monthly rent median","₹23,000"),("MahaRERA projects",f'{k["rera_projects_n"]:,}')])
a=panel(f,(.035,.09,.51,.54),"Observation composition")
rows=D["composition"];bar(a,[r["label"].replace("Historical Rentals","Rent benchmark").replace("MahaRERA Projects","MahaRERA") for r in rows],[r["value"] for r in rows],lambda v:f"{v:,}",[navy,teal,blue,gold,"#82a8c0","#9caaba"])
a=panel(f,(.565,.09,.397,.54),"Monthly rent by furnishing")
r=sorted(D["furn_r25"],key=lambda d:d["med_rent"],reverse=True)
bar(a,[x["furnishing"] for x in r],[x["med_rent"] for x in r],lambda v:f"₹{v:,.0f}",[teal,blue,"#8193a3"])
f.savefig(out/"executive-preview.png",dpi=150,facecolor=gray);plt.close(f)
f=base("Market supply & model performance","Reported held-out evaluation · descriptive market snapshot")
cards(f,[("Proposed date extensions",f'{k["rera_extended"]:,}'),("Share of registrations","47.4%"),("Median extension","183 days"),("Haveli registrations","8,312")])
a=panel(f,(.035,.09,.51,.54),"Registered projects by status")
rows=sorted(D["rera_status"],key=lambda x:x["count"],reverse=True)
bar(a,[r["status"].replace("_"," ").title() for r in rows],[r["count"] for r in rows],lambda v:f"{v:,}",[navy,blue,gold,teal,"#8193a3","#aab7c5"])
a=panel(f,(.565,.09,.397,.54),"Reported held-out model scores")
m=D["ml"]; vals=[m["sale_prediction_lakhs"]["Random_Forest"]["R2"],m["sale_prediction_lakhs"]["Gradient_Boosting"]["R2"],m["rental_prediction"]["Random_Forest"]["R2"],m["rera_extension_classification"]["Random_Forest"]["ROC_AUC"]]
bar(a,["Sale RF · R²","Sale GB · R²","Rent RF · R²","RERA RF · AUC"],vals,lambda v:f"{v:.4f}",[navy,blue,teal,gold])
f.savefig(out/"supply-model-preview.png",dpi=150,facecolor=gray);plt.close(f)
