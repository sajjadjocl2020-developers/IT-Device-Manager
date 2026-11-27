<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>IT Device Manager</title>
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@400;500;600&display=swap" rel="stylesheet">
<style>
:root{--bg:#f4f6f5;--surface:#fff;--ink:#15211e;--mute:#5d6b67;--line:#d6dedb;--accent:#0b6e5f;--accent-ink:#fff;--warn:#a85a00;--bad:#a82b2b;--green:#1a7f37;--chip:#e6efec;
box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){--green:#5fd47f;--bg:#101716;--surface:#18211f;--ink:#e6efec;--mute:#9aaaa5;--line:#2b3936;--accent:#3cc2ab;--accent-ink:#06211c;--warn:#e0a050;--bad:#ef8a8a;--chip:#22302d;color-scheme:dark}}
:root[data-theme="dark"]{--green:#5fd47f;--bg:#101716;--surface:#18211f;--ink:#e6efec;--mute:#9aaaa5;--line:#2b3936;--accent:#3cc2ab;--accent-ink:#06211c;--warn:#e0a050;--bad:#ef8a8a;--chip:#22302d;color-scheme:dark}
html{scroll-padding-top:env(safe-area-inset-top,0px)}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:15px/1.5 "IBM Plex Sans",system-ui,-apple-system,"Segoe UI",sans-serif}
header{padding:20px 20px 0;max-width:1000px;margin:0 auto}
h1{font-size:22px;margin:0 0 14px;font-weight:600}
nav{display:flex;gap:4px;border-bottom:1px solid var(--line);overflow-x:auto}
nav button{background:none;border:0;padding:9px 14px;font:inherit;color:var(--mute);cursor:pointer;border-bottom:2px solid transparent;white-space:nowrap}
nav button[aria-selected=true]{color:var(--ink);border-bottom-color:var(--accent);font-weight:500}
main{max-width:1000px;margin:0 auto;padding:20px}
.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:12px;margin-bottom:20px}
.stat{background:var(--surface);border:1px solid var(--line);border-radius:8px;padding:12px 14px}
.stat b{display:block;font-size:26px;font-weight:600}.stat span{color:var(--mute);font-size:13px}
.panel{background:var(--surface);border:1px solid var(--line);border-radius:8px;padding:16px;margin-bottom:16px}
h2{font-size:16px;margin:0 0 12px;font-weight:600}
form{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:12px}
label{display:flex;flex-direction:column;gap:4px;font-size:13px;font-weight:500;color:var(--green)}
.wide{grid-column:1/-1}
input,select,textarea{font:inherit;color:var(--ink);background:var(--bg);border:1px solid var(--line);border-radius:6px;padding:8px 10px;width:100%}
textarea{min-height:80px;resize:vertical}
button.pri,button.sec{font:inherit;border-radius:6px;padding:8px 14px;cursor:pointer;border:1px solid var(--accent)}
button.pri{background:var(--accent);color:var(--accent-ink)}
button.sec{background:none;color:var(--accent);padding:4px 9px;font-size:13px;margin:0 4px 4px 0}
button.sec.danger{color:var(--bad);border-color:var(--bad)}
:focus-visible{outline:2px solid var(--accent);outline-offset:2px}
.tools{display:flex;gap:10px;margin-bottom:12px;flex-wrap:wrap}.tools input{flex:1;min-width:180px}.tools select{width:auto}
.scroll{overflow-x:auto}
table{border-collapse:collapse;width:100%;font-size:14px}
th,td{text-align:left;padding:8px 10px;border-bottom:1px solid var(--line);vertical-align:top}
th{color:var(--green);font-weight:600;font-size:13px;white-space:nowrap}
.chip{display:inline-block;padding:1px 9px;border-radius:99px;background:var(--chip);font-size:12px;white-space:nowrap}
.s-Allocated{color:var(--accent)}.s-Repair{color:var(--warn)}.s-Damage{color:var(--bad)}
.empty{color:var(--mute);padding:16px 4px}
dialog{border:1px solid var(--line);border-radius:10px;background:var(--surface);color:var(--ink);max-width:440px;width:calc(100% - 32px);padding:18px}
dialog::backdrop{background:rgba(0,0,0,.45)}
.hist{font-size:13px;color:var(--mute);margin:6px 0 0;padding-left:18px}
.msg{color:var(--accent);margin:10px 0 0;min-height:20px}
.pick{border:1px solid var(--line);border-radius:6px;max-height:220px;overflow:auto;padding:8px 12px;margin:0}
.pick legend{color:var(--mute);font-size:13px;padding:0 4px}
label.chk{flex-direction:row;align-items:center;gap:8px;color:var(--ink);font-size:14px;padding:4px 0}
.chk input{width:auto}
.stat{border:0;color:#fff}.stat span{color:inherit;opacity:.92}
.chip.s-In,.chip.s-Allocated,.chip.s-Repair,.chip.s-Damage{color:#fff;font-weight:500;padding:2px 10px}
.chip.s-In{background:#15803d}.chip.s-Allocated{background:#7e22ce}.chip.s-Repair{background:#c9ced6;color:#1f1f1f}.chip.s-Damage{background:#e11d1d}
.grid2{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1.7fr) minmax(0,1.3fr);gap:16px}@media (max-width:1100px){.grid2{grid-template-columns:minmax(0,1fr) minmax(0,1.6fr)}.grid2>.pp{grid-column:1/-1}}@media (max-width:700px){.grid2{grid-template-columns:minmax(0,1fr)}}.grid2 .panel{margin:0}
.donut-wrap{display:flex;gap:20px;align-items:center;flex-wrap:wrap}
.donut{width:140px;height:140px;border-radius:50%;display:grid;place-items:center;flex:none}
.donut>div{width:92px;height:92px;border-radius:50%;background:var(--surface);display:grid;place-content:center;text-align:center;font-size:22px;font-weight:600}
.donut small{display:block;font-size:11px;color:var(--mute);font-weight:400}
.legend p{margin:5px 0}.legend i{display:inline-block;width:10px;height:10px;border-radius:50%;margin-right:8px}
.br{display:grid;grid-template-columns:110px 1fr 28px;gap:10px;align-items:center;margin:9px 0;font-size:13px}
.br span{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.br b{text-align:right}
.bt{background:var(--chip);border-radius:99px;height:10px;overflow:hidden}.bt i{display:block;height:100%;border-radius:99px}
.ac{margin:0;padding:7px 0;font-size:13px;display:flex;gap:8px;justify-content:space-between;border-bottom:1px solid var(--line)}.ac span{color:var(--mute);white-space:nowrap}
nav{gap:8px;padding-bottom:12px;border-bottom:1px solid var(--line)}
nav button{color:var(--c);background:color-mix(in srgb,var(--c) 12%,transparent);border:1px solid color-mix(in srgb,var(--c) 40%,transparent);border-radius:8px;padding:8px 18px;font-weight:600}
nav button[aria-selected=true]{background:var(--c);color:#fff;border-color:var(--c);box-shadow:0 2px 6px color-mix(in srgb,var(--c) 45%,transparent)}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]) nav button:not([aria-selected=true]){color:color-mix(in srgb,var(--c) 55%,#fff)}}
:root[data-theme="dark"] nav button:not([aria-selected=true]){color:color-mix(in srgb,var(--c) 55%,#fff)}
.ubar{margin-left:auto;display:flex;align-items:center;gap:10px;font-size:13px;color:var(--mute)}.ubar button{margin:0}
.login{max-width:380px;margin:32px auto}.login .panel{padding:22px}.login h2{text-align:center;font-size:20px;margin-bottom:16px}.login .panel>p{text-align:center}
#nav:empty{display:none}
.brand{display:flex;align-items:center;gap:12px;margin:0 0 14px}.brand h1{margin:0}.brand img{width:48px;height:48px;border-radius:6px;flex:none}
.brand{display:grid;grid-template-columns:1fr auto 1fr;gap:12px;align-items:center;margin:0 0 14px}
.brand img{justify-self:start}
.titles{text-align:center}.titles h1{font-size:26px;margin:0;line-height:1.2;color:var(--accent)}
.titles .sub{font-size:16px;font-weight:500;color:var(--mute);margin-top:2px}
.ubar{margin-left:0;justify-self:end}
@media (max-width:600px){.brand{grid-template-columns:auto 1fr}.ubar{grid-column:1/-1;justify-self:center}}
:root{--row:#eef6f4;--hov:#d6ece6;--thbg:#dcece8}
body{background:linear-gradient(160deg,#e3f1ee 0%,#edf2fa 55%,#f4eefa 100%) fixed;min-height:100vh}
.panel,.stat{box-shadow:0 1px 4px rgba(20,50,45,.10)}
th{background:var(--thbg)}
tr:nth-child(odd) td{background:var(--row)}
tr:hover td{background:var(--hov)}
td,th{border-bottom-color:rgba(120,150,145,.25)}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){--row:#1e2b29;--hov:#27423d;--thbg:#233330}:root:not([data-theme="light"]) body{background:linear-gradient(160deg,#0d1917 0%,#111a24 60%,#16131f 100%) fixed}}
:root[data-theme="dark"]{--row:#1e2b29;--hov:#27423d;--thbg:#233330}:root[data-theme="dark"] body{background:linear-gradient(160deg,#0d1917 0%,#111a24 60%,#16131f 100%) fixed}
.brand{grid-template-columns:minmax(0,1fr) auto minmax(0,1fr);grid-template-areas:"logo titles user"}
.brand img{grid-area:logo}.titles{grid-area:titles;justify-self:center}.ubar{grid-area:user;justify-self:end}
@media (max-width:600px){.brand{grid-template-columns:1fr auto;grid-template-areas:"logo user" "titles titles"}.titles{width:100%}.titles h1{font-size:22px}}
th{background:#15803d;color:#fff}
tr.grp td{background:var(--hov)!important;font-weight:600}
@media print{nav,#nav,.noprint,.ubar{display:none!important}body{background:#fff}th{background:#15803d!important;color:#fff!important;-webkit-print-color-adjust:exact;print-color-adjust:exact}}
tr:nth-child(odd) td{background:var(--surface)}
tr:hover td{background:var(--hov)}
.paper{background:#fff;color:#111;border:1px solid #cfd8d5;border-radius:6px;padding:22px 24px;box-shadow:0 2px 8px rgba(0,0,0,.12)}
.paper .p1{text-align:center;font-size:22px;font-weight:700;color:#14532d}
.paper .p2{text-align:center;font-size:15px;font-weight:600;margin:2px 0 14px}
.paper .pmeta{display:flex;justify-content:space-between;gap:12px;flex-wrap:wrap;font-size:13px;margin-bottom:12px}
.paper table td{background:#fff!important;color:#111}
.paper .psign{display:flex;justify-content:space-between;margin-top:60px;font-size:13px}
.paper .psign span{border-top:1px solid #111;padding-top:4px;min-width:150px;text-align:center}
dialog{max-height:92vh;overflow:auto}
.paper th{background:#fff;color:#111;border:1px solid #111;font-size:14px}
.paper td{border:1px solid #111;font-size:14px}
.paper .p2{font-weight:400;margin-bottom:18px}
.paper .pmeta{font-size:14px}
.paper .psign span{border-top:0;min-width:0;padding-top:0}
.paper .phead{display:grid;grid-template-columns:64px 1fr 64px;align-items:center;margin-bottom:16px}
.paper .phead img{width:56px;height:56px;border-radius:4px}
.paper .phead .p2{margin-bottom:0}
.paper .pm2{display:flex;justify-content:space-between;gap:12px;font-size:14px;margin-bottom:12px}
.dwrap{position:relative;display:block}
.dwrap .dtxt{padding-right:42px}
.dcal{position:absolute;right:0;top:0;bottom:0;width:40px;display:grid;place-items:center;color:var(--green);cursor:pointer}
.dcal .dpick{position:absolute;inset:0;width:100%;height:100%;opacity:0;cursor:pointer;border:0;padding:0;margin:0}
.dcal .dpick::-webkit-calendar-picker-indicator{position:absolute;inset:0;width:100%;height:100%;cursor:pointer}
body.lg{--surface:#fff;--ink:#15211e;--mute:#5d6b67;--line:#d6dedb;--bg:#f4f6f5;--green:#15803d;--accent:#0b6e5f;--bad:#c62828;--accent-ink:#fff;color-scheme:light;background:linear-gradient(160deg,#e3f1ee 0%,#edf2fa 55%,#f4eefa 100%) fixed!important}
body.lg header{display:none}
.lbg{position:fixed;inset:0;z-index:-1;overflow:hidden}.lbg svg{width:100%;height:100%;display:block}
.lhero{text-align:center;margin:26px 0 18px}
.lhero h1{margin:0;font-size:34px;line-height:1.15;color:#14532d;font-weight:700}
.lhero .lsub{font-size:21px;font-weight:600;color:#c62828;margin:4px 0 16px}
.lhero .llogo{width:96px;height:96px;border-radius:16px;background:#fff;box-shadow:0 6px 18px rgba(20,60,45,.22)}
body.lg .login{margin:0 auto 32px}
body.lg .login .panel{position:relative;overflow:hidden;border:0;border-radius:14px;background:rgba(255,255,255,.93);box-shadow:0 10px 30px rgba(20,60,45,.18);padding:28px 24px 22px}
body.lg .login .panel::before{content:"";position:absolute;left:0;right:0;top:0;height:6px;background:linear-gradient(90deg,#e11d1d,#f59e0b,#15a34a)}
body.lg .login h2{color:#14532d}
body.lg .login button.pri{background:linear-gradient(90deg,#15803d,#0e9f6e);border-color:#15803d;color:#fff;padding:10px 14px;font-weight:600;border-radius:8px}
body.lg .login input:focus{outline:2px solid #15a34a;border-color:#15a34a}
.panel>h2{background:linear-gradient(90deg,var(--tc,#15803d),color-mix(in srgb,var(--tc,#15803d) 65%,#fff));color:#fff;text-align:center;margin:-16px -16px 16px;padding:11px 14px;border-radius:8px 8px 0 0;font-size:16px;font-weight:600;letter-spacing:.3px}
.login .panel>h2{background:none;color:#14532d;margin:0 0 16px;padding:0;border-radius:0;letter-spacing:0;font-size:20px}
button.sec.edit{background:#15803d;color:#fff;border-color:#15803d}
button.sec.del{background:#e60000;color:#fff;border-color:#e60000}
.vwrap{overflow-x:auto;padding-bottom:4px}
.vb{display:flex;gap:16px;justify-content:space-evenly;min-width:max-content;padding:4px 8px 0}
.vc{width:72px;display:flex;flex-direction:column;align-items:center}
.vtop{height:200px;width:100%;display:flex;flex-direction:column;justify-content:flex-end;align-items:center;border-bottom:2px solid var(--line);background:repeating-linear-gradient(to top,transparent 0,transparent 49px,rgba(120,150,145,.2) 49px,rgba(120,150,145,.2) 50px)}
.vv{font-weight:700;font-size:14px;margin-bottom:4px}
.vbar{width:78%;border-radius:8px 8px 0 0;box-shadow:0 3px 8px rgba(0,0,0,.18)}
.vl{margin-top:8px;font-size:12px;font-weight:600;text-align:center;max-width:72px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
button.sec.edit:hover{background:#116a30}
nav button[data-t="Category"]{background:linear-gradient(135deg,#d00000,#1a0000);color:#fff!important;border-color:#4a0000}
nav button[data-t="Category"][aria-selected=true]{background:linear-gradient(135deg,#d00000,#1a0000);color:#fff!important;border-color:#4a0000;box-shadow:0 2px 6px rgba(160,0,0,.5),0 0 0 3px rgba(160,0,0,.3)}
#view[data-t="Category"] .panel>h2{background:linear-gradient(90deg,#c00000,#1a0000)}
.panel.rs>h2,.panel.ri>h2{background:linear-gradient(90deg,#c00000,#1a0000)}
.panel.ma>h2{background:linear-gradient(90deg,#ea6a0a,color-mix(in srgb,#ea6a0a 65%,#fff))}
.panel.dt>h2{background:linear-gradient(90deg,#7e22ce,color-mix(in srgb,#7e22ce 65%,#fff));color:#fff}
.vb.vt{display:grid;grid-auto-flow:column;grid-auto-columns:minmax(0,110px);gap:8px;justify-content:space-evenly;min-width:0;padding:4px 4px 0}
.vb.vt .vc{width:auto;min-width:0}
.vb.vt .vl{max-width:100%;white-space:normal;word-break:break-word;font-size:11px;line-height:1.15}
.vb.vt .vbar{width:68%}
button.sec.del:hover{background:#c40000}
.catbar{display:flex;gap:10px;flex-wrap:wrap;margin-bottom:8px}.catbar button{padding:8px 16px;font-size:14px;margin:0}
button.sec.view{background:#2563eb;color:#fff;border-color:#2563eb;padding:5px 14px}button.sec.view:hover{background:#1d4fc4}
.vm{display:grid;grid-template-columns:repeat(12,minmax(0,1fr));gap:6px;padding:4px 4px 0}
.vm .vc{width:auto;min-width:0}
.vm .vv{font-size:12px;color:var(--ink)}
.vm .vbar{width:70%}
.vm .vl{max-width:100%;white-space:normal;line-height:1.15;font-size:12px}
.vm .vl small{display:block;font-size:10px;font-weight:400;color:var(--mute)}
.rvbar{display:flex;align-items:center;gap:8px;margin-bottom:10px}.rvbar .rvact{margin-left:auto;display:flex;gap:8px}.rvbar .rmsg{color:var(--mute);font-size:13px}.rvbar button{padding:7px 16px;font-size:14px;margin:0}
.paper .p3{text-align:center;font-size:14px;font-weight:600;margin-top:2px;color:#333}
.paper .pf{text-align:center;font-size:12px;color:#555;margin:-6px 0 12px}
.paper.rpt th{background:#15803d;color:#fff;border-color:#15803d}
.paper tr.grp td{background:#d6ece6!important;font-weight:600;color:#111}
@media print{body.pv header,body.pv main{display:none!important}body.pv{background:#fff!important}body.pv dialog{position:static!important;max-height:none!important;overflow:visible!important;width:100%!important;max-width:none!important;border:0!important;padding:0!important;box-shadow:none!important;background:#fff!important}body.pv dialog::backdrop{display:none}body.pv .paper{border:0;box-shadow:none;padding:0}.paper tr.grp td,.paper.rpt th{-webkit-print-color-adjust:exact;print-color-adjust:exact}}
.vc[onclick]{cursor:pointer}.vc[onclick]:hover .vbar{filter:brightness(1.2)}.vc[onclick]:hover .vl{text-decoration:underline}
.chip.rolechip{background:#0f766e;color:#fff;font-size:11px;font-weight:600;padding:1px 9px}
.urow{cursor:pointer}
.ss{position:relative;width:100%}
.ssh{position:absolute!important;opacity:0;pointer-events:none;width:1px!important;height:1px!important;left:0;bottom:0;padding:0!important;border:0!important}
.ssb{display:block;width:100%;text-align:left;font:inherit;color:var(--ink);background:var(--bg);border:1px solid var(--line);border-radius:6px;padding:8px 32px 8px 10px;cursor:pointer;position:relative;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin:0}
.ssb::after{content:"";position:absolute;right:12px;top:50%;width:7px;height:7px;border-right:2px solid var(--mute);border-bottom:2px solid var(--mute);transform:translateY(-70%) rotate(45deg)}
.ssb.ssph{color:var(--mute)}
.ssp{position:absolute;left:0;right:0;top:calc(100% + 4px);z-index:60;background:var(--surface);border:1px solid var(--line);border-radius:8px;box-shadow:0 8px 24px rgba(0,0,0,.2);padding:8px}
.ssp .ssi{width:100%;margin-bottom:6px}
.ssl{max-height:220px;overflow:auto}
.sso{padding:7px 10px;border-radius:6px;cursor:pointer;font-size:14px;color:var(--ink)}
.sso:hover{background:var(--hov)}.sso.sel{font-weight:700}
.sse{padding:8px 10px;color:var(--mute);font-size:13px}
header,main{max-width:1500px!important}
.selc{position:sticky;right:0;background:var(--surface);box-shadow:-3px 0 5px rgba(0,0,0,.08);text-align:center}
th.selc{background:#15803d}
td.selc input,th.selc input{width:18px;height:18px;cursor:pointer}
.afbar{display:flex;gap:12px;flex-wrap:wrap;align-items:flex-end;margin-bottom:12px}
.afbar label{flex:1;min-width:200px;max-width:320px}
.afbar button{margin:0 0 2px}
#cur-wrap table{border-collapse:collapse;width:100%}
#cur-wrap th,#cur-wrap td{border:1px solid rgba(120,140,135,.5);white-space:nowrap;padding:5px 8px;font-size:12px}
#cur-wrap td button.sec{font-size:11.5px}
#cur-wrap table{width:auto}
#cur-wrap th,#cur-wrap td{padding:5px 6px}
#cur-wrap th:nth-child(1),#cur-wrap td:nth-child(1),#cur-wrap th:nth-child(2),#cur-wrap td:nth-child(2),#cur-wrap th:nth-child(10),#cur-wrap td:nth-child(10){padding-left:3px;padding-right:3px}
#cur-wrap th:last-child,#cur-wrap td:last-child{text-align:right;padding-right:16px}
#cur-wrap td button.sec{padding:2px 8px;font-size:12px;margin:0 0 0 6px}
.afsum{margin:0 0 10px;padding:9px 12px;border-radius:8px;background:var(--hov);font-size:14px;color:var(--ink)}
.pie{display:flex;gap:16px;align-items:center;justify-content:center;flex-wrap:wrap}
.panel.pp>h2{background:linear-gradient(90deg,#15803d,color-mix(in srgb,#15803d 65%,#fff))}
#view[data-t="Allocation"] th{background:#ea6a0a}
#view[data-t="Inventory"] th{background:#7e22ce}
#view[data-t="Inventory"] table{font-size:12.5px}
#view[data-t="Inventory"] th{font-size:12px}
#view[data-t="Inventory"] th,#view[data-t="Inventory"] td{padding:4px 7px}
#view[data-t="Inventory"] td button.sec{padding:1px 7px;font-size:12px;margin:0 3px 2px 0}
#view[data-t="Inventory"] .chip{padding:1px 8px;font-size:11px}
#view[data-t="Inventory"] td input[type=checkbox],#view[data-t="Inventory"] th input[type=checkbox]{width:15px;height:15px}
.vb.vi .vtop{height:290px}
.vin{writing-mode:vertical-rl;transform:rotate(180deg);white-space:nowrap;font-size:12px;font-weight:700;letter-spacing:.3px}
.vb.vi .vbar{display:flex;align-items:center;justify-content:center;overflow:hidden;width:70%}
.vbar .vin{color:#fff;text-shadow:0 1px 2px rgba(0,0,0,.35)}
.vin.out{margin-bottom:4px}
.rlink{color:#4f46e5;font-weight:700;text-decoration:underline;cursor:pointer}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]) .rlink{color:#a5a0ff}}
.pm{position:relative}
.pbtn{display:flex;align-items:center;gap:8px;background:var(--surface);border:1px solid var(--line);border-radius:999px;padding:4px 12px 4px 4px;cursor:pointer;font:inherit;color:var(--ink);margin:0}
.pav{display:grid;place-items:center;width:28px;height:28px;border-radius:50%;background:#15803d;color:#fff;font-weight:700;font-size:13px}
.pnm{font-weight:600;max-width:140px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.pcar{font-size:11px;color:var(--mute)}
.pdrop{position:absolute;right:0;top:calc(100% + 6px);min-width:210px;background:var(--surface);border:1px solid var(--line);border-radius:10px;box-shadow:0 10px 28px rgba(0,0,0,.22);padding:6px;z-index:120;display:flex;flex-direction:column}
.pdrop[hidden]{display:none}
.pdrop button{background:none;border:0;text-align:left;font:inherit;color:var(--ink);padding:9px 12px;border-radius:7px;cursor:pointer;margin:0}
.pdrop button:hover{background:var(--hov)}
.pdrop .plo{color:#e11d1d;font-weight:600}
.phd{padding:8px 12px 10px;border-bottom:1px solid var(--line);margin-bottom:4px;display:flex;flex-direction:column;align-items:flex-start;gap:4px}
.kv{width:100%}.kv th{width:38%;text-align:left}
.permlist{display:grid;grid-template-columns:1fr 1fr;gap:4px 12px;font-size:14px}
.permlist .pon{color:var(--ink)}.permlist .pon span{color:#15803d;font-weight:700}
.permlist .poff{color:var(--mute)}.permlist .poff span{color:#e11d1d}
.setrow{display:flex;align-items:center;justify-content:space-between;padding:10px 4px;font-size:15px}
label.sw{position:relative;display:inline-block;width:48px;height:26px;margin:0}
.sw input{opacity:0;width:0;height:0}
.sw .sl{position:absolute;inset:0;background:#b6c2be;border-radius:26px;cursor:pointer;transition:background .2s}
.sw .sl::before{content:"";position:absolute;height:20px;width:20px;left:3px;top:3px;background:#fff;border-radius:50%;transition:transform .2s;box-shadow:0 1px 3px rgba(0,0,0,.3)}
.sw input:checked+.sl{background:#15803d}.sw input:checked+.sl::before{transform:translateX(22px)}
.pwgrid{display:grid;grid-template-columns:1fr 1.3fr;gap:22px}
.pwrules{background:var(--hov);border-radius:10px;padding:12px 14px;font-size:13px;color:var(--ink)}
.pwrules h4{margin:0 0 8px;font-size:14px}.pwrules ul{margin:0;padding-left:18px}.pwrules li{margin:6px 0}
.pwform{display:grid;gap:10px}
@media (max-width:640px){.pwgrid{grid-template-columns:1fr}}
.aatbl{width:100%;border-collapse:collapse}
.aatbl th{background:#eef0ff;color:#4f46e5;font-size:11px;letter-spacing:.6px;text-transform:uppercase;text-align:left;padding:12px 14px;border:0}
.aatbl td{padding:12px 14px;border:0;border-bottom:1px solid var(--line);vertical-align:middle;background:var(--surface)!important}
.aatbl tr:hover td{background:var(--hov)!important}
.aas{display:flex;align-items:center;gap:12px}
.aav{display:grid;place-items:center;width:38px;height:38px;border-radius:50%;color:#fff;font-weight:700;font-size:13px;flex:none}
.aan{color:#2563eb;font-weight:600;cursor:pointer}.aan:hover{text-decoration:underline}
.aasub{font-size:12px;color:var(--mute)}
.aab{display:inline-block;padding:3px 12px;border-radius:999px;font-size:12px;font-weight:600;white-space:nowrap}
.aah{min-width:300px}.aah div{display:flex;justify-content:space-between;gap:24px;font-size:13px;line-height:1.7;text-transform:uppercase}
.aah .aam{text-transform:none;color:var(--mute);font-size:12px}
.aat{text-align:right;font-weight:700;font-size:16px}
.vbtn{display:inline-flex;align-items:center;gap:6px;background:var(--surface);border:1px solid #4f46e5;color:#4f46e5;border-radius:8px;padding:5px 12px;font:inherit;font-size:13px;cursor:pointer;margin:0}
.vbtn:hover{background:#eef0ff}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]) .aatbl th{background:#262b52;color:#b4b0ff}:root:not([data-theme="light"]) .aan{color:#7db2ff}:root:not([data-theme="light"]) .vbtn{color:#b4b0ff;border-color:#8c88ff}}
:root[data-theme="dark"] .aatbl th{background:#262b52;color:#b4b0ff}:root[data-theme="dark"] .aan{color:#7db2ff}:root[data-theme="dark"] .vbtn{color:#b4b0ff;border-color:#8c88ff}
.paper .aait{display:flex;justify-content:space-between;gap:20px;text-transform:uppercase;font-size:12px;line-height:1.7}
body:not(.lg){padding-left:240px}
body.lg .side{display:none}
.side{position:fixed;left:0;top:0;bottom:0;width:230px;background:var(--surface);border-right:1px solid var(--line);padding:18px 12px;overflow-y:auto;z-index:90;box-shadow:2px 0 10px rgba(20,50,45,.06)}
.sidehd{font-size:11px;font-weight:700;letter-spacing:1.2px;text-transform:uppercase;color:var(--mute);padding:0 10px 10px}
.side nav{display:flex;flex-direction:column;flex-wrap:nowrap;gap:7px;padding:0;margin:0;border:0!important;background:none;box-shadow:none;overflow:visible}
.side nav button{width:100%;text-align:left;padding:12px 16px;border-radius:10px;font-size:15px}
.side nav button[aria-selected=true]{transform:translateX(4px)}
@media (max-width:860px){
  body:not(.lg){padding-left:0}
  .side{position:static;width:auto;border-right:0;border-bottom:1px solid var(--line);padding:8px 10px;box-shadow:none}
  .sidehd{display:none}
  .side nav{flex-direction:row;overflow-x:auto;gap:6px}
  .side nav button{width:auto;white-space:nowrap;padding:9px 14px}
  .side nav button[aria-selected=true]{transform:none}
}
@media print{.side{display:none!important}body{padding-left:0!important}}
body:not(.lg){padding-left:220px}
.side{width:220px;padding:0}
.sidehd{padding:12px 14px 8px}
.side nav{gap:0}
.side nav button{border-radius:0;padding:9px 14px;font-size:14px;margin:0}
.side nav button[aria-selected=true]{transform:none}
header,main{max-width:none!important;margin:0!important}
main{padding:16px 18px 20px 0}
header{padding-left:12px}
header{padding-top:6px}
.brand{margin-bottom:4px!important}
main{padding-top:6px}
header{position:fixed;top:0;left:0;right:0;z-index:100;height:58px;padding:0 14px!important;display:flex;align-items:center;background:var(--surface);border-bottom:1px solid var(--line);box-shadow:0 2px 8px rgba(20,50,45,.08)}
header .brand{width:100%;margin:0!important;gap:10px}
header .brand img{width:40px;height:40px}
.titles h1{font-size:21px;line-height:1.15}
.titles .sub{font-size:13px;margin-top:0}
.pbtn{padding:3px 10px 3px 3px;font-size:14px}.pav{width:26px;height:26px;font-size:12px}
body:not(.lg){padding-top:58px}
.side{top:58px}
main{padding-top:8px}
@media (max-width:860px){.side{top:auto}}
@media (max-width:600px){header{height:52px}header .brand{grid-template-columns:auto minmax(0,1fr) auto;grid-template-areas:"logo titles user";gap:6px}header .brand img{width:34px;height:34px}.titles h1{font-size:16px}.titles .sub{font-size:11px}.pnm{display:none}.pbtn{padding:3px 8px 3px 3px}body:not(.lg){padding-top:52px}}
@media (max-width:860px){body:not(.lg){padding-left:0}.side{width:auto;padding:6px 8px}.side nav{flex-direction:row;gap:6px}.side nav button{border-radius:8px;padding:9px 14px}main{padding:14px 12px 20px}}
@media (min-width:861px){body:not(.lg){padding-left:160px}.side{width:160px}.sidehd{padding:10px 10px 6px}.side nav button{padding:9px 10px;font-size:13.5px}main{padding-right:8px}}
.scroll th,.scroll td{padding-left:7px;padding-right:7px}
#ap-wrap table{border-collapse:collapse;width:100%}
#ap-wrap .aatbl th{white-space:nowrap;padding:7px 6px;font-size:10.5px}
#ap-wrap .aatbl td{white-space:nowrap;padding:4px 6px;font-size:12px}
#ap-wrap .aatbl .aab{padding:1px 8px;font-size:11px}
.paper .p3,.paper .pf{white-space:pre-wrap}
#view[data-t="Inventory"] td.actc{white-space:nowrap}
#view[data-t="Inventory"] td.actc>div{display:flex;gap:4px;align-items:center;margin:1px 0}
#view[data-t="Inventory"] td.actc button.sec{margin:0}
#view[data-t="Inventory"] td.holdc{min-width:200px;white-space:nowrap}
.rvh{display:grid;grid-template-columns:1fr 1fr;gap:8px 24px;margin:4px 0 12px;font-size:14px;padding:10px 12px;border-radius:8px;background:var(--hov)}
.rvh span{color:var(--mute);margin-right:8px}.rvh b{color:var(--ink)}
#cur-wrap tr.gf td{border-top:2px solid #f9b872}
#cur-wrap tr.gl td{border-bottom:2px solid #f9b872}
#cur-wrap tr.g td:first-child{border-left:2px solid #f9b872}
#cur-wrap tr.g td:last-child{border-right:2px solid #f9b872}
#cur-wrap tr.gsp td{border:0!important;padding:0!important;height:7px;background:transparent!important}
#ap-bar{flex-wrap:nowrap;gap:10px;align-items:flex-end}
#ap-bar label{flex:1 1 0;min-width:0;max-width:210px}
#ap-bar label:first-child{flex:0 1 135px}
#ap-bar button{white-space:nowrap}
@media (max-width:1000px){#ap-bar{flex-wrap:wrap}#ap-bar label{flex:1 1 150px;max-width:none}#ap-bar label:first-child{flex:1 1 150px}}
#rf-bar{flex-wrap:nowrap;gap:10px;align-items:flex-end}
#rf-bar label{flex:1 1 0;min-width:0;max-width:220px}
#rf-bar button{white-space:nowrap}
@media (max-width:1000px){#rf-bar{flex-wrap:wrap}#rf-bar label{flex:1 1 150px;max-width:none}}
</style>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.8.2/jspdf.plugin.autotable.min.js"></script>
</head>
<body>
<aside class="side" id="side"><div class="sidehd">Menu</div><nav role="tablist" id="nav"></nav></aside>
<header>
<div class="brand"><img src="data:image/png;base64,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FCoK119//Z///OcNd9+9afNmKSWzYebPTp4UQlRUVobLyCgPC91cZqXUhQsXXnvttQ+2fXDq9CnPYm/x5BizEUL29fUlnWMCJhMtuKC9W51rf7Yal5nHxsa+8zffefPPb7744otKKa09Zpw8ebK9rf3alde6ObxMj5gEgQWYC4UCgP7+/jNnzuTz+TvuuGPT5s1EZJP9ntYdHR2lUimXy128eLHcXG1thJDyl7/85bPPPnv27NnPFz2kSiUyL1NEIJea8Z9JCmGMeeihh1588UU2htlXsV1dXT6BmDK32p2ZlPJPf/rT888/v3Pnzr6+PsuhALzAqzp06NA111xjN8dqvZirEjqZxggpH/0Pj/7u978LRYPLVIkHsAdP3inLZCw1QekUERFNnToVgPGLQGzZkIklwbPCs3DffvCDH7zwwgvju4ITeoNG61xFxdNPP/273/8un897nud5nuV0PTn39QprFMchkENGY4xSavfu3b559jxjNBFdffXV449rCaSUevzxx1944QWlFJi1MdYVSvN8yASe5yXfJQKQLxSOHTv2zDPPSCmtkg4DHRuLuEhIhG8ze5MgH5W/oDJhKPujVypZZ+FXv/oVAcYYWxY4d87cJUuWGGOEEOXCZkud999///nnn1dKhRGWd+W7HWZD//CHPxSLRaVUSIv6+vrnnntuzZo11ga5BNJaK6U++OCDRx55JNOVn6S2UrFiI8DaL2YWQuTy+ZHR0e9997tHjhyxz1BKeZ73nb/5TkVFxejoaKFQMJoznmG/iH7729+GQIRlnPXr16+6bhWbDNDRxqX/75VXjp84IYgMJ1O1H3/0Uch9Qgit9S9+8YtHHnlknAV3dXZOlmnKXFeJZIPrXG3atOmJJ57YvXt36N15njd37twnn3ySiCorKwFUVVelOnFsXY1g5oMHDzKzDbK01vfcc8/bb789/h62tbUdP3GChAjrDMNoa2BwMLHDs2bNsho94RxYX0YpNRZPz8QLxbIq/igq/6C4mfc3+eLg4Cc7duzZs+f111//8MMPw8ggDKB+9KMfnTrVNToyan3Wrq4uJ+gPHP1gH0qlYlBgwUR04cKF06dPNTQ0Bg0c/kSNNgBrY5RSxdSSQvrX19c77ggT0Y//24+nT5++YsWKxGoLubzKKeviXhH/hJAbuRzkYzdaq1xu+0cfbdy40bFgFFLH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" alt="Jamuna logo" width="48" height="48"><div class="titles"><h1>JAMUNA OIL PLC</h1><div class="sub">IT Device Manager</div></div><div id="ubar" class="ubar"></div></div>
</header>
<main id="view"></main>

<dialog id="dlg"><form method="dialog" id="dform" style="grid-template-columns:1fr"></form></dialog>

<script>
const TABS=["Dashboard","Receive","Inventory","Allocation","Sources","Category","Report","Users"];
const NAVC={Dashboard:"#1350d4",Receive:"#09411d",Inventory:"#7e22ce",Allocation:"#ea0a15",Sources:"#0e7490",Category:"#a30000",Report:"#4f46e5",Activity:"#2563eb",Users:"#0f766e"};
const TYPES=["Laptop","Desktop","Monitor","Phone","Tablet","Network device","Printer","Accessory","Other"];
let db={sources:[],assets:[],counter:0},tab="Dashboard",q="",fs="All",ft="All",msg="";
let SRV={setup:false,user:null,role:"",perms:[],created:"",error:""};
try{const x=new XMLHttpRequest();x.open("GET","api/load.php?t="+Date.now(),false);x.send();const r=JSON.parse(x.responseText);SRV.setup=!!r.setup;SRV.user=r.user||null;SRV.role=r.role||"";SRV.perms=r.perms||[];SRV.created=r.created||"";if(r.db&&r.db.assets)db=r.db;if(r.ok===false)SRV.error=r.error||""}catch(e){SRV.error="Cannot reach the server. Check that Apache and MySQL are running in XAMPP."}
db.assets.forEach(a=>{if(a.status==="Retired")a.status="Damage"});
db.counter=Math.max(db.counter||0,...db.assets.map(a=>a.id||0));db.assets.forEach(a=>{a.tag="IT-"+String(a.id).padStart(5,"0")});
db.recvN=db.recvN||0;
{const g={};db.assets.filter(a=>!a.recvNo).sort((x,y)=>x.id-y.id).forEach(a=>{const k=[a.rdate||"",a.sourceId||"",a.ref||""].join("|");if(!g[k])g[k]=++db.recvN;a.recvNo=g[k]})}
db.recvN=Math.max(db.recvN,...db.assets.map(a=>a.recvNo||0));
db.allocN=db.allocN||0;
{const g={};db.assets.filter(a=>a.status==="Allocated"&&!a.allocNo).sort((x,y)=>x.id-y.id).forEach(a=>{const k=[a.toType||"",a.toName||a.holder||"",a.adate||""].join("|");if(!g[k])g[k]=++db.allocN;a.allocNo=g[k]})}
db.allocN=Math.max(db.allocN,...db.assets.map(a=>a.allocNo||0));
if(!db.sources.some(s=>s.id>100))["Suppliers","Purchase Section","Return from Employee","Using Product"].forEach((n,i)=>{if(!db.sources.some(s=>s.id===101+i))db.sources.push({id:101+i,name:n,kind:"Standard"})});
let _st=0;
const save=()=>{clearTimeout(_st);_st=setTimeout(()=>{fetch("api/save.php",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(db)}).then(r=>r.json()).then(j=>{if(!j.ok)alert("Could not save to the database: "+(j.error||"unknown error"))}).catch(()=>alert("Could not reach the server. Your last change was not saved."))},250)};
const CATS=["Source","Device Type","Brand and Model","Condition","Allocate To"];let catSel="";
const DEF={"Device Type":TYPES.slice(),"Brand":["Dell","HP","Lenovo","Apple","Asus"],"Model":[],"Condition":["New","Used","Refurbished"],"Allocate To":["Employee","Department","Depot","Sales Division","Regional Office"],"Employee":[],"Department":[],"Depot":[],"Sales Division":[],"Regional Office":[]};
db.lists=db.lists||{};Object.keys(DEF).forEach(k=>{if(!db.lists[k])db.lists[k]=DEF[k]});
db.catalog=db.catalog||{};
db.assets.forEach(a=>{if(a.type&&a.brand){const c=db.catalog[a.type]=db.catalog[a.type]||{},ms=c[a.brand]=c[a.brand]||[];if(a.mdl&&!ms.includes(a.mdl))ms.push(a.mdl)}});
const opts=k=>db.lists[k].map(v=>`<option>${esc(v)}</option>`).join("");
function fixTypes(){TYPES.length=0;TYPES.push(...db.lists["Device Type"])}
fixTypes();
const esc=s=>String(s??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
const today=()=>{const t=new Date();return t.getFullYear()+"-"+String(t.getMonth()+1).padStart(2,"0")+"-"+String(t.getDate()).padStart(2,"0")};
const iso=v=>{const m=/^(\d{2})-(\d{2})-(\d{4})$/.exec((v||"").trim());if(!m)return"";const d=new Date(+m[3],+m[2]-1,+m[1]);const r=d.getFullYear()===+m[3]&&d.getMonth()===+m[2]-1&&d.getDate()===+m[1]?m[3]+"-"+m[2]+"-"+m[1]:"";return r&&r<=today()?r:""};
const CAL='<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4"/></svg>';
function dfield(o){
  return `<label>${o.label}<span class="dwrap"><input class="dtxt"${o.name?` name="${o.name}"`:""}${o.id?` id="${o.id}"`:""} value="${o.val?fd(o.val):""}" inputmode="numeric" maxlength="10" placeholder="DD-MM-YYYY" pattern="[0-9]{2}-[0-9]{2}-[0-9]{4}" title="DD-MM-YYYY" autocomplete="off" oninput="maskDate(this);${o.inp||""}"${o.chg?` onchange="${o.chg}"`:""}${o.req?" required":""}><span class="dcal" title="Pick a date">${CAL}<input type="date" class="dpick" max="${today()}" tabindex="-1" aria-label="Pick a date" value="${o.val||""}" onclick="try{this.showPicker()}catch(e){}" onchange="pickDate(this)"></span></span></label>`;
}
function pickDate(el){const t=el.closest(".dwrap").querySelector(".dtxt");if(!el.value)return;t.value=fd(el.value);t.dispatchEvent(new Event("input"));t.dispatchEvent(new Event("change"))}
function maskDate(el){let v=el.value.replace(/\D/g,"").slice(0,8);if(v.length>4)v=v.slice(0,2)+"-"+v.slice(2,4)+"-"+v.slice(4);else if(v.length>2)v=v.slice(0,2)+"-"+v.slice(2);el.value=v}
const src=id=>(db.sources.find(s=>s.id==id)||{name:"Unknown"}).name;
const $=id=>document.getElementById(id);

function go(t){tab=t;msg="";if(t==="Receive")rvSel=null;if(t==="Category")catSel="";if(t==="Report")rpPage="";if(t==="Users"&&ME&&ME.role==="Super Admin")UM.list().then(l=>{UL=l;render()});render();try{window.scrollTo(0,0)}catch(e){}}
let authed=!!SRV.user,lmsg=SRV.error||"",ME=SRV.user?{u:SRV.user,role:SRV.role||"User",perms:SRV.perms||[],created:SRV.created||""}:null,UL=[];
function getAuth(){return SRV.setup?{u:SRV.user||""}:null}
const post=(f,b)=>fetch("api/"+f,{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(b)}).then(r=>r.json()).catch(()=>({ok:false,error:"Cannot reach the server."}));
async function changePw(cur,nw){return post("auth.php",{action:"change",p:cur,n:nw})}
const UM={
  async list(){const r=await post("users.php",{action:"list"});return r.ok?r.users:[]},
  async add(u,p){return post("users.php",{action:"add",u,p})},
  async setPerms(u,perms){return post("users.php",{action:"perms",u,perms})},
  async del(u){return post("users.php",{action:"delete",u})}
};
function render(){
  document.body.classList.toggle("lg",!authed);
  const a=getAuth();
  $("ubar").innerHTML=authed?`<div class="pm"><button type="button" class="pbtn" onclick="pmToggle(event)"><span class="pav">${esc((ME?ME.u:"?").charAt(0).toUpperCase())}</span><span class="pnm">${esc(ME?ME.u:"user")}</span><span class="pcar">&#9662;</span></button><div class="pdrop" id="pdrop" hidden><div class="phd"><b>${esc(ME?ME.u:"")}</b><span class="chip rolechip">${esc(ME?ME.role:"")}</span></div><button type="button" onclick="pmDo('detail')">User Detail</button><button type="button" onclick="pmDo('setting')">Setting</button><button type="button" onclick="pmDo('pw')">Change Password</button><button type="button" class="plo" onclick="pmDo('out')">Logout</button></div></div>`:"";
  if(!authed){$("nav").innerHTML="";$("view").innerHTML=loginView();return}
  renderApp();initSS();
}
try{const t=localStorage.getItem("itdm-theme");if(t)document.documentElement.dataset.theme=t}catch(e){}
const MENUS=["Dashboard","Receive","Inventory","Allocation","Sources","Category","Report"];
const LBL={Users:"User Management"};
const canSee=t=>t==="Users"||!ME||ME.role==="Super Admin"||ME.perms.includes(t==="Activity"?"Dashboard":t);
const firstTab=()=>TABS.find(canSee)||"Users";
function loginView(){
  const a=getAuth();
  return `
  <div class="lhero"><h1>Jamuna Oil PLC</h1><div class="lsub">IT Device Manager</div><img class="llogo" src="${lg()}" alt="Jamuna Oil logo"></div>
  <div class="login"><div class="panel"><h2>${a?"Log in":"Create your account"}</h2>
  ${a?"":`<p style="margin:0 0 12px;color:var(--mute)">First time here. Choose the username and password you will use to log in.</p>`}
  <form onsubmit="${a?"doLogin":"doSetup"}(event)">
  <label class="wide">Username<input name="u" autocomplete="username" required></label>
  <label class="wide">Password<input type="password" name="p" autocomplete="${a?"current-password":"new-password"}" required ${a?"":'minlength="6"'}></label>
  ${a?"":`<label class="wide">Confirm password<input type="password" name="p2" autocomplete="new-password" required></label>`}
  <div class="wide"><button class="pri" style="width:100%">${a?"Log in":"Create account"}</button></div></form>
  <p class="msg" style="color:var(--bad)">${esc(lmsg)}</p></div></div>`;
}
async function doSetup(e){
  e.preventDefault();const f=new FormData(e.target),u=f.get("u").trim(),p=f.get("p");
  if(p!==f.get("p2")){lmsg="Passwords do not match.";render();return}
  const r=await post("auth.php",{action:"setup",u,p});
  if(r.ok)location.reload();else{lmsg=r.error||"Could not create the account.";render()}
}
async function doLogin(e){
  e.preventDefault();const f=new FormData(e.target);
  const r=await post("auth.php",{action:"login",u:f.get("u").trim(),p:f.get("p")});
  if(r.ok)location.reload();else{lmsg=r.error||"Wrong username or password.";render()}
}
async function logout(){await post("auth.php",{action:"logout"});location.reload()}
function renderApp(){
  if(!canSee(tab))tab=firstTab();
  $("view").style.setProperty("--tc",NAVC[tab]||"#15803d");$("view").dataset.t=tab;
  $("nav").innerHTML=TABS.filter(canSee).map(t=>`<button role="tab" data-t="${t}" style="--c:${NAVC[t]||'#2563eb'}" aria-selected="${t===tab||(tab==='Activity'&&t==='Dashboard')}" onclick="go('${t}')">${LBL[t]||t}</button>`).join("");
  $("view").innerHTML=({Dashboard:dash,Receive:recv,Inventory:inv,Allocation:alloc,Sources:srcs,Category:cat,Report:report,Activity:actAll,Users:usersPage})[tab]();
}

const COL={"In stock":"#15803d","Allocated":"#7e22ce","Repair":"#c9ced6","Damage":"#e60000"};
const PAL=["#2563eb","#15803d","#7e22ce","#c2410c","#0e7490","#be185d","#4d7c0f","#b45309"];
const VPAL=[["#2563eb","#7db2ff"],["#16a34a","#6ee7a0"],["#9333ea","#cf9bff"],["#ea580c","#ffb072"],["#0891b2","#67e8f9"],["#db2777","#ff9ccb"],["#ca8a04","#fde047"],["#dc2626","#ff9a9a"],["#4f46e5","#a5a0ff"]];
function vbars(rows,cc,fn){
  const m=Math.max(...rows.map(r=>r[1]),1);
  return `<div class="vwrap"><div class="vb vt">${rows.map((r,i)=>{const c=cc||["#7e22ce","#c9a0f5"];return `<div class="vc"${fn?` onclick="${fn}(${i})" title="Click for stock details"`:""}><div class="vtop"><span class="vv" style="color:${c[0]}">${r[1]}</span><div class="vbar" style="height:${Math.max(Math.round(r[1]/m*165),8)}px;background:linear-gradient(180deg,${c[1]},${c[0]})"></div></div><span class="vl" title="${esc(r[0])}">${esc(r[0])}</span></div>`}).join("")}</div></div>`;
}
function monthData(){
  const now=new Date(),M=["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],rows=[];
  for(let i=11;i>=0;i--){const d=new Date(now.getFullYear(),now.getMonth()-i,1);rows.push([M[d.getMonth()]+" "+d.getFullYear(),0,d.getFullYear()+"-"+String(d.getMonth()+1).padStart(2,"0")])}
  db.assets.forEach(a=>a.hist.forEach(h=>{if(/^Allocated to/.test(h.t)){const r=rows.find(x=>x[2]===(h.d||"").slice(0,7));if(r)r[1]++}}));
  return rows;
}
const MPAL=["#808000","#9A6324","#fabed4","#469990","#f032e6","#42d4f4","#911eb4","#ffe119","#3cb44b","#f58231","#4363d8","#e6194B"];
function mbars(rows){
  const m=Math.max(...rows.map(r=>r[1]),1);
  return `<div class="vm">${rows.map((r,i)=>{const c=MPAL[i%MPAL.length],p=r[0].split(" ");return `<div class="vc"><div class="vtop"><span class="vv">${r[1]}</span><div class="vbar" style="height:${r[1]?Math.max(Math.round(r[1]/m*165),8):3}px;background:linear-gradient(180deg,color-mix(in srgb,#ea6a0a 65%,#fff),#ea6a0a)"></div></div><span class="vl">${esc(p[0])}<small>${esc(p[1])}</small></span></div>`}).join("")}</div>`;
}
function vbarsIn(rows){
  const m=Math.max(...rows.map(r=>r[1]),1),c=["#7e22ce","#c9a0f5"];
  return `<div class="vwrap"><div class="vb vt vi">${rows.map(r=>{
    const h=Math.max(Math.round(r[1]/m*200),8),fits=h>=r[0].length*7+14,nm=esc(r[0]);
    return `<div class="vc" title="${nm}: ${r[1]}"><div class="vtop">${fits?"":`<span class="vin out" style="color:${c[0]}">${nm}</span>`}<span class="vv" style="color:${c[0]}">${r[1]}</span><div class="vbar" style="height:${h}px;background:linear-gradient(180deg,${c[1]},${c[0]})">${fits?`<span class="vin">${nm}</span>`:""}</div></div></div>`}).join("")}</div></div>`;
}
function bars(rows){const m=Math.max(...rows.map(r=>r[1]),1);return rows.map((r,i)=>`<div class="br"><span>${esc(r[0])}</span><div class="bt"><i style="width:${r[1]/m*100}%;background:${PAL[i%PAL.length]}"></i></div><b>${r[1]}</b></div>`).join("")}
function dash(){
  const A=db.assets,n=A.length,c=s=>A.filter(a=>a.status===s).length;
  const cards=[["Total Devices",n,"#facc15","#1f1f1f"],["In Stock",c("In stock"),COL["In stock"]],["Allocated",c("Allocated"),COL.Allocated],["In Repair",c("Repair"),COL.Repair,"#1f1f1f"],["Damage",c("Damage"),COL.Damage]];
  let acc=0;const seg=Object.keys(COL).map(k=>{const v=c(k)/(n||1)*100,s=`${COL[k]} ${acc}% ${acc+v}%`;acc+=v;return s}).join(",");
  const bySrc=db.sources.map(s=>[s.name,A.filter(a=>a.sourceId==s.id).length]).filter(x=>x[1]);
  const types=TYPES.map(t=>[t,A.filter(a=>a.type===t).length]).filter(x=>x[1]);
  const act=actList();
  const none=`<p class="empty">Nothing here yet. Use Receive to add your first batch.</p>`;
  return `<div class="stats">${cards.map(x=>`<div class="stat" style="background:${x[2]};color:${x[3]||'#fff'}"><b>${x[1]}</b><span>${x[0]}</span></div>`).join("")}</div>
  <div class="grid2">
  <div class="panel"><h2>Status Overview</h2>${n?`<div class="donut-wrap"><div class="donut" style="background:conic-gradient(${seg})"><div>${n}<small>devices</small></div></div><div class="legend">${Object.keys(COL).map(k=>`<p><i style="background:${COL[k]}"></i>${k}: <b>${c(k)}</b></p>`).join("")}</div></div>`:none}</div>
  <div class="panel dt"><h2>Received Devices By Type</h2>${types.length?vbarsIn(types):none}</div>
  <div class="panel pp"><h2>Allocation By Allocate To</h2>${allocPie()}</div>
  </div>
  <div style="margin-top:16px">${invChart()}</div>
  <div class="panel ma" style="margin-top:16px"><h2>Monthwise Allocation</h2><p style="margin:0 0 10px;color:var(--mute);font-size:13px;text-align:center">Devices allocated each month, last 12 months</p>${mbars(monthData())}</div>
  <div class="panel" style="margin-top:16px"><h2>Log Activity</h2>${act.length?act.slice(0,10).map(x=>`<p class="ac"><span style="color:var(--ink)"><b>${x.tag}</b> ${esc(x.t)}</span><span>${fd(x.d)}${x.tm?" "+x.tm:""}</span></p>`).join(""):none}${act.length?`<div style="text-align:center;margin-top:14px"><button class="pri" onclick="go('Activity')">View All</button></div>`:""}</div>
  <div class="panel rs" style="margin-top:16px"><h2>Remaining Stock</h2><input type="search" id="dq" placeholder="Search device, brand or model" value="${esc(dq)}" oninput="dq=this.value;$('stk').innerHTML=stockHtml()" style="max-width:360px;margin-bottom:12px"><div id="stk" style="max-height:380px;overflow:auto">${stockHtml()}</div></div>`;
}
function dashOld(){
  const c=s=>db.assets.filter(a=>a.status===s).length;
  const recent=db.assets.slice(-6).reverse();
  const bySrc=db.sources.map(s=>[s.name,db.assets.filter(a=>a.sourceId==s.id).length]).filter(x=>x[1]);
  return `<div class="stats">
  <div class="stat"><b>${db.assets.length}</b><span>Total devices</span></div>
  <div class="stat"><b>${c("In stock")}</b><span>In stock</span></div>
  <div class="stat"><b>${c("Allocated")}</b><span>Allocated</span></div>
  <div class="stat"><b>${c("Repair")}</b><span>In repair</span></div></div>
  <div class="panel"><h2>Recently received</h2>${recent.length?`<div class="scroll"><table><tr><th>Tag</th><th>Device</th><th>Source</th><th>Status</th></tr>${recent.map(a=>`<tr><td>${a.tag}</td><td>${esc(a.type)} ${esc(a.model)}</td><td>${esc(src(a.sourceId))}</td><td>${a.status}</td></tr>`).join("")}</table></div>`:`<p class="empty">No devices yet. Use Receive to add your first batch.</p>`}</div>
  <div class="panel"><h2>Devices By Source</h2>${bySrc.length?bySrc.map(x=>`<p style="margin:4px 0">${esc(x[0])}: <b>${x[1]}</b></p>`).join(""):`<p class="empty">Nothing received yet.</p>`}</div>`;
}

let rcd={src:"",name:"",by:"",ref:"",date:"",items:[],edit:-1,form:{}};
const splitSn=t=>(t||"").split(/[\n,;]+/).map(x=>x.trim()).filter(Boolean);
const rcCount=it=>splitSn(it.serial).length||Math.max(1,it.qty||1);
function rcForm(){return{type:$("rc-type").value,brand:$("rc-brand").value,model:$("rc-model").value,serial:$("rc-sn").value.trim(),cond:$("rc-cond").value,qty:parseInt($("rc-qty").value)||1}}
function recv(){
  if(rvSel!==null)return rvPage();
  if(!rcd.date)rcd.date=today();
  const srcs=db.sources.filter(s=>s.id>100),cur=String(rcd.src||(srcs[0]?srcs[0].id:"")),f=rcd.form||{};
  const bs=Object.keys(db.catalog[f.type]||{}),ms=(db.catalog[f.type]||{})[f.brand]||[];
  const sel=(a,b)=>a===b?"selected":"";
  const items=rcd.items.map((it,i)=>`<tr${i===rcd.edit?' style="outline:2px solid #f59e0b"':""}><td>${i+1}</td><td>${esc(it.type)}</td><td>${esc(it.brand)}</td><td>${esc(it.model)}</td><td>${esc(it.serial)||"-"}</td><td>${esc(it.cond)}</td><td>${rcCount(it)}</td><td><button class="sec edit" onclick="rcEdit(${i})">Edit</button><button class="sec del" onclick="rcRm(${i})">Remove</button></td></tr>`).join("");
  return `<div class="panel"><h2>Receive Item</h2>${!Object.values(db.catalog).some(b=>Object.keys(b).length)?`<p class="empty" style="padding:0 0 12px">Add brands and models in the Category menu first.</p>`:""}
  <form onsubmit="return false">
  <label>Source<select id="rc-src" onchange="rcd.src=this.value">${srcs.map(s=>`<option value="${s.id}" ${sel(String(s.id),cur)}>${esc(s.name)}</option>`).join("")}</select></label>
  <label>Name<input id="rc-name" autocomplete="off" value="${esc(rcd.name||"")}" oninput="rcd.name=this.value" placeholder="Optional: supplier or other name"></label>
  <label>Reference<input id="rc-ref" autocomplete="off" value="${esc(rcd.ref)}" oninput="rcd.ref=this.value"></label>
  ${dfield({label:"Receiving Date",id:"rc-date",val:rcd.date,inp:"rcd.date=iso(this.value)"})}
  <label>Device Type<select data-ss id="rc-type" onchange="rcType()"><option value="">Select a device type</option>${TYPES.map(t=>`<option ${sel(t,f.type)}>${esc(t)}</option>`).join("")}</select></label>
  <label>Brand<select data-ss id="rc-brand" onchange="rcBrand()"><option value="">${f.type?(bs.length?"Select a brand":"No brands. Add them in Category"):"Select a device type first"}</option>${bs.map(b=>`<option ${sel(b,f.brand)}>${esc(b)}</option>`).join("")}</select></label>
  <label>Model<select data-ss id="rc-model"><option value="">${f.brand&&!ms.length?"No models. Add them in Category":"Select a model"}</option>${ms.map(m=>`<option ${sel(m,f.model)}>${esc(m)}</option>`).join("")}</select></label>
  <label>Serial Number<input id="rc-sn" autocomplete="off" value="${esc(f.serial||"")}" placeholder="e.g. SN12345 (separate several with commas)"></label>
  <label>Condition<select id="rc-cond">${db.lists.Condition.map(c=>`<option ${sel(c,f.cond)}>${esc(c)}</option>`).join("")}</select></label>
  <label>Quantity<input type="number" id="rc-qty" min="1" value="${f.qty||1}"></label>
  <label>Received By<input id="rc-by" autocomplete="off" maxlength="150" value="${esc(rcd.by||"")}" oninput="rcd.by=this.value" placeholder="Name of the person who received"></label>
  <div class="wide"><button type="button" class="pri" onclick="addRcItem()">Add Item</button>${rcd.edit>=0?` <button type="button" class="sec" onclick="rcCancel()">Cancel Edit</button>`:""}<p class="msg">${esc(msg)}</p></div>
  </form></div>
  <div class="panel"><h2>Items to Receive (${rcd.items.length})</h2>${rcd.items.length?`<div class="scroll"><table><tr><th>Item No.</th><th>Device Type</th><th>Brand</th><th>Model</th><th>Serial Number</th><th>Condition</th><th>Quantity</th><th>Action</th></tr>${items}</table></div>
  <div style="margin-top:12px"><button type="button" class="pri" onclick="saveRcItems()">Save Item</button></div>`:`<p class="empty">No items added yet. Fill in the form above and click Add Item.</p>`}</div>${recvList()}`;
}
function addRcItem(){
  const f=rcForm();rcd.form=f;
  if(!f.type||!f.brand||!f.model){msg="Select the device type, brand and model.";render();return}
  const taken=new Set(db.assets.filter(a=>a.serial).map(a=>a.serial.toLowerCase()));
  rcd.items.forEach((it,i)=>{if(i!==rcd.edit)splitSn(it.serial).forEach(x=>taken.add(x.toLowerCase()))});
  const seen=new Set();
  for(const x of splitSn(f.serial)){const k=x.toLowerCase();if(taken.has(k)||seen.has(k)){msg="Serial number "+x+" is already used.";render();return}seen.add(k)}
  if(rcd.edit>=0){rcd.items[rcd.edit]=f;rcd.edit=-1;msg="Item updated."}else{rcd.items.push(f);msg="Item added to the list."}
  rcd.form={};render();
}
function rcEdit(i){const it=rcd.items[i];if(!it)return;rcd.edit=i;rcd.form={...it};msg="Editing item "+(i+1)+". Change it and click Add Item to replace it.";render();try{window.scrollTo(0,0)}catch(e){}}
function rcRm(i){rcd.items.splice(i,1);if(rcd.edit===i){rcd.edit=-1;rcd.form={}}else if(rcd.edit>i)rcd.edit--;msg="";render()}
function rcCancel(){rcd.edit=-1;rcd.form={};msg="";render()}
function saveRcItems(){
  rcd.src=$("rc-src").value;rcd.ref=$("rc-ref").value.trim();rcd.name=$("rc-name").value.trim();rcd.by=$("rc-by").value.trim();
  const sid=+rcd.src,dt=iso($("rc-date").value);
  if(!rcd.items.length){msg="Add at least one item first.";render();return}
  if(!sid){msg="Select a source.";render();return}
  if(!dt){msg="Enter a valid date (DD-MM-YYYY). Future dates are not allowed.";render();return}
  let total=0;const rn=db.recvN=(db.recvN||0)+1;
  rcd.items.forEach(it=>{const sn=splitSn(it.serial),n=rcCount(it);
    for(let i=0;i<n;i++){db.counter++;db.assets.push({id:db.counter,tag:newTag(it.type),type:it.type,brand:it.brand,mdl:it.model,model:(it.brand+" "+it.model).trim(),serial:sn[i]||"",sourceId:sid,ref:rcd.ref,recvNo:rn,recvName:rcd.name,recvBy:rcd.by,rdate:dt,cond:it.cond,status:"In stock",holder:"",hist:[{tm:nowT(),d:dt,t:"Received from "+src(sid)}]});total++}});
  save();const k=rcd.items.length;
  rcd={src:"",name:"",by:"",ref:"",date:today(),items:[],edit:-1,form:{}};
  msg=total+" device"+(total===1?"":"s")+" added to inventory ("+k+" item"+(k===1?"":"s")+"). Receive ID: "+rid(rn)+".";render();
}
function recvOld(){
  return `<div class="panel"><h2>Receive Item</h2>${!Object.values(db.catalog).some(b=>Object.keys(b).length)?`<p class="empty" style="padding:0 0 12px">Add brands and models in the Category menu first.</p>`:""}
  <form onsubmit="doReceive(event)">
  <label>Source<select name="src" required>${db.sources.filter(s=>s.id>100).map(s=>`<option value="${s.id}">${esc(s.name)}</option>`).join("")}</select></label>
  <label>Reference<input name="ref"></label>
  ${dfield({label:"Receiving Date",name:"date",val:today(),req:1})}
  <label>Device Type<select data-ss name="type" id="rc-type" required onchange="rcType()"><option value="">Select a device type</option>${TYPES.map(t=>`<option>${esc(t)}</option>`).join("")}</select></label>
  <label>Brand<select data-ss name="brand" id="rc-brand" required onchange="rcBrand()"><option value="">Select a device type first</option></select></label>
  <label>Model<select data-ss name="model" id="rc-model" required><option value="">Select a model</option></select></label>
  <label>Serial Number<input name="serials" placeholder="e.g. SN12345 (separate several with commas)"></label>
  <label>Condition<select name="cond">${opts("Condition")}</select></label>
  <label>Quantity<input type="number" name="qty" min="1" value="1"></label>
  <div class="wide"><button class="pri">Save received items</button><p class="msg">${esc(msg)}</p></div>
  </form></div>`;
}
function newTag(){return "IT-"+String(db.counter).padStart(5,"0")}
function doReceive(e){
  e.preventDefault();const f=new FormData(e.target);
  const dt=iso(f.get("date"));if(!dt){msg="Enter a valid date (DD-MM-YYYY). Future dates are not allowed.";render();return}
  const serials=(f.get("serials")||"").split(/[\n,;]+/).map(s=>s.trim()).filter(Boolean);
  const n=serials.length||Math.max(1,parseInt(f.get("qty"))||1);
  for(let i=0;i<n;i++){
    db.counter++;
    db.assets.push({id:db.counter,tag:newTag(f.get("type")),type:f.get("type"),brand:f.get("brand").trim(),mdl:f.get("model").trim(),model:(f.get("brand").trim()+" "+f.get("model").trim()),serial:serials[i]||"",sourceId:+f.get("src"),ref:f.get("ref").trim(),rdate:dt,cond:f.get("cond"),status:"In stock",holder:"",hist:[{tm:nowT(),d:dt,t:"Received from "+src(f.get("src"))}]});
  }
  save();msg=n+" device"+(n>1?"s":"")+" added to stock.";render();
}

let invTypes=[];
function typeDetail(i){
  const t=invTypes[i];if(t==null)return;
  const m={};
  db.assets.filter(a=>a.type===t).forEach(a=>{const k=bk(a)+"|"+mk(a);(m[k]=m[k]||{b:bk(a),m:mk(a),q:0}).q+=a.status==="In stock"?1:0});
  const rows=Object.values(m).sort((x,y)=>(x.b+" "+x.m).localeCompare(y.b+" "+y.m)),tot=rows.reduce((n,r)=>n+r.q,0);
  const d=$("dform"),dlg=$("dlg");
  d.innerHTML=`<h2 style="margin:0 0 10px">${esc(t)}: Stock Details</h2>
  <div class="scroll"><table><tr><th>Device Type</th><th>Brand</th><th>Model</th><th>Stock Quantity</th></tr>${rows.map(r=>`<tr><td>${esc(t)}</td><td>${esc(r.b)}</td><td>${esc(r.m)}</td><td><b>${r.q}</b></td></tr>`).join("")}<tr><td colspan="3"><b>Total</b></td><td><b>${tot}</b></td></tr></table></div>
  <div style="text-align:right;margin-top:12px"><button class="pri" value="close">Close</button></div>`;
  d.onsubmit=null;dlg.style.maxWidth="760px";dlg.onclose=()=>{dlg.style.maxWidth=""};dlg.showModal();
}
function invChart(){
  const rows=TYPES.map(t=>[t,db.assets.filter(a=>a.type===t&&a.status==="In stock").length,db.assets.filter(a=>a.type===t).length]).filter(r=>r[2]>0).map(r=>[r[0],r[1]]);
  invTypes=rows.map(r=>r[0]);
  return `<div class="panel ri"><h2>Remaining Item By Device Type</h2><p style="margin:0 0 8px;text-align:center;color:var(--mute);font-size:12px">Click a bar to see its stock details</p>${rows.length?vbars(rows,["#1a0000","#e00000"],"typeDetail"):`<p class="empty">No devices received yet.</p>`}</div>`;
}
function inv(){
  const list=db.assets.filter(a=>(fs==="All"||a.status===fs)&&(ft==="All"||a.type===ft)&&(!q||[a.tag,a.model,a.serial,a.holder,a.type].join(" ").toLowerCase().includes(q.toLowerCase())));
  return `${(invShown=list.map(a=>a.id),"")}<div class="panel"><h2>Inventory</h2>
  <div class="tools"><input id="q" type="search" placeholder="Search Device ID, serial, model, holder" value="${esc(q)}" oninput="q=this.value;keep()">
  <select onchange="fs=this.value;render()">${["All","In stock","Allocated","Repair","Damage"].map(s=>`<option ${s===fs?"selected":""}>${s}</option>`).join("")}</select>
  <select onchange="ft=this.value;render()">${["All",...TYPES].map(s=>`<option ${s===ft?"selected":""}>${s}</option>`).join("")}</select>
  <button class="sec" onclick="exportCsv()">Export CSV</button></div>
  ${list.length?`<div class="scroll"><table><tr><th>Device ID</th><th>Device Type</th><th>Brand</th><th>Model</th><th>Condition</th><th>Serial</th><th>Source</th><th>Received Date</th><th>Status</th><th>Allocate To</th><th>Name</th><th>Actions</th>${canDel()?`<th class="selc"><input type="checkbox" id="inv-all" title="Select all" onchange="invAll(this.checked)" ${invShown.length&&invShown.every(i=>invSel.has(i))?"checked":""}></th>`:""}</tr>${list.map(row).join("")}</table></div>`:`<p class="empty">No devices match. Receive items or clear the filters.</p>`}</div>`;
}
function keep(){const p=$("q").selectionStart;render();const el=$("q");el.focus();el.setSelectionRange(p,p)}
function row(a){
  const act=a.status==="In stock"?`<button class="sec" onclick="setSt(${a.id},'Repair')">Repair</button><button class="sec danger" onclick="setSt(${a.id},'Damage')">Damage</button>`
  :a.status==="Allocated"?`<span style="color:var(--mute)">Manage in Allocation</span>`
  :(a.status==="Repair"||a.status==="Damage")?`<button class="sec" onclick="setSt(${a.id},'In stock')">Back to stock</button>`:"";
  return `<tr><td>${a.tag}</td><td>${esc(a.type)}</td><td>${esc(a.brand)||"-"}</td><td>${esc(a.mdl||a.model)}</td><td>${esc(a.cond)}</td><td>${esc(a.serial)||"-"}</td><td>${esc(src(a.sourceId))}</td><td>${fd(a.rdate)}</td><td><span class="chip s-${a.status.split(" ")[0]}">${a.status}</span></td><td>${a.status==="Allocated"?esc(wh(a).ty):"-"}</td><td class="holdc">${a.status==="Allocated"?esc(wh(a).nm):"-"}</td><td class="actc"><div>${act}</div><div><button class="sec" onclick="hist(${a.id})">History</button>${(!ME||ME.role==="Super Admin")?`<button class="sec del" onclick="delItem(${a.id})">Delete</button>`:""}</div></td>${canDel()?`<td class="selc"><input type="checkbox" class="invck" data-id="${a.id}" ${invSel.has(a.id)?"checked":""} onchange="invTog(${a.id},this.checked)"></td>`:""}</tr>`;
}
function ask(text,fn){const d=$("dform");d.innerHTML=`<h2>Confirm</h2><p>${esc(text)}</p><div style="display:flex;gap:8px;justify-content:flex-end"><button class="pri" style="background:#e11d1d;border-color:#e11d1d;color:#fff" value="cancel" formnovalidate>No</button><button class="pri" value="ok">Yes</button></div>`;d.onsubmit=e=>{if(e.submitter&&e.submitter.value==="ok")fn()};$("dlg").showModal()}
function setSt(id,s){const a=db.assets.find(x=>x.id==id);ask("Do you want to change the status of "+a.tag+" from "+a.status+" to "+s+"?",()=>setStNow(id,s))}
function ret(id){const a=db.assets.find(x=>x.id==id);ask("Do you want to change the status of "+a.tag+" from Allocated to In stock (return)?",()=>retNow(id))}
function setStNow(id,s){const a=db.assets.find(x=>x.id==id);a.status=s;a.holder="";a.hist.push({tm:nowT(),d:today(),t:"Status set to "+s});save();render()}
function retNow(id){const a=db.assets.find(x=>x.id==id);a.hist.push({tm:nowT(),d:today(),t:"Returned by "+a.holder});a.status="In stock";a.holder="";save();render()}
function allocate(id){
  const a=db.assets.find(x=>x.id==id),d=$("dform");
  d.innerHTML=`<h2>${a.status==="Allocated"?"Transfer":"Allocate"} ${a.tag}</h2>
  <label>Person<input name="who" required></label><label>Department or location<input name="dept"></label>
  <label>Date<input type="date" name="date" value="${today()}"></label>
  <div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Confirm allocation</button></div>`;
  $("dlg").showModal();
  d.onsubmit=e=>{
    if(e.submitter&&e.submitter.value!=="ok")return;
    const f=new FormData(d),who=f.get("who").trim();if(!who)return;
    const dept=f.get("dept").trim();
    a.holder=who+(dept?" ("+dept+")":"");a.status="Allocated";
    a.adate=f.get("date");a.hist.push({tm:nowT(),d:f.get("date"),t:"Allocated to "+a.holder});save();render();
  };
}
function hist(id){
  const a=db.assets.find(x=>x.id==id),d=$("dform");
  d.innerHTML=`<h2>${a.tag} history</h2><ul class="hist">${a.hist.slice().reverse().map(h=>`<li>${fd(h.d)}${h.tm?" "+h.tm:""}: ${esc(h.t)}</li>`).join("")}</ul><div style="text-align:right"><button class="pri" value="x">Close</button></div>`;
  d.onsubmit=null;$("dlg").showModal();
}
function exportCsv(){
  const rows=[["Device ID","Type","Brand","Model","Serial","Condition","Source","Reference","Received","Status","Held by"]].concat(db.assets.map(a=>[a.tag,a.type,a.brand||"",a.mdl||a.model,a.serial,a.cond,src(a.sourceId),a.ref,fd(a.rdate),a.status,a.holder]));
  const csv=rows.map(r=>r.map(c=>'"'+String(c??"").replace(/"/g,'""')+'"').join(",")).join("\n");
  const w=window.open("","_blank");if(w){w.document.write("<pre>"+esc(csv)+"</pre>")}
}

let draft={to:"",who:"",date:"",ref:"",remarks:"",ids:[],serials:{}};
const avail=()=>db.assets.filter(a=>a.status==="In stock"&&!draft.ids.includes(a.id));
function dTo(v){draft.to=v;draft.who="";const ns=db.lists[v]||[];fillSel("al-name",ns.map(n=>[n,n]),!v?"Select a type first":ns.length?"Select a name":"No names yet. Add them in Category")}
function addItem(){
  if(draft.ref.trim()){const u=refUsed(draft.ref);if(u){msg=refMsg(draft.ref,u);render();return}}
  const sn=$("al-sn").value.trim(),sl=sn.toLowerCase(),st=avail();
  const it=$("al-item").value,br=$("al-brand").value,mo=$("al-model").value,qty=Math.max(1,parseInt($("al-qty").value)||1);
  let a=null,assign=null;
  if(sn){
    if(qty>1){msg="With a serial number, Quantity must be 1.";render();return}
    a=st.find(x=>x.serial&&x.serial.toLowerCase()===sl);
    if(!a&&it&&br&&mo){
      const used=db.assets.find(x=>x.serial&&x.serial.toLowerCase()===sl)||db.assets.find(x=>(draft.serials[x.id]||"").toLowerCase()===sl);
      if(used){msg="Serial number "+sn+" is already used by "+used.tag+".";render();return}
      a=st.find(x=>x.type===it&&bk(x)===br&&mk(x)===mo&&!x.serial);
      if(!a){msg="Every available device of this model already has a serial number. Leave the serial box empty, or type an existing serial number.";render();return}
      assign=sn;
    }
    if(!a){msg="No available device found with that serial number.";render();return}
  }else{
    if(!it||!br||!mo){msg="Select the device type, brand and model.";render();return}
    const pool=st.filter(x=>x.type===it&&bk(x)===br&&mk(x)===mo);
    if(qty>pool.length){msg=pool.length?"Only "+pool.length+" available for this model.":"No devices are available for this model.";render();return}
    const got=pool.slice(0,qty);got.forEach(x=>draft.ids.push(x.id));
    msg=qty+" device"+(qty>1?"s":"")+" added to the list: "+got.map(x=>x.tag).join(", ")+".";render();return;
  }
  draft.ids.push(a.id);if(assign)draft.serials[a.id]=assign;
  msg=a.tag+" added to the list"+(assign?" with serial number "+assign:"")+".";render();
}
function rmItem(id){draft.ids=draft.ids.filter(x=>x!==id);delete draft.serials[id];msg="";render()}
function confirmAlloc(){
  if(!draft.to||!draft.who){msg="Select Allocate to and Name first.";render();return}
  if(!draft.date){msg="Enter a valid date (DD-MM-YYYY). Future dates are not allowed.";render();return}
  if(!draft.ids.length){msg="Add at least one item to the list.";render();return}
  if(!draft.ref.trim()){msg="Enter the reference number.";render();return}
  {const u=refUsed(draft.ref);if(u){msg=refMsg(draft.ref,u);render();return}}
  const holder=draft.who+" ("+draft.to+")";let n=0;const rem=(draft.remarks||"").trim(),ref=draft.ref.trim(),aid=Date.now(),an=db.allocN=(db.allocN||0)+1;
  draft.ids.forEach(id=>{const a=db.assets.find(x=>x.id===id);if(!a||a.status!=="In stock")return;
    const ns=draft.serials[id];if(ns&&!db.assets.some(x=>x!==a&&x.serial&&x.serial.toLowerCase()===ns.toLowerCase())){a.serial=ns;a.hist.push({tm:nowT(),d:draft.date,t:"Serial number "+ns+" assigned during allocation"})}
    a.holder=holder;a.toName=draft.who;a.toType=draft.to;a.status="Allocated";a.adate=draft.date;a.allocId=aid;a.allocNo=an;a.allocRef=ref;a.allocRemarks=rem;
    a.hist.push({tm:nowT(),d:draft.date,t:"Allocated to "+holder+" (Ref: "+ref+")"});n++});
  save();draft={to:"",who:"",date:today(),ref:"",remarks:"",ids:[],serials:{}};msg=n+" device"+(n===1?"":"s")+" allocated to "+holder+".";render();
}
function alloc(){
  if(!draft.date)draft.date=today();
  const st=avail(),cur=db.assets.filter(a=>a.status==="Allocated"),sel=draft.ids.map(id=>db.assets.find(a=>a.id===id)).filter(Boolean),ns=db.lists[draft.to]||[];
  const row=a=>`<td>${a.tag}</td><td>${esc(a.type)}</td><td>${esc(bk(a))}</td><td>${esc(mk(a))}</td><td>${esc(draft.serials[a.id]||a.serial)||"-"}</td>`;
  return `<div class="panel"><h2>Allocate Device</h2>
  <form onsubmit="return false">
  <label>Allocate to<select id="al-to" onchange="dTo(this.value)"><option value="">Select a type</option>${db.lists["Allocate To"].map(t=>`<option ${t===draft.to?"selected":""}>${esc(t)}</option>`).join("")}</select></label>
  <label>Name<select data-ss id="al-name" onchange="draft.who=this.value"><option value="">${!draft.to?"Select a type first":ns.length?"Select a name":"No names yet. Add them in Category"}</option>${ns.map(n=>`<option ${n===draft.who?"selected":""}>${esc(n)}</option>`).join("")}</select></label>
  ${dfield({label:"Allocation date",id:"al-date",val:draft.date,inp:"draft.date=iso(this.value)"})}
  <label>Device Type<select id="al-item" onchange="pick(1)"><option value="">Select a device type</option>${uniq(st.map(a=>a.type)).map(t=>`<option>${esc(t)}</option>`).join("")}</select></label>
  <label>Brand<select id="al-brand" onchange="pick(2)"><option value="">Select a brand</option></select></label>
  <label>Model<select id="al-model" onchange="pick(3)"><option value="">Select a model</option></select></label>
  <label>Serial Number<input id="al-sn" autocomplete="off" placeholder="Optional (enter one if the device has none)" oninput="syncItem(this.value)"></label>
  <label>Reference No.<input id="al-ref" autocomplete="off" value="${esc(draft.ref)}" oninput="draft.ref=this.value" placeholder="Letters, numbers, special characters"></label>
  <label>Quantity<input type="number" id="al-qty" min="1" value="1"></label>
  <label>Remarks<input id="al-rem" autocomplete="off" maxlength="255" value="${esc(draft.remarks||"")}" oninput="draft.remarks=this.value" placeholder="Optional"></label>
  <div class="wide"><button type="button" class="pri" onclick="addItem()">Add item</button><p class="msg">${esc(msg)}</p></div></form></div>
  <div class="panel"><h2>Items to allocate (${sel.length})</h2>${sel.length?`<div class="scroll"><table><tr><th>Device ID</th><th>Device Name</th><th>Brand</th><th>Model</th><th>Serial</th><th>Action</th></tr>${sel.map(a=>`<tr>${row(a)}<td><button class="sec del" onclick="rmItem(${a.id})">Remove</button></td></tr>`).join("")}</table></div>`:`<p class="empty">No items added yet. Choose an item above and click Add item.</p>`}
  <div style="margin-top:12px;display:flex;gap:10px"><button type="button" class="pri" onclick="confirmAlloc()">Confirm allocation</button>${sel.length?`<button type="button" class="sec" onclick="draft.ids=[];draft.serials={};msg='';render()">Clear list</button>`:""}</div></div>
  <div class="panel"><h2>Current allocations</h2>${curFilter()}<div id="cur-wrap">${curTable()}</div></div>`;
}
function allocOld(){
  const stock=db.assets.filter(a=>a.status==="In stock");
  const cur=db.assets.filter(a=>a.status==="Allocated");
  const groups={};stock.forEach(a=>{(groups[a.type+"|"+a.model]=groups[a.type+"|"+a.model]||[]).push(a)});
  const form=stock.length?`<form onsubmit="doAlloc(event)">
  <label>Allocate to<select name="to" id="al-to" required onchange="nameOpts()"><option value="">Select a type</option>${opts("Allocate To")}</select></label>
  <label>Name<select name="who" id="al-name" required><option value="">Select a type first</option></select></label>
  <label>Allocation date<input type="date" name="date" value="${today()}" required></label>
  <label>Item<select name="item" id="al-item" onchange="pick(1)"><option value="">Select an item</option>${uniq(stock.map(a=>a.type)).map(t=>`<option>${esc(t)}</option>`).join("")}</select></label>
  <label>Brand<select name="brand" id="al-brand" onchange="pick(2)"><option value="">Select a brand</option></select></label>
  <label>Model<select name="model" id="al-model" onchange="pick(3)"><option value="">Select a model</option></select></label>
  <label>Serial Number<input name="sn" id="al-sn" autocomplete="off" placeholder="Type a serial number" oninput="syncItem(this.value)"></label>
  <div class="wide"><button class="pri">Confirm allocation</button></div></form>`:`<p class="empty">No devices in stock. Receive items first, or return a device from Inventory.</p>`;
  return `<div class="panel"><h2>Allocate Device</h2>${form}<p class="msg">${esc(msg)}</p></div>
  <div class="panel"><h2>Current allocations</h2>${cur.length?`<div class="scroll"><table><tr><th>Device ID</th><th>Reference No.</th><th>Device Type</th><th>Brand</th><th>Model</th><th>Serial Number</th><th>Held by</th><th>Allocated on</th><th>Action</th></tr>${cur.map(a=>`<tr><td>${a.tag}</td><td>${esc(a.allocRef)||"-"}</td><td>${esc(a.type)}</td><td>${esc(bk(a))}</td><td>${esc(mk(a))}</td><td>${esc(a.serial)||"-"}</td><td>${esc(a.holder)}</td><td>${fd(a.adate)}</td><td><button class="sec" onclick="viewPdf(${a.id})">View PDF</button><button class="sec" onclick="ret(${a.id})">Return</button></td></tr>`).join("")}</table></div>`:`<p class="empty">Nothing allocated yet.</p>`}</div>`;
}
function syncSn(v){const s=$("al-sn");if(![...s.options].some(o=>o.value===v))v="";s.value=v}
const bk=a=>a.brand||"-",mk=a=>a.mdl||a.model;
const uniq=a=>[...new Set(a)];
function fillSel(id,rows,ph){$(id).innerHTML=`<option value="">${ph}</option>`+rows.map(r=>`<option value="${esc(r[0])}">${esc(r[1])}</option>`).join("")}
function nameOpts(){const t=$("al-to").value,ns=db.lists[t]||[];fillSel("al-name",ns.map(n=>[n,n]),!t?"Select a type first":ns.length?"Select a name":"No names yet. Add them in Category")}
function pick(l){
  const st=avail();
  if(l===1){const t=$("al-item").value;fillSel("al-brand",uniq(st.filter(a=>a.type===t).map(bk)).map(b=>[b,b]),"Select a brand");fillSel("al-model",[],"Select a model")}
  if(l===2){const t=$("al-item").value,b=$("al-brand").value,ms=st.filter(a=>a.type===t&&bk(a)===b);fillSel("al-model",uniq(ms.map(mk)).map(m=>[m,m+" ("+ms.filter(a=>mk(a)===m).length+" in stock)"]),"Select a model")}
  $("al-sn").value="";
}
function syncItem(v){
  const s=v.trim().toLowerCase();if(!s)return;
  const a=avail().find(x=>x.serial&&x.serial.toLowerCase()===s);
  if(!a)return;
  $("al-item").value=a.type;pick(1);$("al-brand").value=bk(a);pick(2);$("al-model").value=mk(a);$("al-sn").value=v;
}
function doAlloc(e){
  e.preventDefault();const f=new FormData(e.target),sn=(f.get("sn")||"").trim().toLowerCase();
  const a=sn?db.assets.find(x=>x.status==="In stock"&&x.serial&&x.serial.toLowerCase()===sn):db.assets.find(x=>x.status==="In stock"&&x.type===f.get("item")&&bk(x)===f.get("brand")&&mk(x)===f.get("model"));
  if(!a){msg=sn?"No in-stock device found with that serial number.":"Select item, brand and model, or enter a serial number.";render();return}
  const who=f.get("who").trim()+" ("+f.get("to")+")";if(!f.get("who").trim())return;
  a.holder=who;a.toName=f.get("who").trim();a.toType=f.get("to");a.status="Allocated";a.adate=f.get("date");
  a.hist.push({tm:nowT(),d:f.get("date"),t:"Allocated to "+who});
  save();msg=a.tag+" allocated to "+who+".";render();
}
function srcs(){
  return `<div class="panel"><h2>Sources</h2><div class="scroll"><table><tr><th>Name</th><th>Kind</th><th>Devices received</th></tr>${db.sources.map(s=>`<tr><td>${esc(s.name)}</td><td>${s.kind}</td><td>${db.assets.filter(a=>a.sourceId==s.id).length}</td></tr>`).join("")}</table></div><p style="margin:14px 0 0"><button class="sec danger" onclick="wipe()">Delete all data</button></p></div>`;
}
function wipe(){const d=$("dform");d.innerHTML=`<h2>Delete all data?</h2><p>This removes every device, allocation, and history entry from this browser. It cannot be undone.</p><div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Delete all data</button></div>`;d.onsubmit=e=>{if(e.submitter&&e.submitter.value==="ok"){db.assets=[];db.counter=0;db.allocN=0;save();render()}};$("dlg").showModal()}
const catCount=c=>c==="Source"?db.sources.filter(s=>s.id>100).length:c==="Brand and Model"?catRows().length:(db.lists[c]||[]).length;
function catOpen(i){catSel=cats()[i];msg="";render()}
function catBack(){catSel="";msg="";render()}
function catIndex(){
  return `<div class="panel"><h2>Category</h2><div class="scroll"><table><tr><th>SL No.</th><th>Category</th><th>Items</th><th>Action</th></tr>${cats().map((c,i)=>`<tr><td>${i+1}</td><td>${esc(c)}</td><td>${catCount(c)}</td><td><button class="sec view" onclick="catOpen(${i})">View Category</button></td></tr>`).join("")}</table></div></div>`;
}
function cat(){
  if(!catSel||!cats().includes(catSel))return catIndex();
  if(catSel==="Brand and Model")return catalogView();
  const items=catItems();
  return `<div class="panel"><h2>${esc(catSel)}</h2>
  <div class="catbar"><button class="sec" onclick="catBack()">&larr; Back to Category</button><button class="pri" onclick="catAddDlg()">Add Item</button></div>
  <p class="msg">${esc(msg)}</p>
  ${items.length?`<div class="scroll"><table><tr><th>Item</th><th>Action</th></tr>${items.map((v,i)=>`<tr><td>${esc(v)}</td><td><button class="sec edit" onclick="catEdit(${i})">Edit</button><button class="sec del" onclick="catDel(${i})">Delete</button></td></tr>`).join("")}</table></div>`:`<p class="empty">No items yet. Click Add Item to add the first one.</p>`}</div>`;
}
function catalogView(){
  const rows=catRows();
  return `<div class="panel"><h2>Brand and Model</h2>
  <div class="catbar"><button class="sec" onclick="catBack()">&larr; Back to Category</button><button class="pri" onclick="cgAddDlg()">Add Item</button></div>
  <p class="msg">${esc(msg)}</p>
  ${rows.length?`<div class="scroll"><table><tr><th>Device</th><th>Brand</th><th>Model</th><th>Action</th></tr>${rows.map((r,i)=>`<tr><td>${esc(r.d)}</td><td>${esc(r.b)}</td><td>${r.m===null?"-":esc(r.m)}</td><td><button class="sec edit" onclick="cgEdit(${i})">Edit</button><button class="sec del" onclick="cgDel(${i})">Delete</button></td></tr>`).join("")}</table></div>`:`<p class="empty">Nothing added yet. Click Add Item to add a device, brand and model.</p>`}</div>`;
}
function catAddDlg(){
  const d=$("dform");
  d.innerHTML=`<h2>Add Item</h2><label>New item<input name="v" required autocomplete="off" placeholder="Type a new ${esc(catSel.toLowerCase())}"></label><div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Add</button></div>`;
  d.onsubmit=e=>{if(e.submitter&&e.submitter.value!=="ok")return;catAdd({preventDefault(){},target:d})};
  $("dlg").showModal();
}
function cgAddDlg(){
  const d=$("dform");
  d.innerHTML=`<h2>Add Item</h2><label>Device<select name="d" required onchange="cgDev(this.value)"><option value="">Select a device</option>${opts("Device Type")}</select></label><label>Brand<input name="b" list="cg-bl" required autocomplete="off" placeholder="e.g. HP"><datalist id="cg-bl"></datalist></label><label>Model (optional)<input name="m" autocomplete="off" placeholder="e.g. ProDesk 400"></label><div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Add</button></div>`;
  d.onsubmit=e=>{if(e.submitter&&e.submitter.value!=="ok")return;cgAdd({preventDefault(){},target:d})};
  $("dlg").showModal();
}
function catOld(){
  if(!cats().includes(catSel))catSel="Source";
  if(catSel==="Brand and Model")return catalogView();
  const items=catItems();
  return `<div class="panel"><h2>Category</h2><p style="margin:0 0 12px;color:var(--mute)">Manage the choices that appear in the dropdown fields across the app.</p>
  <form onsubmit="catAdd(event)">
  <label>Dropdown<select onchange="catSel=this.value;msg='';render()">${cats().map(c=>`<option ${c===catSel?"selected":""}>${c}</option>`).join("")}</select></label>
  <label>New item<input name="v" required placeholder="Type a new ${catSel.toLowerCase()}"></label>
  <div class="wide"><button class="pri">Add item</button><p class="msg">${esc(msg)}</p></div></form></div>
  <div class="panel"><h2>${catSel} items</h2>${items.length?`<div class="scroll"><table><tr><th>Item</th><th>Action</th></tr>${items.map((v,i)=>`<tr><td>${esc(v)}</td><td><button class="sec edit" onclick="catEdit(${i})">Edit</button><button class="sec del" onclick="catDel(${i})">Delete</button></td></tr>`).join("")}</table></div>`:`<p class="empty">No items yet. Add the first one above.</p>`}</div>`;
}
function cats(){return[...CATS,...db.lists["Allocate To"].filter(t=>!CATS.includes(t))]}
function catItems(){if(catSel==="Source")return db.sources.filter(s=>s.id>100).map(s=>s.name);return db.lists[catSel]=db.lists[catSel]||[]}
function catEdit(i){
  const old=catItems()[i],d=$("dform");
  d.innerHTML=`<h2>Edit ${esc(catSel)} item</h2><label>Name<input name="v" value="${esc(old)}" required></label><div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Save</button></div>`;
  d.onsubmit=e=>{
    if(e.submitter&&e.submitter.value!=="ok")return;
    const v=new FormData(d).get("v").trim();if(!v||v===old)return;
    if(catItems().some((x,j)=>j!==i&&x.toLowerCase()===v.toLowerCase())){msg="That item already exists.";render();return}
    catRename(i,old,v);
  };
  $("dlg").showModal();
}
function catRename(i,old,v){
  const A=db.assets;
  if(catSel==="Source"){db.sources.filter(x=>x.id>100)[i].name=v}
  else{
    db.lists[catSel][i]=v;
    if(catSel==="Device Type"){A.forEach(a=>{if(a.type===old)a.type=v});if(db.catalog[old]){db.catalog[v]=db.catalog[old];delete db.catalog[old]}}
    if(catSel==="Brand")A.forEach(a=>{if(a.brand===old){a.brand=v;a.model=(v+" "+(a.mdl||"")).trim()}});
    if(catSel==="Model")A.forEach(a=>{if(a.mdl===old){a.mdl=v;a.model=((a.brand||"")+" "+v).trim()}});
    if(catSel==="Condition")A.forEach(a=>{if(a.cond===old)a.cond=v});
    if(catSel==="Allocate To"){db.lists[v]=db.lists[old]||[];delete db.lists[old]}
  }
  fixTypes();save();msg="Updated "+old+" to "+v+".";render();
}
function rcType(){const t=$("rc-type").value,bs=Object.keys(db.catalog[t]||{});fillSel("rc-brand",bs.map(b=>[b,b]),t?(bs.length?"Select a brand":"No brands. Add them in Category"):"Select a device type first");fillSel("rc-model",[],"Select a model")}
function rcBrand(){const t=$("rc-type").value,b=$("rc-brand").value,ms=(db.catalog[t]||{})[b]||[];fillSel("rc-model",ms.map(m=>[m,m]),b&&!ms.length?"No models. Add them in Category":"Select a model")}
function catRows(){const r=[];Object.keys(db.catalog).forEach(d=>{if(!db.lists["Device Type"].includes(d))return;Object.keys(db.catalog[d]).forEach(b=>{const ms=db.catalog[d][b];if(!ms.length)r.push({d,b,m:null});else ms.forEach(m=>r.push({d,b,m}))})});return r}
function catalogViewOld(){
  const rows=catRows();
  return `<div class="panel"><h2>Category</h2><p style="margin:0 0 12px;color:var(--mute)">Build the brands and models for each device. The Receive menu shows only what you add here.</p>
  <form onsubmit="cgAdd(event)">
  <label>Dropdown<select onchange="catSel=this.value;msg='';render()">${cats().map(c=>`<option ${c===catSel?"selected":""}>${c}</option>`).join("")}</select></label>
  <label>Device<select name="d" required onchange="cgDev(this.value)"><option value="">Select a device</option>${opts("Device Type")}</select></label>
  <label>Brand<input name="b" list="cg-bl" required autocomplete="off" placeholder="e.g. HP"><datalist id="cg-bl"></datalist></label>
  <label>Model (optional)<input name="m" autocomplete="off" placeholder="e.g. ProDesk 400"></label>
  <div class="wide"><button class="pri">Add</button><p class="msg">${esc(msg)}</p></div></form></div>
  <div class="panel"><h2>Devices, brands and models</h2>${rows.length?`<div class="scroll"><table><tr><th>Device</th><th>Brand</th><th>Model</th><th>Action</th></tr>${rows.map((r,i)=>`<tr><td>${esc(r.d)}</td><td>${esc(r.b)}</td><td>${r.m===null?"-":esc(r.m)}</td><td><button class="sec edit" onclick="cgEdit(${i})">Edit</button><button class="sec del" onclick="cgDel(${i})">Delete</button></td></tr>`).join("")}</table></div>`:`<p class="empty">Nothing added yet. Choose a device, type a brand and a model, then click Add.</p>`}</div>`;
}
function cgDev(d){$("cg-bl").innerHTML=Object.keys(db.catalog[d]||{}).map(b=>`<option value="${esc(b)}">`).join("")}
function cgAdd(e){
  e.preventDefault();const f=new FormData(e.target),d=f.get("d"),b=f.get("b").trim(),m=(f.get("m")||"").trim();
  if(!d||!b)return;
  const c=db.catalog[d]=db.catalog[d]||{},ex=Object.keys(c).find(x=>x.toLowerCase()===b.toLowerCase()),bn=ex||b;
  if(ex&&!m){msg="That brand already exists under "+d+".";render();return}
  const ms=c[bn]=c[bn]||[];
  if(m){if(ms.some(x=>x.toLowerCase()===m.toLowerCase())){msg="That model already exists under "+bn+".";render();return}ms.push(m)}
  save();msg="Added "+d+" > "+bn+(m?" > "+m:"")+".";render();
}
function cgDelOld(i){
  const r=catRows()[i];
  ask("Delete "+(r.m===null?"brand "+r.b:"model "+r.m+" under "+r.b)+" from "+r.d+"?",()=>{
    const c=db.catalog[r.d];if(r.m===null)delete c[r.b];else c[r.b]=c[r.b].filter(x=>x!==r.m);
    save();msg="Deleted.";render();
  });
}
function cgEdit(i){
  const r=catRows()[i],d=$("dform");
  d.innerHTML=`<h2>Edit entry</h2>
  <label>Device<select name="d" required>${db.lists["Device Type"].map(t=>`<option ${t===r.d?"selected":""}>${esc(t)}</option>`).join("")}</select></label>
  <label>Brand<input name="b" value="${esc(r.b)}" required></label>
  <label>Model${r.m===null?" (optional)":""}<input name="m" value="${esc(r.m||"")}" ${r.m===null?"":"required"}></label>
  <div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Save</button></div>`;
  d.onsubmit=e=>{
    if(e.submitter&&e.submitter.value!=="ok")return;
    const f=new FormData(d),nd=f.get("d"),nb=f.get("b").trim(),nm=f.get("m").trim();
    if(!nb||(r.m!==null&&!nm))return;cgRename(r,nd,nb,nm);
  };
  $("dlg").showModal();
}
function cgRename(r,nd,nb,nm){
  const cat=db.catalog,tc=cat[nd]=cat[nd]||{};
  const exB=Object.keys(tc).find(x=>x.toLowerCase()===nb.toLowerCase());
  const tb=(nd===r.d&&r.b.toLowerCase()===nb.toLowerCase())?r.b:(exB||nb);
  const same=nd===r.d&&tb===r.b;
  if(nm){if((tc[tb]||[]).some(x=>x.toLowerCase()===nm.toLowerCase()&&!(same&&x===r.m))){msg="That model already exists under "+tb+".";render();return}}
  else if(exB&&!same&&r.m===null){msg="That brand already exists under "+nd+".";render();return}
  const oc=cat[r.d];
  if(r.m===null)delete oc[r.b];else oc[r.b]=oc[r.b].filter(x=>x!==r.m);
  const ms=tc[tb]=tc[tb]||[];
  if(nm&&!ms.includes(nm))ms.push(nm);
  db.assets.forEach(a=>{
    if(a.type===r.d&&a.brand===r.b&&(r.m===null||a.mdl===r.m)){
      a.type=nd;a.brand=tb;if(r.m!==null)a.mdl=nm;
      a.model=(tb+" "+(a.mdl||"")).trim();
    }
  });
  save();msg="Updated.";render();
}
function cgEditOld(i){
  const r=catRows()[i],d=$("dform");
  d.innerHTML=`<h2>Edit ${esc(r.d)}</h2><label>Brand<input name="b" value="${esc(r.b)}" required></label>${r.m===null?"":`<label>Model<input name="m" value="${esc(r.m)}" required></label>`}<div style="display:flex;gap:8px;justify-content:flex-end"><button class="sec" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Save</button></div>`;
  d.onsubmit=e=>{
    if(e.submitter&&e.submitter.value!=="ok")return;
    const f=new FormData(d),nb=f.get("b").trim(),nm=r.m===null?null:f.get("m").trim();
    if(!nb||(r.m!==null&&!nm))return;cgRename(r,nb,nm);
  };
  $("dlg").showModal();
}
function cgRenameOld(r,nb,nm){
  const c=db.catalog[r.d];
  if(nb!==r.b){
    if(Object.keys(c).some(x=>x!==r.b&&x.toLowerCase()===nb.toLowerCase())){msg="That brand already exists.";render();return}
    c[nb]=c[r.b];delete c[r.b];
    db.assets.forEach(a=>{if(a.type===r.d&&a.brand===r.b){a.brand=nb;a.model=(nb+" "+(a.mdl||"")).trim()}});
  }
  if(r.m!==null&&nm!==r.m){
    const ms=c[nb],j=ms.indexOf(r.m);
    if(ms.some((x,k)=>k!==j&&x.toLowerCase()===nm.toLowerCase())){msg="That model already exists.";render();return}
    ms[j]=nm;db.assets.forEach(a=>{if(a.type===r.d&&a.brand===nb&&a.mdl===r.m){a.mdl=nm;a.model=(nb+" "+nm).trim()}});
  }
  save();msg="Updated.";render();
}
function catAdd(e){
  e.preventDefault();const v=new FormData(e.target).get("v").trim();if(!v)return;
  if(catItems().some(x=>x.toLowerCase()===v.toLowerCase())){msg="That item already exists.";render();return}
  if(catSel==="Source")db.sources.push({id:Date.now(),name:v,kind:"Custom"});else db.lists[catSel].push(v);
  fixTypes();save();msg="Added "+v+".";render();
}
async function verifyAdmin(pw){const r=await post("auth.php",{action:"verify",p:pw});return !!r.ok}
function delFlow(doDelete,text){
  const d=$("dform"),dlg=$("dlg"),red="background:#e11d1d;border-color:#e11d1d;color:#fff";
  if(ME&&ME.role!=="Super Admin"){d.innerHTML=`<h2>Not Allowed</h2><p>Only the Super Admin can delete items.</p><div style="text-align:right"><button class="pri" value="close">OK</button></div>`;d.onsubmit=null;dlg.showModal();return}
  const step2=err=>{
    d.innerHTML=`<h2>Super Admin Password</h2><p style="margin:0 0 8px">Enter the Super Admin password to delete.</p><label>Password<input type="password" name="pw" autocomplete="current-password" required></label><p class="msg" style="color:var(--bad)">${esc(err||"")}</p><div style="display:flex;gap:8px;justify-content:flex-end"><button class="pri" style="${red}" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Delete</button></div>`;
    d.onsubmit=async e=>{
      if(!(e.submitter&&e.submitter.value==="ok"))return;
      e.preventDefault();
      const pw=new FormData(d).get("pw");
      if(await verifyAdmin(pw)){dlg.close();doDelete()}else step2("Wrong password. Please try again.");
    };
    setTimeout(()=>{const i=d.querySelector("input");if(i)i.focus()},0);
  };
  d.innerHTML=`<h2>Confirm</h2><p>${esc(text||"Want To Delete It?")}</p><div style="display:flex;gap:8px;justify-content:flex-end"><button class="pri" style="${red}" value="no" formnovalidate>No</button><button class="pri" value="yes">Yes</button></div>`;
  d.onsubmit=e=>{if(e.submitter&&e.submitter.value==="yes"){e.preventDefault();step2()}};
  dlg.showModal();
}
function catDel(i){delFlow(()=>catDelNow(i))}
function cgDel(i){
  const r=catRows()[i];
  delFlow(()=>{const c=db.catalog[r.d];if(r.m===null)delete c[r.b];else c[r.b]=c[r.b].filter(x=>x!==r.m);save();msg="Deleted.";render()});
}
function catDelNow(i){
  if(catSel==="Source"){const s=db.sources.filter(x=>x.id>100)[i];if(db.assets.some(a=>a.sourceId==s.id)){msg="Cannot delete: devices were received from this source.";render();return}db.sources=db.sources.filter(x=>x.id!==s.id)}
  else{const rm=db.lists[catSel].splice(i,1)[0];if(catSel==="Device Type")delete db.catalog[rm]}
  fixTypes();save();msg="Item deleted.";render();
}
let rp={t:"to",from:"",to:"",tt:"All",dv:"All"};
const wh=a=>{if(a.toName)return{ty:a.toType||"-",nm:a.toName};const m=/^(.*) \((.*)\)$/.exec(a.holder||"");return m?{ty:m[2],nm:m[1]}:{ty:"-",nm:a.holder||"-"}};
function rpData(){return db.assets.filter(a=>a.status==="Allocated"&&(!rp.from||(a.adate||"")>=rp.from)&&(!rp.to||(a.adate||"")<=rp.to)&&(rp.tt==="All"||wh(a).ty===rp.tt)&&(rp.dv==="All"||a.type===rp.dv))}
let rpMsg="";
let rpPage="",ar={dt:"All",st:"All",q:""};
const REPS=[["Master Report","Allocation to: who received what, and product wise distribution.","master"],["Asset Register Report","All devices with their latest status: In Stock, Allocated, Repair or Damage.","asset"],["Allocation Count","Every allocation by person or place, with each device type and its count.","all"],["Allocation Report","The current allocations list, with search by Allocate To and Name, and a PDF to save.","alloc"],["Stock Data","All stock data: quantity and status for every device type, brand and model.","stock"],["Itemwise Report","Every product item by item: Device Type, Brand, Model, then each Serial with its Allocate To and Name. Opens the PDF directly.","item"]];
function rpOpen(i){const k=REPS[i][2];if(k==="item"){viewIW();return}rpPage=k;rpMsg="";msg="";render()}
function rpBack(){rpPage="";rpMsg="";msg="";render()}
function report(){
  if(rpPage==="master")return reportMaster();
  if(rpPage==="asset")return assetReport();
  if(rpPage==="all")return allAllocReport();
  if(rpPage==="alloc")return allocReport();
  if(rpPage==="stock")return stockReport();
  return `<div class="panel"><h2>Reports</h2><p class="msg" id="rp-msg"></p><div class="scroll"><table><tr><th>SL No.</th><th>Report</th><th>Description</th></tr>${REPS.map((r,i)=>`<tr class="urow" onclick="rpOpen(${i})"><td>${i+1}</td><td><a class="rlink">${esc(r[0])}</a></td><td>${esc(r[1])}</td></tr>`).join("")}</table></div></div>`;
}
function arData(){
  const q=ar.q.trim().toLowerCase();
  return db.assets.filter(a=>(ar.dt==="All"||a.type===ar.dt)&&(ar.st==="All"||a.status===ar.st)&&(!q||[a.tag,a.serial,a.type,bk(a),mk(a),a.holder].join(" ").toLowerCase().includes(q))).sort((x,y)=>x.id-y.id);
}
function arModel(){
  const d=arData();
  return{d,head:["Device ID","Device Type","Brand","Model","Serial","Source","Received Date","Status","Allocated To","Allocation Date"],rows:d.map(a=>{const al=a.status==="Allocated";return [a.tag,a.type,bk(a),mk(a),a.serial||"-",src(a.sourceId),fd(a.rdate),a.status,al?a.holder:"-",al?fd(a.adate):"-"]})};
}
function arTable(){
  const d=arData();
  if(!d.length)return `<p class="empty">No devices match these filters.</p>`;
  const c={};d.forEach(a=>{c[a.status]=(c[a.status]||0)+1});
  const sum=`<div class="afsum"><b>${d.length}</b> device${d.length===1?"":"s"}: ${Object.keys(c).map(k=>`${esc(k)} <b>${c[k]}</b>`).join(", ")}</div>`;
  return sum+`<div class="scroll"><table><tr><th>Device ID</th><th>Device Type</th><th>Brand</th><th>Model</th><th>Serial</th><th>Source</th><th>Received Date</th><th>Status</th><th>Allocated To</th><th>Allocation Date</th></tr>${d.map(a=>{const al=a.status==="Allocated";return `<tr><td>${a.tag}</td><td>${esc(a.type)}</td><td>${esc(bk(a))}</td><td>${esc(mk(a))}</td><td>${esc(a.serial)||"-"}</td><td>${esc(src(a.sourceId))}</td><td>${fd(a.rdate)}</td><td><span class="chip s-${a.status.split(" ")[0]}">${esc(a.status)}</span></td><td>${al?esc(a.holder):"-"}</td><td>${al?fd(a.adate):"-"}</td></tr>`}).join("")}</table></div>`;
}
function arRefresh(){$("ar-wrap").innerHTML=arTable()}
function assetReport(){
  const sel=(a,b)=>a===b?"selected":"";
  return `<div class="panel"><h2>Asset Register Report</h2>
  <div class="catbar"><button class="sec" onclick="rpBack()">&larr; Back to Reports</button><button class="pri" onclick="viewAsset()">View Report</button></div>
  <p class="msg">${esc(msg)}</p>
  <div class="afbar">
  <label>Device Type<select id="ar-dt" onchange="ar.dt=this.value;arRefresh()"><option>All</option>${TYPES.map(t=>`<option ${sel(t,ar.dt)}>${esc(t)}</option>`).join("")}</select></label>
  <label>Status<select id="ar-st" onchange="ar.st=this.value;arRefresh()"><option>All</option>${["In stock","Allocated","Repair","Damage"].map(t=>`<option ${sel(t,ar.st)}>${t}</option>`).join("")}</select></label>
  <label>Search<input id="ar-q" type="search" autocomplete="off" value="${esc(ar.q)}" placeholder="Device ID, serial, brand, model, holder" oninput="ar.q=this.value;arRefresh()"></label>
  <button type="button" class="sec" onclick="ar={dt:'All',st:'All',q:''};render()">Clear Filter</button></div>
  <div id="ar-wrap">${arTable()}</div></div>`;
}
function arFilterText(){return "Device Type: "+ar.dt+"    Status: "+ar.st+(ar.q.trim()?"    Search: "+ar.q.trim():"")+"    Generated: "+fd(today())}
function viewAsset(){
  const m=arModel();
  if(!m.d.length){msg="No devices match these filters.";render();return}
  const dlg=$("dlg"),f=$("dform");
  f.innerHTML=`<div class="rvbar noprint"><button class="sec" value="cancel" formnovalidate>Close</button><span id="rmsg" class="rmsg"></span><span class="rvact"><button type="button" class="sec" onclick="printReport()">Print</button><button type="button" class="pri" onclick="saveAsset()">Save PDF</button></span></div>
  <div class="paper rpt" id="rpt">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Asset Register Report</div></div><span></span></div>
  <div class="pf">${esc(arFilterText())}</div>
  <div class="scroll"><table><tr>${m.head.map(h=>`<th>${h}</th>`).join("")}</tr>${m.rows.map(r=>`<tr>${r.map(c=>`<td>${esc(c)}</td>`).join("")}</tr>`).join("")}</table></div></div>`;
  f.onsubmit=null;dlg.style.maxWidth="1200px";dlg.onclose=()=>{dlg.style.maxWidth=""};dlg.showModal();
}
async function pdfOut(doc,fname,say){
  const blob=doc.output("blob");let dl=null;
  try{dl=window.claude?await window.claude.use("downloads"):null}catch(e){}
  if(dl){try{await dl.save({filename:fname,data:blob});say("PDF saved.")}catch(e){say(e&&e.code==="declined"?"Download cancelled.":"The PDF could not be saved.")}}
  else{doc.save(fname);say("PDF downloaded.")}
}
async function saveAsset(){
  const rm=$("rmsg"),say=t=>{if(rm)rm.textContent=t},J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){say("The PDF tool could not load. Check your internet connection.");return}
  const m=arModel(),doc=new J({unit:"pt",format:"a4",orientation:"landscape"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  try{const g=lg();if(g)doc.addImage(g,"PNG",30,22,48,48)}catch(e){}
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(0);doc.text("Jamuna Oil PLC",W/2,46,{align:"center"});
  doc.setFontSize(14);doc.text("Asset Register Report",W/2,68,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(9);doc.setTextColor(90);doc.text(arFilterText(),W/2,86,{align:"center"});
  doc.autoTable({startY:98,head:[m.head],body:m.rows,theme:"grid",styles:{fontSize:8,cellPadding:3,textColor:[30,30,30]},headStyles:{fillColor:[21,128,55],textColor:255},margin:{left:30,right:30,bottom:30}});
  const pc=doc.getNumberOfPages();
  for(let i=1;i<=pc;i++){doc.setPage(i);doc.setFontSize(8);doc.setTextColor(120);doc.text("Page "+i+" of "+pc,W/2,H-14,{align:"center"})}
  await pdfOut(doc,"Asset-Register-Report-"+fd(today())+".pdf",say);
}
function reportMaster(){
  const sel=(v,x)=>v===x?"selected":"";
  return `<div class="panel noprint"><h2>Master Report</h2>
  <div class="catbar"><button class="sec" onclick="rpBack()">&larr; Back to Reports</button></div>
  <form onsubmit="return false">
  <label>Report<select onchange="rp.t=this.value;rpMsg='';render()"><option value="to" ${sel(rp.t,"to")}>Allocation to: who received what</option><option value="prod" ${sel(rp.t,"prod")}>Product wise distribution</option></select></label>
  <label>Allocate to<select onchange="rp.tt=this.value;rpMsg='';render()"><option>All</option>${db.lists["Allocate To"].map(t=>`<option ${sel(rp.tt,t)}>${esc(t)}</option>`).join("")}</select></label>
  <label>Device<select onchange="rp.dv=this.value;rpMsg='';render()"><option>All</option>${TYPES.map(t=>`<option ${sel(rp.dv,t)}>${esc(t)}</option>`).join("")}</select></label>
  ${dfield({label:"From date",val:rp.from,chg:"rp.from=iso(this.value);rpMsg=(this.value&&!rp.from)?'Enter a valid date. Future dates are not allowed.':'';render()"})}
  ${dfield({label:"To date",val:rp.to,chg:"rp.to=iso(this.value);rpMsg=(this.value&&!rp.to)?'Enter a valid date. Future dates are not allowed.':'';render()"})}
  <div class="wide"><button type="button" class="pri" onclick="viewReport()">View Report</button> <button type="button" class="sec" onclick="rp={t:rp.t,from:'',to:'',tt:'All',dv:'All'};rpMsg='';render()">Clear filters</button><p class="msg">${esc(rpMsg)}</p></div></form></div>
  <div class="panel"><p style="margin:0 0 6px"><b>${rpData().length}</b> allocated device${rpData().length===1?"":"s"} match the current filters.</p><p style="margin:0;color:var(--mute)">Choose a report and filters, then click View Report. In the report you can print it or save it as a PDF.</p></div>`;
}
function rpModel(){
  const d=rpData(),pk=a=>a.type+" / "+bk(a)+" / "+mk(a),wk=a=>{const w=wh(a);return w.ty+" | "+w.nm};
  const sl=a=>String(a.id).padStart(5,"0"),g={},groups=[];let head;
  if(rp.t==="to"){
    head=["ALLC ID","Device ID","Device Type","Brand","Model","Serial","Allocation date"];
    d.forEach(a=>{(g[wk(a)]=g[wk(a)]||[]).push(a)});
    Object.keys(g).sort().forEach(k=>{const w=wh(g[k][0]);groups.push({t:w.nm+" ("+w.ty+"): "+g[k].length+" device"+(g[k].length>1?"s":""),r:g[k].map(a=>[allcId(a),a.tag,a.type,bk(a),mk(a),a.serial||"-",fd(a.adate)])})});
  }else{
    head=["ALLC ID","Device ID","Allocated to","Name","Serial","Allocation date"];
    d.forEach(a=>{(g[pk(a)]=g[pk(a)]||[]).push(a)});
    Object.keys(g).sort().forEach(k=>{const f=g[k][0],st=db.assets.filter(x=>x.status==="In stock"&&x.type===f.type&&bk(x)===bk(f)&&mk(x)===mk(f)).length;groups.push({t:k,r:g[k].map(a=>{const w=wh(a);return [allcId(a),a.tag,w.ty,w.nm,a.serial||"-",fd(a.adate)]})})});
  }
  return{d,head,groups,name:rp.t==="to"?"Allocation to: who received what":"Product wise distribution"};
}
function viewReport(){
  const m=rpModel();
  if(!m.d.length){rpMsg="No allocations match these filters.";render();return}
  const n=m.head.length,dlg=$("dlg"),f=$("dform");
  const flt="Allocate to: "+rp.tt+"    Device: "+rp.dv+"    From: "+fd(rp.from)+"    To: "+fd(rp.to)+"    Generated: "+fd(today());
  f.innerHTML=`<div class="rvbar noprint"><button class="sec" value="cancel" formnovalidate>Close</button><span id="rmsg" class="rmsg"></span><span class="rvact"><button type="button" class="sec" onclick="printReport()">Print</button><button type="button" class="pri" onclick="runReport()">Save PDF</button></span></div>
  <div class="paper rpt" id="rpt">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Report on Product Distribution</div><div class="p3">${esc(m.name)}</div></div><span></span></div>
  <div class="pf">${esc(flt)}</div>
  <div class="scroll"><table><tr>${m.head.map(h=>`<th>${h}</th>`).join("")}</tr>${m.groups.map(g=>`<tr class="grp"><td colspan="${n}">${esc(g.t)}</td></tr>`+g.r.map(r=>`<tr>${r.map(c=>`<td>${esc(c)}</td>`).join("")}</tr>`).join("")).join("")}</table></div></div>`;
  f.onsubmit=null;dlg.style.maxWidth="1000px";dlg.onclose=()=>{dlg.style.maxWidth=""};dlg.showModal();
}
function printReport(){
  document.body.classList.add("pv");
  window.addEventListener("afterprint",()=>document.body.classList.remove("pv"),{once:true});
  try{window.print()}catch(e){document.body.classList.remove("pv");const rm=$("rmsg");if(rm)rm.textContent="Printing is not available here."}
}
async function runReport(){
  const J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){rpMsg="The PDF tool could not load. Check your internet connection and try again.";render();return}
  const d=rpData();
  if(!d.length){rpMsg="No allocations match these filters.";render();return}
  const names={to:"Allocation to: who received what",prod:"Product wise distribution"};
  const pk=a=>a.type+" / "+bk(a)+" / "+mk(a),wk=a=>{const w=wh(a);return w.ty+" | "+w.nm};
  const sl=a=>String(a.id).padStart(5,"0"),g={};
  let head,body=[],n;
  const grp=(txt,span)=>[{content:txt,colSpan:span,styles:{fillColor:[214,236,230],fontStyle:"bold",textColor:[20,40,35]}}];
  if(rp.t==="to"){
    n=7;head=[["ALLC ID","Device ID","Device Type","Brand","Model","Serial","Allocation date"]];
    d.forEach(a=>{(g[wk(a)]=g[wk(a)]||[]).push(a)});
    Object.keys(g).sort().forEach(k=>{const w=wh(g[k][0]);body.push(grp(w.nm+" ("+w.ty+"): "+g[k].length+" device"+(g[k].length>1?"s":""),n));g[k].forEach(a=>body.push([allcId(a),a.tag,a.type,bk(a),mk(a),a.serial||"-",fd(a.adate)]))});
  }else{
    n=6;head=[["ALLC ID","Device ID","Allocated to","Name","Serial","Allocation date"]];
    d.forEach(a=>{(g[pk(a)]=g[pk(a)]||[]).push(a)});
    Object.keys(g).sort().forEach(k=>{const f=g[k][0],st=db.assets.filter(x=>x.status==="In stock"&&x.type===f.type&&bk(x)===bk(f)&&mk(x)===mk(f)).length;body.push(grp(k,n));g[k].forEach(a=>{const w=wh(a);body.push([allcId(a),a.tag,w.ty,w.nm,a.serial||"-",fd(a.adate)])})});
  }
  const doc=new J({unit:"pt",format:"a4"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(20);doc.text("Jamuna Oil PLC",W/2,50,{align:"center"});
  doc.setFontSize(14);doc.text("Report on Product Distribution",W/2,74,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(12);doc.text(names[rp.t],W/2,96,{align:"center"});
  doc.setFontSize(9);doc.setTextColor(90);
  doc.text("Allocate to: "+rp.tt+"    Device: "+rp.dv+"    From: "+fd(rp.from)+"    To: "+fd(rp.to)+"    Generated: "+fd(today()),W/2,114,{align:"center"});
  doc.autoTable({startY:128,head,body,theme:"grid",styles:{fontSize:8,cellPadding:4,textColor:[30,30,30]},headStyles:{fillColor:[21,128,55],textColor:255},margin:{left:30,right:30,bottom:36}});
  const pc=doc.getNumberOfPages();
  for(let i=1;i<=pc;i++){doc.setPage(i);doc.setFontSize(8);doc.setTextColor(120);doc.text("Page "+i+" of "+pc,W/2,H-18,{align:"center"})}
  const blob=doc.output("blob"),fname="Jamuna-Oil-"+(rp.t==="to"?"Allocation-Report":"Product-Distribution-Report")+"-"+fd(today())+".pdf";
  let dl=null;try{dl=window.claude?await window.claude.use("downloads"):null}catch(e){}
  if(dl){
    try{await dl.save({filename:fname,data:blob});rpMsg="Report created. Open the saved PDF file to view it."}
    catch(e){rpMsg=e&&e.code==="declined"?"Download cancelled.":"The PDF could not be saved."}
  }else{
    doc.save(fname);rpMsg="Report downloaded.";
  }
  const rm=$("rmsg");if(rm)rm.textContent=rpMsg;
  render();
}
function reportOld(){
  const d=rpData(),pk=a=>a.type+" / "+bk(a)+" / "+mk(a),wk=a=>{const w=wh(a);return w.ty+" | "+w.nm};
  const people=new Set(d.map(wk)).size,prods=new Set(d.map(pk)).size;
  const g={};let head,body;
  if(rp.t==="to"){
    d.forEach(a=>{(g[wk(a)]=g[wk(a)]||[]).push(a)});
    head="<tr><th>Device ID</th><th>Device Name</th><th>Brand</th><th>Model</th><th>Serial</th><th>Allocation date</th></tr>";
    body=Object.keys(g).sort().map(k=>{const w=wh(g[k][0]);return `<tr class="grp"><td colspan="7">${esc(w.nm)} (${esc(w.ty)}): ${g[k].length} device${g[k].length>1?"s":""}</td></tr>`+g[k].map(a=>`<tr><td>${a.tag}</td><td>${esc(a.type)}</td><td>${esc(bk(a))}</td><td>${esc(mk(a))}</td><td>${esc(a.serial)||"-"}</td><td>${fd(a.adate)}</td></tr>`).join("")}).join("");
  }else{
    d.forEach(a=>{(g[pk(a)]=g[pk(a)]||[]).push(a)});
    head="<tr><th>Device ID</th><th>Allocated to</th><th>Name</th><th>Serial</th><th>Allocation date</th></tr>";
    body=Object.keys(g).sort().map(k=>{const f=g[k][0],st=db.assets.filter(x=>x.status==="In stock"&&x.type===f.type&&bk(x)===bk(f)&&mk(x)===mk(f)).length;return `<tr class="grp"><td colspan="6">${esc(k)}: ${g[k].length} allocated, ${st} in stock</td></tr>`+g[k].map(a=>{const w=wh(a);return `<tr><td>${a.tag}</td><td>${esc(w.ty)}</td><td>${esc(w.nm)}</td><td>${esc(a.serial)||"-"}</td><td>${fd(a.adate)}</td></tr>`}).join("")}).join("");
  }
  const sel=(v,x)=>v===x?"selected":"";
  return `<div class="panel noprint"><h2>Reports</h2>
  <form onsubmit="return false">
  <label>Report<select onchange="rp.t=this.value;render()"><option value="to" ${sel(rp.t,"to")}>Allocation to: who received what</option><option value="prod" ${sel(rp.t,"prod")}>Product wise distribution</option></select></label>
  <label>Allocate to<select onchange="rp.tt=this.value;render()"><option>All</option>${db.lists["Allocate To"].map(t=>`<option ${sel(rp.tt,t)}>${esc(t)}</option>`).join("")}</select></label>
  <label>Device<select onchange="rp.dv=this.value;render()"><option>All</option>${TYPES.map(t=>`<option ${sel(rp.dv,t)}>${esc(t)}</option>`).join("")}</select></label>
  <label>From date<input type="date" value="${rp.from}" onchange="rp.from=this.value;render()"></label>
  <label>To date<input type="date" value="${rp.to}" onchange="rp.to=this.value;render()"></label>
  <div class="wide"><button type="button" class="sec" onclick="rp={t:rp.t,from:'',to:'',tt:'All',dv:'All'};render()">Clear filters</button></div></form></div>
  <div class="stats"><div class="stat" style="background:#2563eb"><b>${d.length}</b><span>Devices allocated</span></div><div class="stat" style="background:#15803d"><b>${people}</b><span>Recipients</span></div><div class="stat" style="background:#7e22ce"><b>${prods}</b><span>Products</span></div></div>
  <div class="panel"><h2>${rp.t==="to"?"Allocation to: who received what":"Product wise distribution"}</h2>${d.length?`<div class="scroll"><table>${head}${body}</table></div>`:`<p class="empty">No allocations match these filters.</p>`}</div>`;
}
function allocGroup(a){
  const w=wh(a),rf=(a.allocRef||"").trim().toLowerCase();
  return db.assets.filter(x=>x.status==="Allocated"&&(rf?(x.allocRef||"").trim().toLowerCase()===rf:(a.allocId?x.allocId===a.allocId:(!x.allocId&&wh(x).nm===w.nm&&wh(x).ty===w.ty&&x.adate===a.adate))));
}
const nowT=()=>{const n=new Date();let h=n.getHours();const ap=h>=12?"PM":"AM";h=h%12||12;return String(h).padStart(2,"0")+":"+String(n.getMinutes()).padStart(2,"0")+" "+ap};
const uq=a=>[...new Set(a)];
const fd=d=>/^\d{4}-\d{2}-\d{2}$/.test(d||"")?d.split("-").reverse().join("-"):(d||"-");
const lg=()=>{const i=document.querySelector(".brand img");return i?i.src:""};
function vInfo(a){
  const l=allocGroup(a);
  return{l,ref:(a.allocRef||"").trim(),names:uq(l.map(x=>{const w=wh(x);return w.nm+" ("+w.ty+")"})),dates:uq(l.map(x=>fd(x.adate)))};
}
function vRows(v){
  const mr=v.names.length>1,md=v.dates.length>1;
  const key=x=>x.type+"|"+bk(x)+"|"+mk(x),order=[],grp={};
  v.l.forEach(x=>{const k=key(x);if(!grp[k]){grp[k]=[];order.push(k)}grp[k].push(x)});
  const head=["Device Name","Brand","Model","Serial No","Quantity","Total"].concat(mr?["Allocate To"]:[],md?["Date"]:[]);
  const rows=[];
  order.forEach(k=>{const g=grp[k],sum=g.length;   // each device row has Quantity 1, so the item total is the sum
    g.forEach((x,i)=>{const w=wh(x);rows.push([x.type,bk(x),mk(x),x.serial||"-","1",i===0?{span:g.length,v:String(sum)}:null].concat(mr?[w.nm+" ("+w.ty+")"]:[],md?[fd(x.adate)]:[]))});
  });
  return{head,rows};
}
function viewPdf(id){
  const a=db.assets.find(x=>x.id===id),v=vInfo(a),r=vRows(v),d=$("dform"),dlg=$("dlg");
  d.innerHTML=`<div class="paper">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Agrabad,Chattogram</div></div><span></span></div>
  <div class="pm2"><div><div>Reference No. : <b>${esc(v.ref||"-")}</b></div><div style="height:1.4em"></div><div>Allocate To : <b>${esc(v.names.join(", "))}</b></div></div><div>Date: <b>${esc(v.dates.join(", "))}</b></div></div>
  <div class="scroll"><table><tr>${r.head.map(h=>`<th>${h}</th>`).join("")}</tr>${r.rows.map(row=>`<tr>${row.map(c=>c===null?"":(c&&typeof c==="object"?`<td rowspan="${c.span}" style="text-align:center;vertical-align:middle;font-weight:700">${esc(c.v)}</td>`:`<td>${esc(c)}</td>`)).join("")}</tr>`).join("")}</table></div>
  <div class="psign"><span>Approved by</span><span>Sender</span><span>Reciever</span></div></div>
  <div style="display:flex;gap:8px;align-items:center;justify-content:flex-end;margin-top:12px"><span id="vmsg" style="margin-right:auto;color:var(--mute);font-size:13px"></span><button class="sec" value="cancel" formnovalidate>Close</button><button type="button" class="pri" onclick="saveVoucher(${id})">Save PDF</button></div>`;
  d.onsubmit=null;dlg.style.maxWidth="900px";dlg.onclose=()=>{dlg.style.maxWidth=""};dlg.showModal();
}
function viewPdfOld(id){
  const a=db.assets.find(x=>x.id===id),v=vInfo(a),d=$("dform"),dlg=$("dlg");
  d.innerHTML=`<div class="paper">
  <div class="p1">Jamuna Oil PLC</div><div class="p2">IT Device Allocation Voucher</div>
  <div class="pmeta"><span><b>Allocation No.:</b> ${v.no}</span><span><b>Date:</b> ${esc(v.date)}</span><span><b>Allocated to:</b> ${esc(v.w.nm)} (${esc(v.w.ty)})</span></div>
  <div class="scroll"><table><tr><th>Device ID</th><th>Device Name</th><th>Brand</th><th>Model</th><th>Serial</th></tr>${v.l.map(x=>`<tr><td>${x.tag}</td><td>${esc(x.type)}</td><td>${esc(bk(x))}</td><td>${esc(mk(x))}</td><td>${esc(x.serial)||"-"}</td></tr>`).join("")}</table></div>
  <div class="psign"><span>Issued by</span><span>Received by</span></div></div>
  <div style="display:flex;gap:8px;align-items:center;justify-content:flex-end;margin-top:12px"><span id="vmsg" style="margin-right:auto;color:var(--mute);font-size:13px"></span><button class="sec" value="cancel" formnovalidate>Close</button><button type="button" class="pri" onclick="saveVoucher(${id})">Save PDF</button></div>`;
  d.onsubmit=null;dlg.style.maxWidth="900px";dlg.onclose=()=>{dlg.style.maxWidth=""};dlg.showModal();
}
async function saveVoucher(id){
  const vm=$("vmsg"),J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){vm.textContent="The PDF tool could not load. Check your internet connection.";return}
  const a=db.assets.find(x=>x.id===id),v=vInfo(a),r=vRows(v);
  const doc=new J({unit:"pt",format:"a4"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  try{const g=lg();if(g)doc.addImage(g,"PNG",40,28,54,54)}catch(e){}
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(0);doc.text("Jamuna Oil PLC",W/2,56,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(12);doc.text("Agrabad,Chattogram",W/2,76,{align:"center"});
  doc.setFontSize(11);
  doc.text("Reference No. : "+(v.ref||"-"),40,120);
  const nl=doc.splitTextToSize("Allocate To : "+v.names.join(", "),W-240);
  doc.text(nl,40,148);doc.text("Date: "+v.dates.join(", "),W-40,120,{align:"right"});
  doc.autoTable({startY:148+nl.length*14+6,head:[r.head],body:r.rows.map(row=>row.filter(c=>c!==null).map(c=>c&&typeof c==="object"?{content:c.v,rowSpan:c.span,styles:{halign:"center",valign:"middle",fontStyle:"bold"}}:c)),theme:"grid",styles:{fontSize:10,cellPadding:6,textColor:[0,0,0],lineColor:[0,0,0],lineWidth:0.5},headStyles:{fillColor:[255,255,255],textColor:[0,0,0],fontStyle:"bold"},columnStyles:{4:{halign:"center"},5:{halign:"center"}},margin:{left:40,right:40}});
  let y=doc.lastAutoTable.finalY+90;if(y>H-60){doc.addPage();y=100}
  doc.setFontSize(11);doc.text("Approved by",40,y);doc.text("Sender",W/2,y,{align:"center"});doc.text("Reciever",W-40,y,{align:"right"});
  const base=(v.ref||v.names[0]||"voucher").replace(/[^A-Za-z0-9]+/g,"-").replace(/^-|-$/g,"")||"voucher";
  const blob=doc.output("blob"),fname="Allocation-"+base+"-"+fd(a.adate||today())+".pdf";
  let dl=null;try{dl=window.claude?await window.claude.use("downloads"):null}catch(e){}
  if(dl){try{await dl.save({filename:fname,data:blob});vm.textContent="PDF saved."}catch(e){vm.textContent=e&&e.code==="declined"?"Download cancelled.":"The PDF could not be saved."}}
  else{doc.save(fname);vm.textContent="PDF downloaded."}
}
async function saveVoucherOld(id){
  const vm=$("vmsg"),J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){vm.textContent="The PDF tool could not load. Check your internet connection.";return}
  const a=db.assets.find(x=>x.id===id),v=vInfo(a);
  const doc=new J({unit:"pt",format:"a4"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(20);doc.text("Jamuna Oil PLC",W/2,50,{align:"center"});
  doc.setFontSize(14);doc.text("IT Device Allocation Voucher",W/2,74,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(10);
  doc.text("Allocation No.: "+v.no,40,104);doc.text("Date: "+v.date,W/2,104,{align:"center"});doc.text("Allocated to: "+v.w.nm+" ("+v.w.ty+")",W-40,104,{align:"right"});
  doc.autoTable({startY:120,head:[["Device ID","Device Name","Brand","Model","Serial"]],body:v.l.map(x=>[x.tag,x.type,bk(x),mk(x),x.serial||"-"]),theme:"grid",styles:{fontSize:9,cellPadding:5,textColor:[30,30,30]},headStyles:{fillColor:[21,128,55],textColor:255},margin:{left:40,right:40}});
  let y=doc.lastAutoTable.finalY+90;if(y>H-60){doc.addPage();y=120}
  doc.setDrawColor(40);doc.line(40,y,200,y);doc.line(W-200,y,W-40,y);
  doc.setFontSize(10);doc.text("Issued by",120,y+14,{align:"center"});doc.text("Received by",W-120,y+14,{align:"center"});
  const blob=doc.output("blob"),fname="Allocation-Voucher-"+v.no+"-"+(a.adate||today())+".pdf";
  let dl=null;try{dl=window.claude?await window.claude.use("downloads"):null}catch(e){}
  if(dl){try{await dl.save({filename:fname,data:blob});vm.textContent="PDF saved."}catch(e){vm.textContent=e&&e.code==="declined"?"Download cancelled.":"The PDF could not be saved."}}
  else{doc.save(fname);vm.textContent="PDF downloaded."}
}
let dq="";
function stockHtml(){
  const m={};db.assets.forEach(a=>{const k=a.type+"|"+bk(a)+"|"+mk(a);(m[k]=m[k]||{t:a.type,b:bk(a),m:mk(a),q:0}).q+=a.status==="In stock"?1:0});
  const q=dq.trim().toLowerCase();
  const rows=Object.values(m).filter(r=>!q||(r.t+" "+r.b+" "+r.m).toLowerCase().includes(q)).sort((x,y)=>(x.t+x.b+x.m).localeCompare(y.t+y.b+y.m));
  return rows.length?`<table><tr><th>Device Type</th><th>Brand</th><th>Model</th><th>Quantity</th><th>Status</th></tr>${rows.map(r=>`<tr><td>${esc(r.t)}</td><td>${esc(r.b)}</td><td>${esc(r.m)}</td><td><b>${r.q}</b></td><td><span class="chip" style="background:${r.q?"#15803d":"#e60000"};color:#fff;font-weight:500;padding:2px 12px">${r.q?"In Stock":"Out Of Stock"}</span></td></tr>`).join("")}</table>`:`<p class="empty">${db.assets.length?"No items match your search.":"No devices received yet."}</p>`;
}
function actList(){const act=[];db.assets.forEach(a=>a.hist.forEach(h=>act.push({d:h.d,tm:h.tm||"",tag:a.tag,t:h.t})));act.reverse().sort((x,y)=>y.d<x.d?-1:y.d>x.d?1:0);return act}
function actAll(){
  const act=actList();
  return `<div class="panel"><h2>Log Activity</h2>
  <div class="catbar"><button class="sec" onclick="go('Dashboard')">&larr; Back to Dashboard</button></div>
  ${act.length?`<div class="scroll"><table><tr><th>Date and Time</th><th>Device ID</th><th>Activity</th></tr>${act.map(x=>`<tr><td>${fd(x.d)}${x.tm?" "+x.tm:""}</td><td>${x.tag}</td><td>${esc(x.t)}</td></tr>`).join("")}</table></div>`:`<p class="empty">No activity yet.</p>`}</div>`;
}
function usersPage(){
  const sa=ME&&ME.role==="Super Admin";
  const rows=UL.map((x,i)=>{const adm=x.role==="Super Admin";return `<tr class="urow"${adm?"":` onclick="uPerm(${i})"`}><td>${esc(x.u)}</td><td>${esc(x.role)}</td><td>${adm?"All menus":esc(x.perms.map(m=>LBL[m]||m).join(", ")||"None")}</td><td>${adm?"-":`<button class="sec edit" onclick="event.stopPropagation();uPerm(${i})">Permissions</button><button class="sec del" onclick="event.stopPropagation();uDel(${i})">Delete</button>`}</td></tr>`}).join("");
  return `<div class="panel"><h2>User Management</h2>
  <p style="text-align:center;margin:0 0 14px">Current user: <b>${esc(ME?ME.u:"")}</b> <span class="chip rolechip">${esc(ME?ME.role:"")}</span></p>
  ${sa?`<div class="catbar"><button class="pri" onclick="uAddDlg()">Add User</button></div><p class="msg">${esc(msg)}</p>
  <div class="scroll"><table><tr><th>Username</th><th>Role</th><th>Menu Access</th><th>Action</th></tr>${rows}</table></div>`:`<p class="empty" style="text-align:center">Only the Super Admin can add users and change menu permissions.</p>`}</div>`;
}
function uAddDlg(){
  const d=$("dform"),dlg=$("dlg");
  d.innerHTML=`<h2>Add User</h2><label>UserName<input name="u" autocomplete="off" required></label><label>Password<input type="password" name="p" autocomplete="new-password" required minlength="6"></label><p class="msg" id="uerr" style="color:var(--bad)"></p><div style="display:flex;gap:8px;justify-content:flex-end"><button class="pri" style="background:#e11d1d;border-color:#e11d1d;color:#fff" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Add</button></div>`;
  d.onsubmit=async e=>{
    if(!(e.submitter&&e.submitter.value==="ok"))return;
    e.preventDefault();const f=new FormData(d),u=f.get("u").trim();
    if(!u){$("uerr").textContent="Enter a username.";return}
    const r=await UM.add(u,f.get("p"));
    if(r.ok){dlg.close();UL=await UM.list();msg="User added. Click the user to set menu permissions.";render()}
    else $("uerr").textContent=r.error||"Could not add the user.";
  };
  dlg.showModal();
}
function uPerm(i){
  const x=UL[i];if(!x)return;const d=$("dform"),dlg=$("dlg");
  d.innerHTML=`<h2>Permissions: ${esc(x.u)}</h2><p style="margin:0 0 8px;color:var(--mute)">Tick the menus this user can open.</p>${MENUS.map(m=>`<label class="chk"><input type="checkbox" name="m" value="${m}" ${x.perms.includes(m)?"checked":""}> ${LBL[m]||m}</label>`).join("")}<p class="msg" id="uerr" style="color:var(--bad)"></p><div style="display:flex;gap:8px;justify-content:flex-end"><button class="pri" style="background:#e11d1d;border-color:#e11d1d;color:#fff" value="cancel" formnovalidate>Cancel</button><button class="pri" value="ok">Save</button></div>`;
  d.onsubmit=async e=>{
    if(!(e.submitter&&e.submitter.value==="ok"))return;
    e.preventDefault();
    const r=await UM.setPerms(x.u,new FormData(d).getAll("m"));
    if(r.ok){dlg.close();UL=await UM.list();msg="Permissions saved for "+x.u+".";render()}
    else $("uerr").textContent=r.error||"Could not save the permissions.";
  };
  dlg.showModal();
}
function uDel(i){
  const x=UL[i];if(!x)return;const u=x.u;
  delFlow(async()=>{await UM.del(u);UL=await UM.list();msg="User deleted.";render()});
}
function ss(sel){
  if(!sel||sel._ss)return;sel._ss=1;
  const w=document.createElement("div");w.className="ss";
  const b=document.createElement("button");b.type="button";b.className="ssb";
  const p=document.createElement("div");p.className="ssp";p.hidden=true;
  const i=document.createElement("input");i.type="search";i.className="ssi";i.placeholder="Search";i.autocomplete="off";
  const l=document.createElement("div");l.className="ssl";
  p.append(i,l);sel.before(w);w.append(sel,b,p);sel.classList.add("ssh");
  const label=()=>{const o=sel.options[sel.selectedIndex];b.textContent=o?o.text:"";b.classList.toggle("ssph",!sel.value)};
  const pick=o=>{sel.value=o.value;sel.dispatchEvent(new Event("change",{bubbles:true}));label();p.hidden=true};
  const build=()=>{
    const q=i.value.trim().toLowerCase();l.innerHTML="";
    const opts=[...sel.options].filter(o=>o.value&&o.text.toLowerCase().includes(q));
    if(!opts.length){const e=document.createElement("div");e.className="sse";e.textContent=sel.options.length>1?"No results found":"No options available";l.append(e);return}
    opts.forEach(o=>{const d=document.createElement("div");d.className="sso"+(o.value===sel.value?" sel":"");d.textContent=o.text;d.onclick=e=>{e.preventDefault();pick(o)};l.append(d)});
  };
  b.onclick=e=>{e.preventDefault();const open=p.hidden;document.querySelectorAll(".ssp").forEach(x=>x.hidden=true);if(open){p.hidden=false;i.value="";build();i.focus()}};
  p.onclick=e=>e.preventDefault();
  i.oninput=build;
  i.onkeydown=e=>{if(e.key==="Escape"){p.hidden=true;b.focus()}else if(e.key==="Enter"){e.preventDefault();const f=[...sel.options].find(o=>o.value&&o.text.toLowerCase().includes(i.value.trim().toLowerCase()));if(f)pick(f)}};
  new MutationObserver(()=>{label();if(!p.hidden)build()}).observe(sel,{childList:true});
  label();
}
function initSS(){document.querySelectorAll("select[data-ss]").forEach(ss)}
document.addEventListener("click",e=>document.querySelectorAll(".ssp").forEach(p=>{if(!p.hidden&&!p.parentNode.contains(e.target))p.hidden=true}));
let invSel=new Set(),invShown=[];
const canDel=()=>!ME||ME.role==="Super Admin";
function invTog(id,on){on?invSel.add(id):invSel.delete(id);const h=document.getElementById("inv-all");if(h)h.checked=invShown.length>0&&invShown.every(i=>invSel.has(i))}
function invAll(on){invShown.forEach(id=>on?invSel.add(id):invSel.delete(id));document.querySelectorAll("input.invck").forEach(c=>{c.checked=invSel.has(+c.dataset.id)})}
function delItem(id){
  const a=db.assets.find(x=>x.id===id);if(!a)return;
  const ids=invSel.has(id)&&invSel.size>1?[...invSel].filter(i=>db.assets.some(x=>x.id===i)):[id];
  const many=ids.length>1;
  delFlow(()=>{
    const gone=new Set(ids);
    db.assets=db.assets.filter(x=>!gone.has(x.id));
    draft.ids=draft.ids.filter(x=>!gone.has(x));ids.forEach(i=>{delete draft.serials[i];invSel.delete(i)});
    save();msg="";render();
  },many?"Do You Want To Delete Selected Items? ("+ids.length+" selected)":"Do You Want To Delete This Item?");
}
const allcId=a=>a.allocNo?"ALLC-"+String(a.allocNo).padStart(4,"0"):"-";
const refUsed=r=>{const k=(r||"").trim().toLowerCase();return k?db.assets.find(a=>a.allocRef&&a.allocRef.trim().toLowerCase()===k):null};
const refMsg=(r,u)=>"Reference No. \""+r.trim()+"\" is already used by "+allcId(u)+". Each allocation needs its own new Reference No.";
let af={to:"",who:""};
function curList(){return db.assets.filter(a=>a.status==="Allocated"&&(!af.to||wh(a).ty===af.to)&&(!af.who||wh(a).nm===af.who)).sort((x,y)=>(x.allocNo||0)-(y.allocNo||0)||x.id-y.id)}
function curTable(){
  const cur=curList();
  if(!cur.length)return `<p class="empty">${af.to||af.who?"No allocations match this filter.":"Nothing allocated yet."}</p>`;
  const g={};cur.forEach(a=>{const k=a.type+" "+bk(a)+" "+mk(a);g[k]=(g[k]||0)+1});
  const sum=(af.to||af.who)?`<div class="afsum"><b>${cur.length}</b> item${cur.length===1?"":"s"} allocated to ${af.who?`<b>${esc(af.who)}</b>`:esc(af.to)}: ${Object.keys(g).sort().map(k=>`${esc(k)} <b>&times;${g[k]}</b>`).join(", ")}</div>`:"";
  return sum+`<div class="scroll"><table><tr><th>ALLC ID</th><th>Device ID</th><th>Reference No.</th><th>Device Type</th><th>Brand</th><th>Model</th><th>Serial Number</th><th>Allocate To</th><th>Name</th><th>Allocated on</th><th>Action</th></tr>${cur.map((a,i)=>{const kf=x=>x.allocNo||("x"+x.id),k=kf(a),pf=i>0?kf(cur[i-1]):null,nx=i<cur.length-1?kf(cur[i+1]):null;return (i>0&&k!==pf?`<tr class="gsp"><td colspan="11"></td></tr>`:"")+`<tr class="g${k!==pf?" gf":""}${k!==nx?" gl":""}"><td>${allcId(a)}</td><td>${a.tag}</td><td>${esc(a.allocRef)||"-"}</td><td>${esc(a.type)}</td><td>${esc(bk(a))}</td><td>${esc(mk(a))}</td><td>${esc(a.serial)||"-"}</td><td>${esc(wh(a).ty)}</td><td>${esc(wh(a).nm)}</td><td>${fd(a.adate)}</td><td><button class="sec" onclick="viewPdf(${a.id})">PDF</button><button class="sec" onclick="ret(${a.id})">Return</button></td></tr>`}).join("")}</table></div>`;
}
function curFilter(){
  const names=db.lists[af.to]||[];
  return `<div class="afbar"><label>Allocate To<select id="af-to" onchange="afTo(this.value)"><option value="">All</option>${db.lists["Allocate To"].map(t=>`<option ${t===af.to?"selected":""}>${esc(t)}</option>`).join("")}</select></label>
  <label>Name<select data-ss id="af-name" onchange="afWho(this.value)"><option value="">${!af.to?"Select a type first":names.length?"All names":"No names yet"}</option>${names.map(n=>`<option ${n===af.who?"selected":""}>${esc(n)}</option>`).join("")}</select></label>
  <button type="button" class="sec" onclick="afClear()">Clear Filter</button></div>`;
}
function afTo(v){af.to=v;af.who="";const ns=db.lists[v]||[];fillSel("af-name",ns.map(n=>[n,n]),!v?"Select a type first":ns.length?"All names":"No names yet");$("cur-wrap").innerHTML=curTable()}
function afWho(v){af.who=v;$("cur-wrap").innerHTML=curTable()}
function afClear(){af={to:"",who:""};render()}
function allocPie(){
  const cnt={};db.assets.filter(a=>a.status==="Allocated").forEach(a=>{const t=wh(a).ty;cnt[t]=(cnt[t]||0)+1});
  const keys=Object.keys(cnt).sort((x,y)=>cnt[y]-cnt[x]),tot=keys.reduce((n,k)=>n+cnt[k],0);
  if(!tot)return `<p class="empty">No devices are allocated yet.</p>`;
  const col=i=>{const ti=Math.max(db.lists["Allocate To"].indexOf(keys[i]),0);return AAC[ti%AAC.length][1]},R=80,cx=100,cy=100;let a0=-Math.PI/2;
  const slices=keys.map((k,i)=>{
    const f=cnt[k]/tot,a1=a0+f*2*Math.PI;let path;
    if(keys.length===1)path=`<circle cx="${cx}" cy="${cy}" r="${R}" fill="${col(i)}"/>`;
    else{const x0=cx+R*Math.cos(a0),y0=cy+R*Math.sin(a0),x1=cx+R*Math.cos(a1),y1=cy+R*Math.sin(a1);path=`<path d="M${cx} ${cy}L${x0.toFixed(2)} ${y0.toFixed(2)}A${R} ${R} 0 ${f>.5?1:0} 1 ${x1.toFixed(2)} ${y1.toFixed(2)}Z" fill="${col(i)}" stroke="#fff" stroke-width="2"/>`}
    const am=(a0+a1)/2,lx=cx+R*.62*Math.cos(am),ly=cy+R*.62*Math.sin(am);
    const lab=f>=.07?`<text x="${lx.toFixed(1)}" y="${ly.toFixed(1)}" text-anchor="middle" dominant-baseline="middle" font-size="11" font-weight="700" fill="#fff">${Math.round(f*100)}%</text>`:"";
    a0=a1;return path+lab;
  }).join("");
  return `<div class="pie"><svg viewBox="0 0 200 200" width="190" height="190" role="img" aria-label="Allocation by Allocate To">${slices}</svg><div class="legend">${keys.map((k,i)=>`<p><i style="background:${col(i)}"></i>${esc(k)}: <b>${cnt[k]}</b> (${(cnt[k]/tot*100).toFixed(1)}%)</p>`).join("")}<p style="margin-top:8px;color:var(--mute);font-size:12px">Total allocated: ${tot}</p></div></div>`;
}
const themeDark=()=>{const t=document.documentElement.dataset.theme;return t?t==="dark":!!(window.matchMedia&&matchMedia("(prefers-color-scheme:dark)").matches)};
function setNight(on){document.documentElement.dataset.theme=on?"dark":"light";try{localStorage.setItem("itdm-theme",on?"dark":"light")}catch(e){}}
function pmToggle(e){e.stopPropagation();const d=$("pdrop");if(d)d.hidden=!d.hidden}
document.addEventListener("click",e=>{const d=$("pdrop");if(d&&!d.hidden&&!d.parentNode.contains(e.target))d.hidden=true});
function pmDo(k){const d=$("pdrop");if(d)d.hidden=true;if(k==="detail")detailDlg();else if(k==="setting")settingDlg();else if(k==="pw")pwDlg();else logout()}
function openDlg(html,w,onsubmit){const d=$("dform"),dlg=$("dlg");d.innerHTML=html;d.onsubmit=onsubmit||null;dlg.style.maxWidth=w||"";dlg.onclose=()=>{dlg.style.maxWidth=""};dlg.showModal()}
const REDBTN='style="background:#e11d1d;border-color:#e11d1d;color:#fff"';
function detailDlg(){
  const sa=ME.role==="Super Admin";
  openDlg(`<h2>User Detail</h2>
  <table class="kv"><tr><th>Username</th><td>${esc(ME.u)}</td></tr><tr><th>Role</th><td>${esc(ME.role)}</td></tr><tr><th>Created On</th><td>${ME.created?fd(ME.created.slice(0,10)):"-"}</td></tr></table>
  <h3 style="margin:14px 0 6px;font-size:14px">Menu Permissions</h3>
  <div class="permlist">${MENUS.map(m=>{const on=sa||ME.perms.includes(m);return `<div class="${on?"pon":"poff"}"><span>${on?"&#10003;":"&#10007;"}</span> ${LBL[m]||m}</div>`}).join("")}</div>
  <div style="text-align:right;margin-top:12px"><button class="pri" value="close">Close</button></div>`,"460px");
}
function settingDlg(){
  openDlg(`<h2>Setting</h2>
  <div class="setrow"><span>Night Mode</span><label class="sw"><input type="checkbox" ${themeDark()?"checked":""} onchange="setNight(this.checked)"><span class="sl"></span></label></div>
  <div style="text-align:right;margin-top:14px"><button class="pri" value="close">Close</button></div>`,"420px");
}
function pwDlg(){
  openDlg(`<h2>Change Password</h2>
  <div class="pwgrid"><div class="pwrules"><h4>Password Rules</h4><ul><li>Use at least 6 characters.</li><li>The new password must be different from the current password.</li><li>The new password and Confirm New Password must match.</li><li>Letters and numbers together make a stronger password.</li></ul></div>
  <div class="pwform"><label>Username<input value="${esc(ME.u)}" readonly></label><label>Current Password<input type="password" name="cp" autocomplete="current-password" required></label><label>New Password<input type="password" name="np" autocomplete="new-password" required minlength="6"></label><label>Confirm New Password<input type="password" name="cf" autocomplete="new-password" required></label><p class="msg" id="pwerr" style="color:var(--bad)"></p></div></div>
  <div style="display:flex;gap:8px;justify-content:flex-start;margin-top:12px"><button class="pri" value="ok">Update</button><button class="pri" ${REDBTN} value="cancel" formnovalidate>Cancel</button></div>`,"760px",async e=>{
    if(!(e.submitter&&e.submitter.value==="ok"))return;
    e.preventDefault();const f=new FormData($("dform")),cp=f.get("cp"),np=f.get("np"),cf=f.get("cf"),er=t=>{$("pwerr").textContent=t};
    if(np.length<6){er("The new password must have at least 6 characters.");return}
    if(np===cp){er("The new password must be different from the current password.");return}
    if(np!==cf){er("The new password and Confirm New Password do not match.");return}
    const r=await changePw(cp,np);
    if(r.ok){$("dform").innerHTML=`<h2>Change Password</h2><p>Your password was updated.</p><div style="text-align:right"><button class="pri" value="close">OK</button></div>`;$("dform").onsubmit=null}
    else er(r.error||"Could not update the password.");
  });
}
const EYE='<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M1 12s4-7 11-7 11 7 11 7-4 7-11 7S1 12 1 12z"/><circle cx="12" cy="12" r="3"/></svg>';
const BLD='<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 21V8l7-4v17M10 21V10l11 4v7M3 21h18M6 11h1M6 14h1M6 17h1M14 15h1M14 18h1"/></svg>';
const AAC=[["#e8e4ff","#4338ca"],["#cffafe","#0e7490"],["#dcfce7","#15803d"],["#ffedd5","#c2410c"],["#fce7f3","#be185d"],["#fef9c3","#a16207"]];
const AVC=["#7c3aed","#0891b2","#16a34a","#ea580c","#db2777","#ca8a04"];
let aa={to:"All",q:""},aaShown=[];
const aaIni=n=>((n.match(/[A-Za-z\u0980-\u09FF]+/g)||["?"]).slice(0,2).map(w=>w[0]).join("")).toUpperCase();
function aaGroups(){
  const g={},q=aa.q.trim().toLowerCase();
  db.assets.filter(a=>a.status==="Allocated").forEach(a=>{const w=wh(a),k=w.ty+"|"+w.nm;(g[k]=g[k]||{ty:w.ty,nm:w.nm,l:[]}).l.push(a)});
  return Object.values(g).filter(x=>(aa.to==="All"||x.ty===aa.to)&&(!q||x.nm.toLowerCase().includes(q))).sort((a,b)=>(a.ty+a.nm).localeCompare(b.ty+b.nm));
}
function aaItems(x){const c={};x.l.forEach(a=>{const k=[a.type,bk(a),mk(a)].join(" ").toUpperCase();c[k]=(c[k]||0)+1});return Object.entries(c).sort((a,b)=>b[1]-a[1]||a[0].localeCompare(b[0]))}
function aaTable(){
  aaShown=aaGroups();
  if(!aaShown.length)return `<p class="empty">No allocations match these filters.</p>`;
  const tot=aaShown.reduce((n,x)=>n+x.l.length,0);
  const rows=aaShown.map((x,i)=>{
    const ti=Math.max(db.lists["Allocate To"].indexOf(x.ty),0),it=aaItems(x),last=x.l.map(a=>a.adate||"").sort().pop();
    const av=x.ty==="Employee"?`<span class="aav" style="background:${AVC[ti%AVC.length]}">${esc(aaIni(x.nm))}</span>`:`<span class="aav" style="background:${AAC[ti%AAC.length][0]};color:${AAC[ti%AAC.length][1]}">${BLD}</span>`;
    return `<tr><td><div class="aas">${av}<div><a class="aan" onclick="allView(${i})">${esc(x.nm)}</a><div class="aasub">Last allocated ${fd(last)}</div></div></div></td>
    <td><span class="aab" style="background:${AAC[ti%AAC.length][0]};color:${AAC[ti%AAC.length][1]}">&bull; ${esc(x.ty)}</span></td>
    <td class="aah">${it.map(([k,n])=>`<div><span>${esc(k)}</span><b>&times; ${n}</b></div>`).join("")}</td>
    <td class="aat">${x.l.length}</td><td><button type="button" class="vbtn" onclick="allView(${i})">${EYE} View</button></td></tr>`}).join("");
  return `<div class="afsum"><b>${aaShown.length}</b> assigned: <b>${tot}</b> device${tot===1?"":"s"} in total</div><div class="scroll"><table class="aatbl"><tr><th>Assigned To</th><th>Type</th><th>What They Hold</th><th style="text-align:right">Total Items</th><th></th></tr>${rows}</table></div>`;
}
function aaRefresh(){$("aa-wrap").innerHTML=aaTable()}
function allAllocReport(){
  const sel=(a,b)=>a===b?"selected":"";
  return `<div class="panel"><h2>Allocation Count</h2>
  <div class="catbar"><button class="sec" onclick="rpBack()">&larr; Back to Reports</button><button class="pri" onclick="viewAA()">View PDF</button></div>
  <p class="msg" id="aa-msg"></p>
  <div class="afbar">
  <label>Allocate To<select onchange="aa.to=this.value;aaRefresh()"><option>All</option>${db.lists["Allocate To"].map(t=>`<option ${sel(t,aa.to)}>${esc(t)}</option>`).join("")}</select></label>
  <label>Search Name<input type="search" autocomplete="off" value="${esc(aa.q)}" placeholder="Type a name" oninput="aa.q=this.value;aaRefresh()"></label>
  <button type="button" class="sec" onclick="aa={to:'All',q:''};render()">Clear Filter</button></div>
  <div id="aa-wrap">${aaTable()}</div></div>`;
}
function aaModel(){
  const gs=aaGroups();
  return{gs,tot:gs.reduce((n,x)=>n+x.l.length,0),head:["Assigned To","Type","What They Hold","Total Items"],rows:gs.map(x=>[x.nm,x.ty,aaItems(x),x.l.length])};
}
function aaFilterText(){return "Allocate To: "+aa.to+(aa.q.trim()?"    Name: "+aa.q.trim():"")+"    Generated: "+fd(today())}
function viewAA(){
  const m=aaModel();
  if(!m.gs.length){const e=$("aa-msg");if(e)e.textContent="No allocations match these filters.";return}
  openDlg(`<div class="rvbar noprint"><button class="sec" value="cancel" formnovalidate>Close</button><span id="rmsg" class="rmsg"></span><span class="rvact"><button type="button" class="sec" onclick="printReport()">Print</button><button type="button" class="pri" onclick="saveAA()">Save PDF</button></span></div>
  <div class="paper rpt" id="rpt">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Allocation Count Report</div></div><span></span></div>
  <div class="pf">${esc(aaFilterText())}</div>
  <div class="scroll"><table><tr>${m.head.map((h,i)=>`<th${i===3?' style="text-align:right"':""}>${h}</th>`).join("")}</tr>${m.rows.map(r=>`<tr><td>${esc(r[0])}</td><td>${esc(r[1])}</td><td>${r[2].map(([k,n])=>`<div class="aait"><span>${esc(k)}</span><b>&times; ${n}</b></div>`).join("")}</td><td style="text-align:right"><b>${r[3]}</b></td></tr>`).join("")}<tr><td colspan="3"><b>Total</b></td><td style="text-align:right"><b>${m.tot}</b></td></tr></table></div></div>`,"1000px");
}
async function saveAA(){
  const rm=$("rmsg"),say=t=>{if(rm)rm.textContent=t},J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){say("The PDF tool could not load. Check your internet connection.");return}
  const m=aaModel(),doc=new J({unit:"pt",format:"a4"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  try{const g=lg();if(g)doc.addImage(g,"PNG",30,22,48,48)}catch(e){}
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(0);doc.text("Jamuna Oil PLC",W/2,46,{align:"center"});
  doc.setFontSize(14);doc.text("Allocation Count Report",W/2,68,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(9);doc.setTextColor(90);doc.text(aaFilterText(),W/2,86,{align:"center"});
  const body=m.rows.map(r=>[r[0],r[1],r[2].map(([k,n])=>k+"   x "+n).join("\n"),String(r[3])]);
  body.push([{content:"Total",colSpan:3,styles:{fontStyle:"bold",halign:"right"}},{content:String(m.tot),styles:{fontStyle:"bold",halign:"right"}}]);
  doc.autoTable({startY:98,head:[m.head],body,theme:"grid",styles:{fontSize:8,cellPadding:4,textColor:[30,30,30],valign:"top"},headStyles:{fillColor:[21,128,55],textColor:255},columnStyles:{3:{halign:"right",cellWidth:62}},margin:{left:30,right:30,bottom:30}});
  const pc=doc.getNumberOfPages();
  for(let i=1;i<=pc;i++){doc.setPage(i);doc.setFontSize(8);doc.setTextColor(120);doc.text("Page "+i+" of "+pc,W/2,H-14,{align:"center"})}
  await pdfOut(doc,"Allocation-Count-Report-"+fd(today())+".pdf",say);
}
function allView(i){
  const x=aaShown[i];if(!x)return;
  const it=aaItems(x);
  openDlg(`<h2 style="margin:0 0 2px">${esc(x.nm)}</h2><p style="margin:0 0 10px;color:var(--mute)">${esc(x.ty)} &middot; ${x.l.length} item${x.l.length===1?"":"s"}</p>
  <div class="afsum">${it.map(([k,n])=>`${esc(k)} <b>&times; ${n}</b>`).join(" &nbsp;|&nbsp; ")}</div>
  <div class="scroll"><table><tr><th>Device ID</th><th>Device Type</th><th>Brand</th><th>Model</th><th>Serial</th><th>Reference No.</th><th>Allocated on</th></tr>${x.l.map(a=>`<tr><td>${a.tag}</td><td>${esc(a.type)}</td><td>${esc(bk(a))}</td><td>${esc(mk(a))}</td><td>${esc(a.serial)||"-"}</td><td>${esc(a.allocRef)||"-"}</td><td>${fd(a.adate)}</td></tr>`).join("")}</table></div>
  <div style="text-align:right;margin-top:12px"><button class="pri" value="close">Close</button></div>`,"900px");
}
const rid=n=>"RC-"+String(n).padStart(5,"0");
let rvShown=[];
function rvGroups(){
  const g={};
  db.assets.forEach(a=>{if(!a.recvNo)return;(g[a.recvNo]=g[a.recvNo]||{no:a.recvNo,date:a.rdate||"",sid:a.sourceId,ref:a.ref||"",name:a.recvName||"",by:a.recvBy||"",l:[]}).l.push(a)});
  return Object.values(g).sort((x,y)=>y.no-x.no);
}
let rf={src:"",name:"",from:"",to:""};
function rvFiltered(){return rvGroups().filter(x=>(!rf.src||String(x.sid)===rf.src)&&(!rf.name||x.name===rf.name)&&(!rf.from||(x.date||"")>=rf.from)&&(!rf.to||(x.date||"")<=rf.to))}
function recvTable(){
  rvShown=rvFiltered();
  if(!rvShown.length)return `<p class="empty">${rvGroups().length?"No receipts match this filter.":"Nothing received yet. Items you save will be listed here."}</p>`;
  return `<div class="scroll"><table class="aatbl"><tr><th>Receive ID</th><th>Received Date</th><th>Received From</th><th>Name</th><th>Received By</th><th style="text-align:right">Total Item Count</th><th></th></tr>${rvShown.map((x,i)=>`<tr><td><a class="aan" onclick="rvView(${i})"><b>${rid(x.no)}</b></a></td><td>${fd(x.date)}</td><td>${esc(src(x.sid))}</td><td>${esc(x.name)}</td><td>${esc(x.by)}</td><td class="aat">${x.l.length}</td><td><button type="button" class="vbtn" onclick="rvView(${i})">${EYE} View</button></td></tr>`).join("")}</table></div>`;
}
function rfRefresh(){$("rf-wrap").innerHTML=recvTable()}
function rfClear(){rf={src:"",name:"",from:"",to:""};render()}
function recvList(){
  const all=rvGroups(),names=[...new Set(all.map(x=>x.name).filter(Boolean))].sort((a,b)=>a.localeCompare(b));
  const srcs=db.sources.filter(x=>x.id>100||all.some(g=>g.sid===x.id));
  return `<div class="panel"><h2>Received List</h2>
  <div class="afbar" id="rf-bar">
  <label>Received From<select onchange="rf.src=this.value;rfRefresh()"><option value="">All</option>${srcs.map(x=>`<option value="${x.id}" ${String(x.id)===rf.src?"selected":""}>${esc(x.name)}</option>`).join("")}</select></label>
  <label>Name<select data-ss onchange="rf.name=this.value;rfRefresh()"><option value="">${names.length?"All names":"No names yet"}</option>${names.map(n=>`<option ${n===rf.name?"selected":""}>${esc(n)}</option>`).join("")}</select></label>
  ${dfield({label:"From date",id:"rf-from",val:rf.from,inp:"rf.from=iso(this.value);rfRefresh()"})}
  ${dfield({label:"To date",id:"rf-to",val:rf.to,inp:"rf.to=iso(this.value);rfRefresh()"})}
  <button type="button" class="sec" onclick="rfClear()">Clear Filter</button></div>
  <div id="rf-wrap">${recvTable()}</div></div>`;
}
function rvViewOld(i){
  const x=rvShown[i];if(!x)return;
  const c={},ord=[];
  x.l.forEach(a=>{const k=a.type+"|"+bk(a)+"|"+mk(a);if(!c[k]){c[k]={t:a.type,b:bk(a),m:mk(a),n:0};ord.push(k)}c[k].n++});
  openDlg(`<div class="rvh"><div><span>Receive ID</span><b>${rid(x.no)}</b></div><div><span>Received Date</span><b>${fd(x.date)}</b></div><div><span>Received From</span><b>${esc(src(x.sid))}</b></div><div><span>Name</span><b>${esc(x.name)}</b></div></div>${x.ref?`<p style="margin:0 0 10px;color:var(--mute);font-size:13px">Reference: ${esc(x.ref)}</p>`:""}
  <div class="scroll"><table><tr><th>Device Type</th><th>Brand</th><th>Model</th><th style="text-align:right">Quantity</th></tr>${ord.map(k=>c[k]).map(r=>`<tr><td>${esc(r.t)}</td><td>${esc(r.b)}</td><td>${esc(r.m)}</td><td style="text-align:right"><b>${r.n}</b></td></tr>`).join("")}<tr><td colspan="3"><b>Total</b></td><td style="text-align:right"><b>${x.l.length}</b></td></tr></table></div>
  <div style="text-align:right;margin-top:12px"><button class="pri" value="close">Close</button></div>`,"720px");
}
let ap={to:"",who:"",dv:"",from:"",dto:""};
const APH=["ALLC ID","Device ID","Reference No.","Device Type","Brand","Model","Serial Number","Allocate To","Name","Allocated on","Remarks"];
const apRow=a=>[allcId(a),a.tag,a.allocRef||"-",a.type,bk(a),mk(a),a.serial||"-",wh(a).ty,wh(a).nm,fd(a.adate),a.allocRemarks||""];
function apList(){return db.assets.filter(a=>a.status==="Allocated"&&(!ap.to||wh(a).ty===ap.to)&&(!ap.who||wh(a).nm===ap.who)&&(!ap.dv||a.type===ap.dv)&&(!ap.from||(a.adate||"")>=ap.from)&&(!ap.dto||(a.adate||"")<=ap.dto)).sort((x,y)=>x.id-y.id)}
function apAny(){return !!(ap.to||ap.who||ap.dv||ap.from||ap.dto)}
function apTable(){
  const l=apList();
  if(!l.length)return `<p class="empty">${apAny()?"No allocations match this filter.":"Nothing allocated yet."}</p>`;
  const g={};l.forEach(a=>{const k=a.type+" "+bk(a)+" "+mk(a);g[k]=(g[k]||0)+1});
  const sum=apAny()?`<div class="afsum"><b>${l.length}</b> item${l.length===1?"":"s"} allocated${ap.who?` to <b>${esc(ap.who)}</b>`:ap.to?` to ${esc(ap.to)}`:""}: ${Object.keys(g).sort().map(k=>`${esc(k)} <b>&times;${g[k]}</b>`).join(", ")}</div>`:"";
  return sum+`<div class="scroll"><table class="aatbl"><tr>${APH.map(h=>`<th>${h}</th>`).join("")}</tr>${l.map(a=>`<tr>${apRow(a).map((c,k)=>{if(k===0)return `<td><b>${esc(c)}</b></td>`;if(k===7){const ti=Math.max(db.lists["Allocate To"].indexOf(c),0);return `<td><span class="aab" style="background:${AAC[ti%AAC.length][0]};color:${AAC[ti%AAC.length][1]}">&bull; ${esc(c)}</span></td>`}return `<td>${esc(c)}</td>`}).join("")}</tr>`).join("")}</table></div>`;
}
function apFilter(){
  const names=db.lists[ap.to]||[];
  return `<div class="afbar" id="ap-bar"><label>Allocate To<select id="ap-to" onchange="apTo(this.value)"><option value="">All</option>${db.lists["Allocate To"].map(t=>`<option ${t===ap.to?"selected":""}>${esc(t)}</option>`).join("")}</select></label>
  <label>Name<select data-ss id="ap-name" onchange="apWho(this.value)"><option value="">${!ap.to?"Select a type first":names.length?"All names":"No names yet"}</option>${names.map(n=>`<option ${n===ap.who?"selected":""}>${esc(n)}</option>`).join("")}</select></label>
  <label>Device<select id="ap-dev" onchange="ap.dv=this.value;apRefresh()"><option value="">All</option>${TYPES.map(t=>`<option ${t===ap.dv?"selected":""}>${esc(t)}</option>`).join("")}</select></label>
  ${dfield({label:"From date",id:"ap-from",val:ap.from,inp:"ap.from=iso(this.value);apRefresh()"})}
  ${dfield({label:"To date",id:"ap-dto",val:ap.dto,inp:"ap.dto=iso(this.value);apRefresh()"})}
  <button type="button" class="sec" onclick="apClear()">Clear Filter</button></div>`;
}
function apRefresh(){$("ap-wrap").innerHTML=apTable()}
function apTo(v){ap.to=v;ap.who="";const ns=db.lists[v]||[];fillSel("ap-name",ns.map(n=>[n,n]),!v?"Select a type first":ns.length?"All names":"No names yet");$("ap-wrap").innerHTML=apTable()}
function apWho(v){ap.who=v;$("ap-wrap").innerHTML=apTable()}
function apClear(){ap={to:"",who:"",dv:"",from:"",dto:""};render()}
function allocReport(){
  return `<div class="panel"><h2>Allocation Report</h2>
  <div class="catbar"><button class="sec" onclick="rpBack()">&larr; Back to Reports</button><button class="pri" onclick="viewAP()">View PDF</button></div>
  <p class="msg" id="ap-msg"></p>
  ${apFilter()}
  <div id="ap-wrap">${apTable()}</div></div>`;
}
function apFilterText(){return "Allocate To: "+(ap.to||"All")+(ap.who?"    Name: "+ap.who:"")+"    Generated: "+fd(today())}
function apHeadLine(){return "Allocate To: "+(ap.to||"All")+(ap.who?"        Name: "+ap.who:"")+(ap.dv?"        Device: "+ap.dv:"")+(ap.from?"        From: "+fd(ap.from):"")+(ap.dto?"        To: "+fd(ap.dto):"")}
function apCols(){   // a column is dropped from the report when the filter already fixes its value
  const drop=[];if(ap.to)drop.push(7);if(ap.who)drop.push(8);
  const keep=APH.map((h,i)=>i).filter(i=>!drop.includes(i));
  return{head:keep.map(i=>APH[i]),row:a=>{const r=apRow(a);return keep.map(i=>r[i])}};
}
function viewAP(){
  const l=apList();
  if(!l.length){const e=$("ap-msg");if(e)e.textContent="No allocations match this filter.";return}
  const c=apCols();
  openDlg(`<div class="rvbar noprint"><button class="sec" value="cancel" formnovalidate>Close</button><span id="rmsg" class="rmsg"></span><span class="rvact"><button type="button" class="sec" onclick="printReport()">Print</button><button type="button" class="pri" onclick="saveAP()">Save PDF</button></span></div>
  <div class="paper rpt" id="rpt">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Allocation Report</div><div class="p3">${esc(apHeadLine())}</div></div><span></span></div>
  <div class="pf">Generated: ${fd(today())}</div>
  <div class="scroll"><table><tr>${c.head.map(h=>`<th>${h}</th>`).join("")}</tr>${l.map(a=>`<tr>${c.row(a).map(x=>`<td>${esc(x)}</td>`).join("")}</tr>`).join("")}<tr><td colspan="${c.head.length-2}"><b>Total</b></td><td><b>${l.length}</b></td><td></td></tr></table></div></div>`,"1200px");
}
async function saveAP(){
  const rm=$("rmsg"),say=t=>{if(rm)rm.textContent=t},J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){say("The PDF tool could not load. Check your internet connection.");return}
  const l=apList(),c=apCols(),doc=new J({unit:"pt",format:"a4",orientation:"landscape"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  try{const g=lg();if(g)doc.addImage(g,"PNG",30,22,48,48)}catch(e){}
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(0);doc.text("Jamuna Oil PLC",W/2,46,{align:"center"});
  doc.setFontSize(14);doc.text("Allocation Report",W/2,66,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(11);doc.setTextColor(40);doc.text(apHeadLine(),W/2,83,{align:"center"});
  doc.setFontSize(9);doc.setTextColor(100);doc.text("Generated: "+fd(today()),W/2,97,{align:"center"});
  const body=l.map(c.row);
  body.push([{content:"Total",colSpan:c.head.length-2,styles:{fontStyle:"bold",halign:"right"}},{content:String(l.length),styles:{fontStyle:"bold"}},""]);
  doc.autoTable({startY:108,head:[c.head],body,theme:"grid",styles:{fontSize:8,cellPadding:3,textColor:[30,30,30]},headStyles:{fillColor:[21,128,55],textColor:255},margin:{left:30,right:30,bottom:30}});
  const pc=doc.getNumberOfPages();
  for(let k=1;k<=pc;k++){doc.setPage(k);doc.setFontSize(8);doc.setTextColor(120);doc.text("Page "+k+" of "+pc,W/2,H-14,{align:"center"})}
  await pdfOut(doc,"Allocation-Report-"+fd(today())+".pdf",say);
}
let sd={q:""};
function sdRows(){
  const m={};db.assets.forEach(a=>{const k=a.type+"|"+bk(a)+"|"+mk(a);(m[k]=m[k]||{t:a.type,b:bk(a),m:mk(a),q:0}).q+=a.status==="In stock"?1:0});
  const q=sd.q.trim().toLowerCase();
  return Object.values(m).filter(r=>!q||(r.t+" "+r.b+" "+r.m).toLowerCase().includes(q)).sort((x,y)=>(x.t+x.b+x.m).localeCompare(y.t+y.b+y.m));
}
const sdBadge=q=>`<span class="chip" style="background:${q?"#15803d":"#e60000"};color:#fff;font-weight:500;padding:2px 12px">${q?"In Stock":"Out Of Stock"}</span>`;
function sdTable(){
  const r=sdRows();
  if(!r.length)return `<p class="empty">${db.assets.length?"No items match your search.":"No devices received yet."}</p>`;
  return `<div class="scroll"><table><tr><th>Device Type</th><th>Brand</th><th>Model</th><th>Quantity</th><th>Status</th></tr>${r.map(x=>`<tr><td>${esc(x.t)}</td><td>${esc(x.b)}</td><td>${esc(x.m)}</td><td><b>${x.q}</b></td><td>${sdBadge(x.q)}</td></tr>`).join("")}</table></div>`;
}
function sdRefresh(){$("sd-wrap").innerHTML=sdTable()}
function stockReport(){
  return `<div class="panel"><h2>Stock Data</h2>
  <div class="catbar"><button class="sec" onclick="rpBack()">&larr; Back to Reports</button><button class="pri" onclick="viewSD()">View PDF</button></div>
  <p class="msg" id="sd-msg"></p>
  <input type="search" autocomplete="off" value="${esc(sd.q)}" placeholder="Search device type, brand or model" oninput="sd.q=this.value;sdRefresh()" style="max-width:360px;margin-bottom:12px">
  <div id="sd-wrap">${sdTable()}</div></div>`;
}
function viewSD(){
  const r=sdRows();
  if(!r.length){const e=$("sd-msg");if(e)e.textContent="No stock data to show.";return}
  const tot=r.reduce((n,x)=>n+x.q,0);
  openDlg(`<div class="rvbar noprint"><button class="sec" value="cancel" formnovalidate>Close</button><span id="rmsg" class="rmsg"></span><span class="rvact"><button type="button" class="sec" onclick="printReport()">Print</button><button type="button" class="pri" onclick="saveSD()">Save PDF</button></span></div>
  <div class="paper rpt" id="rpt">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Stock Data</div></div><span></span></div>
  <div class="pf">${esc((sd.q.trim()?"Search: "+sd.q.trim()+"        ":"")+"Generated: "+fd(today()))}</div>
  <div class="scroll"><table><tr><th>Device Type</th><th>Brand</th><th>Model</th><th>Quantity</th><th>Status</th></tr>${r.map(x=>`<tr><td>${esc(x.t)}</td><td>${esc(x.b)}</td><td>${esc(x.m)}</td><td><b>${x.q}</b></td><td>${sdBadge(x.q)}</td></tr>`).join("")}<tr><td colspan="3"><b>Total</b></td><td><b>${tot}</b></td><td></td></tr></table></div></div>`,"900px");
}
async function saveSD(){
  const rm=$("rmsg"),say=t=>{if(rm)rm.textContent=t},J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){say("The PDF tool could not load. Check your internet connection.");return}
  const r=sdRows(),tot=r.reduce((n,x)=>n+x.q,0),doc=new J({unit:"pt",format:"a4"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  try{const g=lg();if(g)doc.addImage(g,"PNG",40,24,48,48)}catch(e){}
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(0);doc.text("Jamuna Oil PLC",W/2,48,{align:"center"});
  doc.setFontSize(14);doc.text("Stock Data",W/2,70,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(9);doc.setTextColor(100);doc.text((sd.q.trim()?"Search: "+sd.q.trim()+"        ":"")+"Generated: "+fd(today()),W/2,88,{align:"center"});
  const body=r.map(x=>[x.t,x.b,x.m,String(x.q),x.q?"In Stock":"Out Of Stock"]);
  body.push([{content:"Total",colSpan:3,styles:{fontStyle:"bold",halign:"right"}},{content:String(tot),styles:{fontStyle:"bold"}},""]);
  doc.autoTable({startY:100,head:[["Device Type","Brand","Model","Quantity","Status"]],body,theme:"grid",styles:{fontSize:9,cellPadding:4,textColor:[30,30,30]},headStyles:{fillColor:[21,128,55],textColor:255},margin:{left:40,right:40,bottom:36},
    didParseCell:d=>{if(d.section==="body"&&(d.cell.raw==="In Stock"||d.cell.raw==="Out Of Stock")){d.cell.styles.fillColor=d.cell.raw==="In Stock"?[21,128,55]:[230,0,0];d.cell.styles.textColor=[255,255,255];d.cell.styles.fontStyle="bold"}}});
  const pc=doc.getNumberOfPages();
  for(let i=1;i<=pc;i++){doc.setPage(i);doc.setFontSize(8);doc.setTextColor(120);doc.text("Page "+i+" of "+pc,W/2,H-16,{align:"center"})}
  await pdfOut(doc,"Stock-Data-"+fd(today())+".pdf",say);
}
function iwModel(){
  const key=a=>a.type+"|"+bk(a)+"|"+mk(a);
  const l=db.assets.slice().sort((a,b)=>key(a).localeCompare(key(b))||a.id-b.id),g={},ord=[];
  l.forEach(a=>{const k=key(a);if(!g[k]){g[k]=[];ord.push(k)}g[k].push(a)});
  const rows=[];
  ord.forEach(k=>{const d=g[k];d.forEach((a,i)=>{const w=wh(a),al=a.status==="Allocated",sp=d.length;
    rows.push([i===0?{span:sp,v:a.type}:null,i===0?{span:sp,v:bk(a)}:null,i===0?{span:sp,v:mk(a)}:null,a.serial||"-",al?w.ty:"-",al?w.nm:"-"])})});
  return{head:["Device Type","Brand","Model","Serial No","Allocate To","Name"],rows,tot:l.length};
}
function viewIW(){
  const m=iwModel();
  if(!m.tot){const e=$("rp-msg");if(e)e.textContent="No devices to report yet.";return}
  openDlg(`<div class="rvbar noprint"><button class="sec" value="cancel" formnovalidate>Close</button><span id="rmsg" class="rmsg"></span><span class="rvact"><button type="button" class="sec" onclick="printReport()">Print</button><button type="button" class="pri" onclick="saveIW()">Save PDF</button></span></div>
  <div class="paper rpt" id="rpt">
  <div class="phead"><img src="${lg()}" alt="Jamuna logo"><div><div class="p1">Jamuna Oil PLC</div><div class="p2">Itemwise Report</div></div><span></span></div>
  <div class="pf">Generated: ${fd(today())}</div>
  <div class="scroll"><table><tr>${m.head.map(h=>`<th>${h}</th>`).join("")}</tr>${m.rows.map(r=>`<tr>${r.map(c=>c===null?"":(c&&typeof c==="object"?`<td rowspan="${c.span}" style="vertical-align:middle;font-weight:600">${esc(c.v)}</td>`:`<td>${esc(c)}</td>`)).join("")}</tr>`).join("")}<tr><td colspan="5"><b>Total</b></td><td><b>${m.tot}</b></td></tr></table></div></div>`,"1000px");
}
async function saveIW(){
  const rm=$("rmsg"),say=t=>{if(rm)rm.textContent=t},J=window.jspdf&&window.jspdf.jsPDF;
  if(!J){say("The PDF tool could not load. Check your internet connection.");return}
  const m=iwModel(),doc=new J({unit:"pt",format:"a4"}),W=doc.internal.pageSize.getWidth(),H=doc.internal.pageSize.getHeight();
  try{const g=lg();if(g)doc.addImage(g,"PNG",36,24,48,48)}catch(e){}
  doc.setFont("helvetica","bold");doc.setFontSize(20);doc.setTextColor(0);doc.text("Jamuna Oil PLC",W/2,48,{align:"center"});
  doc.setFontSize(14);doc.text("Itemwise Report",W/2,70,{align:"center"});
  doc.setFont("helvetica","normal");doc.setFontSize(9);doc.setTextColor(100);doc.text("Generated: "+fd(today()),W/2,88,{align:"center"});
  const body=m.rows.map(r=>r.filter(c=>c!==null).map(c=>c&&typeof c==="object"?{content:c.v,rowSpan:c.span,styles:{valign:"middle",fontStyle:"bold"}}:c));
  body.push([{content:"Total",colSpan:5,styles:{fontStyle:"bold",halign:"right"}},{content:String(m.tot),styles:{fontStyle:"bold"}}]);
  doc.autoTable({startY:100,head:[m.head],body,theme:"grid",styles:{fontSize:8,cellPadding:3,textColor:[30,30,30]},headStyles:{fillColor:[21,128,55],textColor:255},margin:{left:36,right:36,bottom:34}});
  const pc=doc.getNumberOfPages();
  for(let i=1;i<=pc;i++){doc.setPage(i);doc.setFontSize(8);doc.setTextColor(120);doc.text("Page "+i+" of "+pc,W/2,H-16,{align:"center"})}
  await pdfOut(doc,"Itemwise-Report-"+fd(today())+".pdf",say);
}
let rvSel=null;
function rvView(i){const x=rvShown[i];if(!x)return;rvSel=x.no;msg="";render();try{window.scrollTo(0,0)}catch(e){}}
function rvBack(){rvSel=null;render();try{window.scrollTo(0,0)}catch(e){}}
function rvPage(){
  const x=rvGroups().find(g=>g.no===rvSel);
  if(!x){rvSel=null;return recv()}
  const c={},ord=[];
  x.l.forEach(a=>{const k=a.type+"|"+bk(a)+"|"+mk(a);if(!c[k]){c[k]={t:a.type,b:bk(a),m:mk(a),n:0};ord.push(k)}c[k].n++});
  return `<div class="panel"><h2>Receive Details</h2>
  <div class="catbar"><button class="sec" onclick="rvBack()">&larr; Back to Receive</button></div>
  <div class="rvh"><div><span>Receive ID</span><b>${rid(x.no)}</b></div><div><span>Received Date</span><b>${fd(x.date)}</b></div><div><span>Received From</span><b>${esc(src(x.sid))}</b></div><div><span>Name</span><b>${esc(x.name)}</b></div><div><span>Received By</span><b>${esc(x.by)}</b></div><div><span>Reference</span><b>${esc(x.ref)}</b></div></div>
  <div class="scroll"><table><tr><th>Device Type</th><th>Brand</th><th>Model</th><th style="text-align:right">Quantity</th></tr>${ord.map(k=>c[k]).map(r=>`<tr><td>${esc(r.t)}</td><td>${esc(r.b)}</td><td>${esc(r.m)}</td><td style="text-align:right"><b>${r.n}</b></td></tr>`).join("")}<tr><td colspan="3"><b>Total</b></td><td style="text-align:right"><b>${x.l.length}</b></td></tr></table></div></div>`;
}
function addSrc(e){e.preventDefault();const f=new FormData(e.target);db.sources.push({id:Date.now(),name:f.get("name").trim(),kind:f.get("kind")});save();render()}
render();
</script>
</body>
</html>
