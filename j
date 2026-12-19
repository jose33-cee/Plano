<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Monitoring Kebersihan & Planogram</title>
<style>
:root{--bg:#eef3f9;--ink:#17243a;--muted:#718096;--blue:#2563eb}
*{box-sizing:border-box}
body{margin:0;background:radial-gradient(circle at 10% 0%,#dceafe 0,transparent 32%),linear-gradient(135deg,#f5f8fc,#eaf0f8);font-family:Inter,Arial,sans-serif;color:var(--ink);min-height:100vh}
header{color:#fff;background:linear-gradient(115deg,#101c35,#173b68 62%,#087e9b);padding:18px 20px 0;position:sticky;top:0;z-index:5;box-shadow:0 8px 28px #10213b30;overflow:hidden}
header:before{content:"";position:absolute;width:300px;height:300px;border:1px solid #ffffff18;border-radius:50%;right:-70px;top:-190px;box-shadow:0 0 0 35px #ffffff08,0 0 0 75px #ffffff05;animation:float 8s ease-in-out infinite}
.top{position:relative;display:flex;align-items:center;justify-content:space-between;gap:14px;flex-wrap:wrap}
h1{font-size:clamp(17px,2.5vw,23px);letter-spacing:.5px;margin:0 0 5px;font-weight:800}
.sub{font-size:12px;color:#c4d5ea}.controls{display:flex;gap:9px;align-items:center;flex-wrap:wrap}
button,.btn{border:0;border-radius:10px;padding:10px 14px;background:linear-gradient(135deg,#1689e8,#2563eb);color:white;font-weight:700;font-size:12px;cursor:pointer;box-shadow:0 4px 12px #2563eb30;transition:transform .2s,filter .2s,box-shadow .2s}
button:hover{transform:translateY(-2px);filter:brightness(1.06);box-shadow:0 7px 16px #2563eb38}button:active{transform:scale(.97)}
button.secondary{background:#e8eef7;color:#29415f;box-shadow:none;border:1px solid #d7e1ee}button.danger{background:#fff0f0;color:#b42332;box-shadow:none;border:1px solid #ffd4d4}
input,select{font:inherit}input[type=date]{padding:9px 10px;border:1px solid #ffffff45;border-radius:9px;background:#fff;color:#1e293b}
.tabs{display:flex;gap:7px;margin-top:18px;position:relative}.tab{background:#ffffff18;color:#dcecff;border:1px solid #ffffff20;border-radius:11px 11px 0 0;padding:11px 20px;box-shadow:none}
.tab.active{background:#f5f8fc;color:#173b68;border-color:#f5f8fc;box-shadow:0 -3px 0 #2dd4bf inset}
main{padding:18px;max-width:1600px;margin:auto}.info{font-size:12px;color:#60738d;margin:0 0 12px;line-height:1.6}
.summary{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:10px;margin:12px 0 16px}
.badge{position:relative;overflow:hidden;background:linear-gradient(145deg,#fff,#f8fbff);border:1px solid #dce6f2;border-radius:14px;padding:13px 15px;font-size:12px;color:#65758b;box-shadow:0 5px 18px #1b35500b;animation:rise .45s both}
.badge:after{content:"";position:absolute;right:-20px;top:-30px;width:75px;height:75px;border-radius:50%;background:#dbeafe80}
.badge b{display:block;font-size:23px;color:#173b68;margin-bottom:3px;position:relative;z-index:1}
.sheet-wrap{overflow:auto;background:#fff;border:1px solid #d7e2ef;border-radius:15px;box-shadow:0 9px 26px #18324d12;animation:rise .5s both}
table{border-collapse:separate;border-spacing:0;min-width:100%;width:max-content;font-size:13px}
th,td{border-right:1px solid #e0e7f0;border-bottom:1px solid #e0e7f0;padding:8px 9px;text-align:center;min-width:66px;height:42px}
th{background:#edf4fc;color:#29415f;font-weight:800;position:sticky;top:0;z-index:2}
th.section{background:#dce9f8;text-align:left;min-width:165px}th.person{background:linear-gradient(135deg,#dceeff,#e9f8ff);min-width:180px;font-size:14px;color:#164a78}
thead tr:nth-child(2) th{background:#f4f8fc;font-size:11px;color:#64748b}
td.label{text-align:left;font-weight:800;background:#f6f9fd;min-width:165px;color:#304761}td.subrow{text-align:left;min-width:130px;background:#fff}
tbody tr:hover td{background:#f4faff}td.status{min-width:66px;transition:background .2s}
td.status select{width:100%;border:0;background:transparent;text-align:center;font-size:12px;font-weight:800;color:#334155;cursor:pointer}
td.status.done{background:#dcfce7;color:#137647}td.status.notdone{background:#fff0ed;color:#b93838}
.name-input{width:100%;border:0;background:transparent;text-align:center;font-weight:800;color:#164a78;min-width:120px;font-size:14px;outline:none}
.cell-input{width:100%;min-width:95px;border:0;background:transparent;text-align:left;font-size:13px;color:#34465c;outline:none}
.cell-input:focus,.name-input:focus{background:#eff6ff;box-shadow:0 0 0 2px #60a5fa;border-radius:5px}
.actions{display:flex;gap:8px;flex-wrap:wrap;margin:14px 0}.hidden{display:none!important}
@keyframes rise{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:translateY(0)}}
@keyframes float{0%,100%{transform:translateY(0)}50%{transform:translateY(18px)}}
@media(max-width:650px){header{padding:14px 12px 0}.top{align-items:flex-start}h1{font-size:17px}.controls{width:100%;justify-content:space-between}.controls button{padding:9px 12px}.tabs{margin-top:14px}.tab{flex:1;padding:11px 8px;font-size:12px}main{padding:11px}.summary{gap:7px}.badge{padding:10px}.badge b{font-size:20px}th,td{padding:7px;min-width:58px;font-size:12px}th.person{min-width:150px}td.label,th.section{min-width:140px}}
@media(prefers-reduced-motion:reduce){*,*:before,*:after{animation:none!important;transition:none!important}}

.hero-period{display:flex;justify-content:space-between;align-items:center;gap:16px;flex-wrap:wrap;padding:20px;border-radius:18px;background:linear-gradient(115deg,#10213e,#164d79 65%,#07839a);color:white;box-shadow:0 12px 28px #10213b22;animation:rise .45s both}
.hero-period h2{margin:5px 0;font-size:clamp(20px,3vw,27px)}.hero-period p{margin:0;color:#c7d9eb;font-size:12px}.eyebrow{font-size:10px;letter-spacing:1.7px;color:#80e5e1;font-weight:800}
.period-box{display:flex;gap:8px;align-items:end;flex-wrap:wrap}.period-box label{display:grid;gap:5px;font-size:11px;color:#d5e7f7}.period-box input{min-width:135px}
.dashboard-cards{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:11px;margin:15px 0}
.kpi{background:#fff;border:1px solid #dce6f2;border-radius:15px;padding:15px;box-shadow:0 6px 18px #18324d0c;animation:rise .45s both}.kpi span{display:block;color:#718096;font-size:11px}.kpi strong{display:block;font-size:25px;margin:6px 0;color:#173b68}.kpi small{color:#7c8da3;font-size:10px}
.dash-panel{background:#fff;border:1px solid #dce6f2;border-radius:15px;padding:15px;margin:13px 0;box-shadow:0 6px 18px #18324d0c;animation:rise .5s both}.panel-title{font-weight:800;color:#29415f;margin-bottom:12px;font-size:14px}
.dash-table-wrap{overflow:auto}.dash-table{width:100%;min-width:650px;border-collapse:collapse;font-size:12px}.dash-table th,.dash-table td{padding:10px;border:1px solid #e3eaf2;text-align:center}.dash-table th{background:#edf4fc;color:#29415f}.dash-table td:first-child{text-align:left;font-weight:800}.progress-track{height:8px;background:#e9eff6;border-radius:20px;overflow:hidden;min-width:90px}.progress-fill{height:100%;background:linear-gradient(90deg,#06b6d4,#2563eb);border-radius:20px;transition:width .6s ease}
.daily-progress{display:grid;gap:9px}.day-row{display:grid;grid-template-columns:105px 1fr 45px;gap:10px;align-items:center;font-size:11px;color:#52657d}.day-row .progress-track{height:9px}
@media(max-width:700px){.dashboard-cards{grid-template-columns:repeat(2,minmax(0,1fr))}.hero-period{padding:15px}.period-box{width:100%}.period-box label{flex:1}.period-box input{width:100%;min-width:0}.day-row{grid-template-columns:82px 1fr 38px}}

.cloud-btn{background:linear-gradient(135deg,#0f9f8f,#087e9b)}
.cloud-overlay{position:fixed;inset:0;background:#071629b8;z-index:30;display:grid;place-items:center;padding:16px}
.cloud-card{position:relative;background:#fff;color:#1e293b;width:min(100%,480px);padding:23px;border-radius:18px;box-shadow:0 20px 70px #0005;animation:rise .25s both}
.cloud-card h2{margin:0 0 8px;font-size:20px}.cloud-card p,.cloud-card small{font-size:12px;color:#64748b;line-height:1.6}
.cloud-card label{display:grid;gap:6px;font-size:12px;font-weight:700;margin:13px 0}
.cloud-card input,.cloud-card textarea{width:100%;border:1px solid #ccd8e6;border-radius:9px;padding:10px;font-size:13px}
.cloud-actions{display:flex;gap:8px;margin:14px 0}.cloud-close{position:absolute;right:12px;top:12px;background:#edf2f7;color:#334155;box-shadow:none;padding:7px 10px}
.cloud-message{font-size:12px;margin:8px 0;color:#087e62;min-height:16px}

.perdone{background:#fff7e0!important;box-shadow:inset 0 0 0 2px #f5c542}
.period-hint{background:#eefaf8;border:1px solid #cdeee9;border-radius:10px;padding:9px 12px}
.dash-table td.left{text-align:left}.dash-table .ok{color:#137647;font-weight:800}.dash-table .no{color:#b93838;font-weight:700}.dash-table small{display:block;color:#718096;font-size:10px;font-weight:400}
.dash-table th.grp{background:#dce9f8}.dash-table tr.totalrow td{background:#f1f6fc;font-weight:800}
.person-panel summary{cursor:pointer;display:flex;justify-content:space-between;gap:10px;font-size:14px;color:#164a78;margin:-2px 0 10px;list-style:none}.person-panel summary::-webkit-details-marker{display:none}.person-panel summary span{font-size:12px;color:#52657d;font-weight:700}
.dash-table{min-width:0}.dash-table tr.grouprow td{background:#e6f0fb;text-align:left;font-weight:800;color:#29415f}.dash-table td.left{font-weight:700}
.filter-bar{display:flex;gap:8px;align-items:center;margin-bottom:10px;font-size:12px;color:#52657d}.filter-bar select{padding:7px 9px;border:1px solid #d7e1ee;border-radius:9px;background:#fff}
</style>
</head>
<body>
<header>
 <div class="top">
  <div><h1>MONITORING KEBERSIHAN & PLANOGRAM</h1><div class="sub">PANEL KONTROL DIGITAL • Lembar kerja harian per nama</div></div>
  <div class="controls"><label class="sub">Tanggal <input type="date" id="tanggal"></label><button onclick="save()">✓ Simpan Data</button><button class="cloud-btn" onclick="openCloud()">☁ Hubungkan Database</button></div>
 </div>
 <div class="tabs">
  <button class="tab active" id="tabHome" onclick="showTab('home')">▣ Beranda</button>
  <button class="tab" id="tabClean" onclick="showTab('clean')">▦ Kebersihan</button>
  <button class="tab" id="tabPlan" onclick="showTab('plan')">▤ Planogram</button>
 </div>
</header>
<main>
<section id="home">
 <div class="hero-period">
  <div><div class="eyebrow">REKAPAN BULANAN</div><h2>Rekap Kebersihan & Planogram</h2><p>Kebersihan: Periode 1 (tanggal 1–15) dan Periode 2 (16–akhir bulan). Planogram: 1 periode sebulan penuh. Setiap pekerjaan cukup dikerjakan 1 kali per periode.</p></div>
  <div class="period-box"><label>Bulan <input type="month" id="monthPick" onchange="renderMonth()"></label><button onclick="exportMonthCSV()">Export CSV Bulan</button></div>
 </div>
 <div class="dashboard-cards" id="monthCards"></div>
 <div class="dash-panel"><div class="panel-title">Rekapan per Nama</div><div class="dash-table-wrap"><table class="dash-table" id="monthSummary"></table></div></div>
 <div class="panel-title" style="margin:18px 2px 8px">Laporan per Nama (sub pekerjaan)</div>
 <div id="monthPeople"></div>
</section>
<section id="clean" class="hidden">
 <p class="info">Isi kolom pekerjaan dan pilih status <b>Sudah</b> atau <b>Belum</b> untuk masing-masing nama. Geser tabel ke samping untuk melihat semua nama.</p>
 <p class="info period-hint" data-tab="clean"></p>
 <div class="summary" id="summaryClean"></div>
 <div class="sheet-wrap"><table id="cleanTable"></table></div>
 <div class="actions">
  <button class="secondary" onclick="addCleanRow()">+ Tambah baris pekerjaan</button>
  <button class="secondary" onclick="addPerson()">+ Tambah nama</button>
 </div>
</section>
<section id="plan" class="hidden">
 <p class="info">Catat pemeriksaan atau update planogram per nama. Status pekerjaan dapat dipilih Sudah atau Belum.</p>
 <p class="info period-hint" data-tab="plan"></p>
 <div class="summary" id="summaryPlan"></div>
 <div class="sheet-wrap"><table id="planTable"></table></div>
 <div class="actions">
  <button class="secondary" onclick="addPlanRow()">+ Tambah baris planogram</button>
  <button class="secondary" onclick="addPerson()">+ Tambah nama</button>
 </div>
</section>
<div class="actions">
 <button onclick="exportCSV()">Export CSV</button>
 <button class="secondary" onclick="backup()">Backup data</button>
 <button class="secondary" onclick="document.getElementById('restoreFile').click()">Buka backup</button>
 <button class="danger" onclick="resetData()">Reset data</button>
 <input id="restoreFile" type="file" accept=".json" hidden onchange="restore(event)">
</div>
</main>
<div id="cloudDialog" class="cloud-overlay hidden">
 <div class="cloud-card">
  <button class="cloud-close" onclick="closeCloud()">✕</button>
  <h2>☁ Database Online Bersama</h2>
  <p>Masukkan URL project Supabase dan anon/public key. Pengaturan ini cukup dilakukan sekali pada setiap perangkat.</p>
  <label>Supabase Project URL<input id="sbUrl" placeholder="https://xxxx.supabase.co"></label>
  <label>Supabase anon / publishable key<textarea id="sbKey" rows="3" placeholder="Masukkan anon public key"></textarea></label>
  <div class="cloud-actions"><button onclick="connectCloud()">Hubungkan</button><button class="secondary" onclick="closeCloud()">Batal</button></div>
  <div id="cloudMessage" class="cloud-message"></div>
  <small>Jangan gunakan service_role key. Gunakan hanya anon/public key.</small>
 </div>
</div>
<script>
const KEY='monitor_kebersihan_planogram_v2';
const CLOUD_KEY='monitor_supabase_config_v1';
const DEFAULT_CLOUD={url:'https://dkzivnkknkranyrtlsvv.supabase.co',key:'sb_publishable_x8bKUcSFuDiewWaIm2eh3w_XZMzHRC_'};
let cloudConfig=DEFAULT_CLOUD;
let cloudTimer=null, syncing=false, lastRemoteJSON='';
let state=JSON.parse(localStorage.getItem(KEY)||'null')||{
 date:new Date().toISOString().slice(0,10),
 people:['RUSTAM','NONI','RAPITA','TIWI','HASTIANTI'],
 clean:[{group:'KEBERSIHAN LANTAI',task:'Lorong'},{group:'KEBERSIHAN LANTAI',task:'Lorong'},{group:'KEBERSIHAN KACA',task:'Baris'},{group:'KEBERSIHAN KACA',task:'Baris'}],
 plan:[{group:'UPDATE PLANOGRAM',task:'Area / Rak'},{group:'UPDATE PLANOGRAM',task:'Area / Rak'},{group:'UPDATE PLANOGRAM',task:'Area / Rak'}],
 values:{}
};
document.getElementById('tanggal').value=state.date;
(function migrateOldKeys(){
 const oldPrefix=['clean_','plan_'];
 Object.keys(state.values||{}).forEach(k=>{
  if(oldPrefix.some(x=>k.startsWith(x))){
   const nk=state.date+'_'+k;
   if(!state.values[nk]) state.values[nk]=state.values[k];
   delete state.values[k];
  }
 });
})();
document.getElementById('monthPick').value=state.date.slice(0,7);
function key(tab,row,person){return state.date+'_'+tab+'_'+row+'_'+person}
function getVal(tab,r,p){return state.values[key(tab,r,p)]||{task:state[tab][r].task,status:'Belum'}}
function save(){state.date=document.getElementById('tanggal').value;saveSilent();render();showCloudMessage(cloudConfig?'Menyimpan perubahan ke database online…':'Tersimpan di perangkat ini. Hubungkan database agar semua orang berbagi data.');}
document.getElementById('tanggal').addEventListener('change',()=>{state.date=document.getElementById('tanggal').value;saveSilent();render()});
function saveSilent(){
 localStorage.setItem(KEY,JSON.stringify(state));
 if(cloudConfig){clearTimeout(cloudTimer);cloudTimer=setTimeout(pushCloud,700);}
}

function openCloud(){
 document.getElementById('cloudDialog').classList.remove('hidden');
 document.getElementById('sbUrl').value=cloudConfig?.url||'';
 document.getElementById('sbKey').value=cloudConfig?.key||'';
}
function closeCloud(){document.getElementById('cloudDialog').classList.add('hidden')}
function showCloudMessage(msg){const el=document.getElementById('cloudMessage');if(el)el.textContent=msg}
async function connectCloud(){
 const url=document.getElementById('sbUrl').value.trim().replace(/\/$/,'');
 const key=document.getElementById('sbKey').value.trim();
 if(!url.startsWith('https://')||!key){showCloudMessage('URL dan anon/public key harus diisi.');return}
 cloudConfig={url,key};localStorage.setItem(CLOUD_KEY,JSON.stringify(cloudConfig));
 showCloudMessage('Menguji koneksi database…');
 try{
  const res=await fetch(url+'/rest/v1/monitoring_shared?id=eq.main&select=id,data',{headers:{apikey:key,Authorization:'Bearer '+key}});
  if(!res.ok)throw new Error(await res.text());
  const rows=await res.json();
  if(rows.length){state=rows[0].data;localStorage.setItem(KEY,JSON.stringify(state));lastRemoteJSON=JSON.stringify(state);document.getElementById('tanggal').value=state.date||new Date().toISOString().slice(0,10);render();showCloudMessage('Terhubung! Data bersama berhasil dimuat.');}
  else{await pushCloud();showCloudMessage('Terhubung! Data awal berhasil dibuat.');}
  setTimeout(closeCloud,1300);
 }catch(err){showCloudMessage('Gagal terhubung: '+(err.message||'Periksa URL, key, tabel, dan kebijakan SQL.'));cloudConfig=null;localStorage.removeItem(CLOUD_KEY);}
}
async function pushCloud(){
 if(!cloudConfig||syncing)return;
 syncing=true;
 try{
  const payload={id:'main',data:state,updated_at:new Date().toISOString()};
  const res=await fetch(cloudConfig.url+'/rest/v1/monitoring_shared?on_conflict=id',{
   method:'POST',headers:{apikey:cloudConfig.key,Authorization:'Bearer '+cloudConfig.key,'Content-Type':'application/json',Prefer:'resolution=merge-duplicates,return=minimal'},
   body:JSON.stringify(payload)
  });
  if(!res.ok)throw new Error(await res.text());
  lastRemoteJSON=JSON.stringify(state);
  showCloudMessage('☁ Tersinkron ke database online');
 }catch(err){showCloudMessage('Sinkronisasi gagal: '+(err.message||'cek koneksi'));}finally{syncing=false;}
}
async function pullCloud(){
 if(!cloudConfig||syncing||document.querySelector('.cloud-overlay:not(.hidden)'))return;
 try{
  const res=await fetch(cloudConfig.url+'/rest/v1/monitoring_shared?id=eq.main&select=id,data',{headers:{apikey:cloudConfig.key,Authorization:'Bearer '+cloudConfig.key}});
  if(!res.ok)return;
  const rows=await res.json();
  if(rows.length){
   const remoteJSON=JSON.stringify(rows[0].data);
   if(remoteJSON!==lastRemoteJSON){
    state=rows[0].data;lastRemoteJSON=remoteJSON;localStorage.setItem(KEY,remoteJSON);
    document.getElementById('tanggal').value=state.date||'';
    render();showCloudMessage('Data terbaru dari anggota lain dimuat.');
   }
  }
 }catch(e){}
}

function showTab(t){
 ['home','clean','plan'].forEach(x=>document.getElementById(x).classList.toggle('hidden',x!==t));
 ['Home','Clean','Plan'].forEach(x=>document.getElementById('tab'+x).classList.toggle('active',x.toLowerCase()===t));
 if(t==='home')renderMonth();
}
function renderTable(tab){
 const rows=state[tab], el=document.getElementById(tab+'Table'), per=periodDates(state.date,tab);let out='<thead><tr><th class="section" rowspan="2">JENIS PEKERJAAN</th>';
 state.people.forEach((p,i)=>out+=`<th class="person" colspan="3"><input class="name-input" value="${esc(p)}" onchange="renamePerson(${i},this.value)"></th>`);
 out+='</tr><tr>';state.people.forEach(()=>out+='<th>Uraian</th><th>Sudah</th><th>Belum</th>');out+='</tr></thead><tbody>';
 rows.forEach((row,r)=>{
  out+='<tr><td class="label"><input class="cell-input" value="'+esc(row.group)+'" onchange="state.'+tab+'['+r+'].group=this.value;saveSilent()"></td>';
  state.people.forEach((p,i)=>{
   const v=getVal(tab,r,i), cell=key(tab,r,i), od=v.status!=='Sudah'?doneDate(per,tab,r,i,state.date):null;
   out+=`<td class="subrow"><input class="cell-input" value="${esc(v.task)}" onchange="setTask('${tab}',${r},${i},this.value)"></td>`;
   out+=`<td class="status ${v.status==='Sudah'?'done':''}"><select aria-label="Status sudah" onchange="setStatus('${tab}',${r},${i},this.value)"><option value="Sudah" ${v.status==='Sudah'?'selected':''}>✓</option><option value="Belum" ${v.status==='Belum'?'selected':''}>-</option></select></td>`;
   out+=`<td class="status ${v.status==='Belum'?'notdone':''} ${od?'perdone':''}" ${od?'title="Sudah dikerjakan tgl '+od+' (periode ini)"':''}><select aria-label="Status belum" onchange="setStatus('${tab}',${r},${i},this.value)"><option
   
