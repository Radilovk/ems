export const adminHtml = `<!DOCTYPE html>
<html lang="bg">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>XEMS — Админ панел</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:system-ui,sans-serif;background:#0f1419;color:#e6edf3;padding:1rem 1.25rem 2rem;max-width:1180px;margin:0 auto}
h1{font-size:1.35rem;margin-bottom:.25rem;color:#58a6ff}
.subtitle{font-size:.85rem;color:#8b949e;margin-bottom:1rem;line-height:1.45}
nav{display:flex;gap:.35rem;flex-wrap:wrap;margin-bottom:1rem}
nav button{background:#21262d;border:1px solid #30363d;color:#e6edf3;padding:.45rem .85rem;border-radius:6px;cursor:pointer;font-size:.85rem}
nav button.on{background:#238636;border-color:#238636;color:#fff}
.panel{display:none}
.panel.on{display:block}
.card{background:#161b22;border:1px solid #30363d;border-radius:8px;padding:1rem;margin-bottom:1rem}
h2{font-size:1rem;margin:0 0 .5rem;color:#c9d1d9}
h3{font-size:.9rem;margin:0 0 .5rem;color:#c9d1d9}
.intro{font-size:.85rem;color:#8b949e;line-height:1.5;margin-bottom:.85rem;padding:.65rem .75rem;background:#0d1117;border-radius:6px;border-left:3px solid #58a6ff}
.intro b{color:#e6edf3}
.row{display:flex;gap:.5rem;flex-wrap:wrap;align-items:end;margin-bottom:.5rem}
label{font-size:.78rem;color:#8b949e;display:block;margin-bottom:.2rem}
.field-hint{font-size:.72rem;color:#6e7681;margin-top:.15rem}
input,select,textarea{background:#0d1117;border:1px solid #30363d;color:#e6edf3;padding:.45rem .6rem;border-radius:6px;font-size:.9rem}
textarea{width:100%;min-height:90px;resize:vertical;font-family:ui-monospace,monospace;font-size:.82rem}
button{background:#238636;color:#fff;border:none;padding:.5rem 1rem;border-radius:6px;cursor:pointer;font-size:.85rem}
button.secondary{background:#21262d;border:1px solid #30363d;color:#e6edf3}
button.danger{background:#da3633}
button:hover{opacity:.9}
button:disabled{opacity:.45;cursor:not-allowed}
table{width:100%;border-collapse:collapse;font-size:.82rem}
th,td{padding:.45rem .55rem;text-align:left;border-bottom:1px solid #21262d;vertical-align:top}
th{color:#8b949e;font-weight:500}
.tag{display:inline-block;padding:.1rem .4rem;border-radius:4px;font-size:.72rem;background:#21262d}
.tag.active{background:#23863633;color:#3fb950}
.tag.pending{background:#d2992233;color:#e3b341}
.tag.disabled,.tag.removed,.tag.revoked{background:#da363333;color:#f85149}
.mod-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(170px,1fr));gap:.45rem;margin:.5rem 0}
.mod-item{display:flex;gap:.4rem;align-items:flex-start;padding:.45rem .55rem;background:#0d1117;border:1px solid #21262d;border-radius:6px;font-size:.82rem;cursor:pointer}
.mod-item input{margin-top:.15rem}
.modal-box.wide{max-width:760px}
.tabs{display:flex;gap:.35rem;margin-bottom:.75rem}
.tabs button{padding:.35rem .7rem;font-size:.8rem}
.tabs button.on{background:#238636;border-color:#238636}
#stats,.stats{display:flex;gap:.75rem;flex-wrap:wrap;margin-top:.5rem}
.stat{background:#21262d;padding:.7rem .9rem;border-radius:6px;min-width:110px}
.stat span{font-size:.75rem;color:#8b949e}
.stat b{display:block;font-size:1.25rem;color:#58a6ff;margin-top:.15rem}
.msg{padding:.55rem .7rem;background:#23863633;border-radius:6px;margin:.5rem 0;font-size:.85rem;line-height:1.45}
.err{background:#da363333}
.hint{font-size:.82rem;color:#8b949e;line-height:1.45;margin-bottom:.75rem}
code{background:#21262d;padding:.1rem .3rem;border-radius:3px;font-size:.78rem;word-break:break-all}
.steps{display:grid;gap:.5rem}
.step{background:#0d1117;border:1px solid #21262d;border-radius:6px;padding:.65rem .75rem;font-size:.84rem;line-height:1.45}
.actions{display:flex;gap:.35rem;flex-wrap:wrap}
.modal{position:fixed;inset:0;background:rgba(0,0,0,.65);display:none;align-items:center;justify-content:center;padding:1rem;z-index:10}
.modal.on{display:flex}
.modal-box{background:#161b22;border:1px solid #30363d;border-radius:8px;padding:1rem;max-width:640px;width:100%;max-height:90vh;overflow:auto}
.task-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:.75rem;margin-bottom:1rem}
.task-card{background:#161b22;border:1px solid #30363d;border-radius:8px;padding:.85rem;cursor:pointer;transition:border-color .15s}
.task-card:hover{border-color:#58a6ff}
.task-card .icon{font-size:1.4rem;margin-bottom:.35rem}
.task-card h3{font-size:.92rem;color:#e6edf3;margin-bottom:.25rem}
.task-card p{font-size:.78rem;color:#8b949e;line-height:1.4}
.plan-box{background:#0d1117;border:1px solid #21262d;border-radius:6px;padding:.6rem .75rem;font-size:.82rem;color:#8b949e;margin:.5rem 0 .75rem;line-height:1.45}
.plan-box b{color:#3fb950}
.empty{padding:1.5rem;text-align:center;color:#8b949e;font-size:.85rem}
.footer-note{font-size:.75rem;color:#6e7681;margin-top:1rem;padding-top:.75rem;border-top:1px solid #21262d}
.copy-btn{font-size:.72rem;padding:.2rem .45rem;margin-left:.35rem}
.key-display{font-size:1.05rem;letter-spacing:.04em}
</style>
</head>
<body>
<h1>XEMS — Админ панел</h1>
<p class="subtitle">От тук управляваш <b>ключове за клиенти</b>, <b>таблети</b> и <b>обновявания на приложението</b>. Всичко е през браузър — не е нужен терминал.</p>

<nav>
  <button class="on" data-tab="dash" onclick="tab('dash')">Начало</button>
  <button data-tab="lic" onclick="tab('lic')">Ключове за клиенти</button>
  <button data-tab="dev" onclick="tab('dev')">Таблети</button>
  <button data-tab="svc" onclick="tab('svc')">Модули & костюми</button>
  <button data-tab="rel" onclick="tab('rel')">Нова версия (APK)</button>
  <button data-tab="xb" onclick="tab('xb')">XBody</button>
  <button data-tab="use" onclick="tab('use')">Отчет</button>
  <button data-tab="log" onclick="tab('log')">Журнал</button>
  <button onclick="location.href='/admin/exercises'">Упражнения ↗</button>
</nav>

<section id="dash" class="panel on">
  <div id="stats" class="card"></div>

  <h2 style="margin-bottom:.65rem;color:#8b949e;font-size:.9rem">Какво искаш да направиш?</h2>
  <div class="task-grid">
    <div class="task-card" onclick="tab('lic')">
      <div class="icon">🔑</div>
      <h3>Нов клиент / нов ключ</h3>
      <p>Създай лицензен ключ, дай го на таблета в Настройки → Достъп и лиценз → Активирай.</p>
    </div>
    <div class="task-card" onclick="tab('lic')">
      <div class="icon">⏸️</div>
      <h3>Спри или пусни достъп</h3>
      <p>Деактивирай ключ, когато клиентът спре да плаща. Таблетите се заключват до 24 ч.</p>
    </div>
    <div class="task-card" onclick="tab('dev')">
      <div class="icon">📱</div>
      <h3>Освободи слот за таблет</h3>
      <p>Махни стар таблет, за да може нов да ползва същия ключ.</p>
    </div>
    <div class="task-card" onclick="tab('rel')">
      <div class="icon">⬆️</div>
      <h3>Пусни нова версия</h3>
      <p>Регистрирай APK — таблетите ще видят „Изтегли и инсталирай“ при следващ старт.</p>
    </div>
    <div class="task-card" onclick="tab('lic')">
      <div class="icon">🦾</div>
      <h3>Дистанционно сдвояване на костюм</h3>
      <p>Въведи MAC от етикета → таблетът го приема без твоето присъствие. Управление при ключа.</p>
    </div>
    <div class="task-card" onclick="tab('log')">
      <div class="icon">📋</div>
      <h3>Виж история</h3>
      <p>Кой ключ е създаден, кой таблет е активиран, кога.</p>
    </div>
  </div>

  <div class="card">
    <h2>Бързи стъпки</h2>
    <div class="steps">
      <div class="step"><b>1. Нов клиент</b> — Ключове → въведи име на залата → Създай ключ → копирай ключа → на таблета: Настройки → Достъп и лиценз → Активирай.</div>
      <div class="step"><b>2. Нова версия</b> — качи <code>xems27.apk</code> в GitHub → Нова версия → въведи version code/name → Регистрирай.</div>
      <div class="step"><b>3. Смяна на таблет</b> — Таблети → Премахни старото устройство → активирай ключа на новия таблет.</div>
      <div class="step"><b>4. Нов EMS костюм (без посещение)</b> — Ключове → Управление → Костюми → MAC + име → клиентът включва костюма в залата → „Обнови от сървъра“ на таблета (или до 24 ч).</div>
    </div>
    <p class="footer-note">Сървър: Cloudflare (безплатен tier). APK: GitHub. Разходи при нормална употреба: $0.</p>
  </div>
</section>

<section id="lic" class="panel">
  <div class="intro">
    <b>Тук създаваш и управляваш ключове.</b>
    Всеки ключ отключва модули на таблета (таймер, музика, пулс, AI, гривна).
    Можеш да спреш ключ, да промениш костюми (MAC) или да видиш кои таблети го ползват.
  </div>

  <div class="card">
    <h2>Създай нов ключ</h2>
    <div class="row">
      <div style="min-width:160px"><label>Име на клиента / зала</label><input id="c_customer" placeholder="напр. Фитнес София"></div>
      <div style="min-width:200px">
        <label>Какво отключва</label>
        <select id="c_plan" onchange="updatePlanHint()">
          <option value="full">Всичко — таймер, музика, пулс, AI, гривна</option>
          <option value="pro">Pro — таймер, музика, пулс</option>
          <option value="base">Базов — само тренировка, без модули</option>
          <option value="base+arms">Базов + ръце 1:1</option>
          <option value="custom">По поръчка (ръчно в базата)</option>
        </select>
      </div>
      <div><label>Колко таблета</label><input id="c_devices" type="number" value="3" min="1" style="width:70px" title="Максимален брой таблети с този ключ"></div>
      <div><label>Валидност (дни)</label><input id="c_days" type="number" value="365" min="0" style="width:80px" title="0 = безсрочен"></div>
      <button onclick="createLicense()">Създай ключ</button>
    </div>
    <div id="plan_hint" class="plan-box"></div>
    <p class="field-hint">След създаване ключът се показва <b>веднъж</b> — копирай го и изпрати на клиента. На таблета: Настройки → Достъп и лиценз.</p>
    <div id="new_key"></div>
  </div>

  <div class="card">
    <h2>Всички ключове</h2>
    <p class="hint" style="margin-bottom:.5rem">
      <b>Детайли</b> — виж таблетите по ключа.
      <b>Управление</b> — модули (абонамент) и EMS костюми по MAC.
      <b>Спри</b> — заключва модулите (до 24 ч на таблета).
    </p>
    <table id="lic_table"><thead><tr>
      <th>ID</th><th>Клиент</th><th>План</th><th>Ключ (посл. 4)</th><th title="Вписва се в xbody.html (XEMS_STUDIO), за да се регистрират клиентите">Код на студиото</th><th>Таблети</th><th>Костюми</th><th>Статус</th><th>Действия</th>
    </tr></thead><tbody></tbody></table>
  </div>
</section>

<section id="svc" class="panel">
  <div class="intro">
    <b>Канали за дистанционно управление.</b>
    Модулите се включват/изключват по ключ (абонамент).
    EMS костюмите се разрешават по <b>MAC адрес</b> преди клиентът да ги включи — без физическо присъствие при таблета.
  </div>
  <div class="card">
    <h2>Каталог модули (абонамент)</h2>
    <p class="hint">Нов модул в бъдеще: добавя се тук + в приложението. След това го включваш по ключ от „Управление“.</p>
    <div id="catalog_modules"></div>
    <h3 style="margin-top:1rem">Допълнителни функции</h3>
    <div id="catalog_features"></div>
  </div>
  <div class="card">
    <h2>Дистанционно сдвояване на EMS — как работи</h2>
    <div class="steps">
      <div class="step"><b>1.</b> Вземаш новия костюм → четеш MAC от етикета (напр. <code>AA:BB:CC:DD:EE:FF</code>).</div>
      <div class="step"><b>2.</b> Админ → Ключове → <b>Управление</b> при клиента → раздел <b>Костюми</b> → въвеждаш MAC + име („Костюм 2“).</div>
      <div class="step"><b>3.</b> Сървърът го добавя в жетона. Таблетът го получава при „Обнови от сървъра“ (Настройки → Таблет и данни) или до 24 ч.</div>
      <div class="step"><b>4.</b> Клиентът в залата включва костюма → в приложението се появява в списъка за свързване → готово. Не е нужен код <code>0123</code> или настройка на място.</div>
    </div>
  </div>
</section>

<section id="dev" class="panel">
  <div class="intro">
    <b>Тук виждаш всички таблети</b>, които са активирали ключ.
    Ако клиентът смени таблет и лимитът е запълнен — махни старото устройство, за да освободиш слот.
    Промяната влиза в сила веднага; таблетът ще се заключи при следващото опресняване.
  </div>
  <div class="card">
    <h2>Активни таблети</h2>
    <table id="dev_table"><thead><tr>
      <th>ID на таблета</th><th>Клиент</th><th>Модел</th><th>Версия на приложението</th><th>Последно онлайн</th><th>В настройка?</th><th title="Таблетът праща дневника на всички процедури веднъж на ден">Отчетен</th><th title="Deep Wave на този таблет: скрит, в менюто, или само Deep Wave (приложението се отваря направо в него)">Deep Wave</th><th>Действие</th>
    </tr></thead><tbody></tbody></table>
  </div>
</section>

<section id="rel" class="panel">
  <div class="intro">
    <b>Тук казваш таблетите да обновят приложението.</b>
    APK файлът стои в GitHub; тук само регистрираш коя версия е актуална.
    Таблетите проверяват при старт (на ~12 ч) и показват „Изтегли и инсталирай“.
  </div>

  <div class="card">
    <h2>Регистрирай нова версия</h2>
    <div class="steps" style="margin-bottom:.85rem">
      <div class="step"><b>Стъпка 1.</b> Качи нов <code>xems27.apk</code> в GitHub (branch <code>main</code>).</div>
      <div class="step"><b>Стъпка 2.</b> Попълни полетата по-долу (version code/name от <code>RELEASE_VERSION</code>).</div>
      <div class="step"><b>Стъпка 3.</b> Натисни „Провери URL“, после „Регистрирай версия“.</div>
    </div>
    <div class="row">
      <div><label>Version code <span class="field-hint">(число, напр. 213)</span></label><input id="r_code" type="number" placeholder="213" style="width:90px"></div>
      <div><label>Version name <span class="field-hint">(напр. 1.1.88-ai)</span></label><input id="r_name" placeholder="1.1.88-ai" style="width:130px"></div>
      <div style="flex:1;min-width:240px"><label>URL на APK</label><input id="r_url" style="width:100%" value="https://github.com/Radilovk/ems/raw/main/xems27.apk"></div>
    </div>
    <div class="row">
      <div style="flex:1"><label>Съобщение за таблета <span class="field-hint">(какво е ново)</span></label><input id="r_notes" placeholder="Поправки и подобрения…" style="width:100%"></div>
      <div>
        <label>&nbsp;</label>
        <label style="display:flex;align-items:center;gap:.35rem;color:#e6edf3;font-size:.85rem;cursor:pointer" title="Без бутон „По-късно“ при старт">
          <input id="r_mandatory" type="checkbox"> Задължително обновяване
        </label>
      </div>
    </div>
    <div class="row actions">
      <button class="secondary" onclick="verifyRelease()">① Провери URL</button>
      <button onclick="registerRelease()">② Регистрирай версия</button>
    </div>
    <div id="rel_msg"></div>
    <div id="rel_verify"></div>
  </div>

  <div class="card">
    <h2>Регистрирани версии</h2>
    <p class="hint" style="margin-bottom:.5rem">Таблетите виждат само най-новата версия с по-голям code от текущия им.</p>
    <table id="rel_table"><thead><tr>
      <th>Code</th><th>Име</th><th>Размер</th><th>Регистрирана</th><th>Съобщение</th><th>Задължителна</th><th>Действия</th>
    </tr></thead><tbody></tbody></table>
  </div>
</section>

<section id="xb" class="panel">
  <div class="intro">
    <b>XBody машината</b> пита сървъра само когато треньорът натисне <b>Обнови · лог</b> в XEMS панела на машината —
    иначе мрежата ѝ е затворена за всичко. Тук пускаш нова версия на мода и четеш изпратените логове (последните 2 минути).
  </div>
  <div class="card">
    <h2>Пусни версия на мода</h2>
    <div class="steps" style="margin-bottom:.85rem">
      <div class="step"><b>Стъпка 1.</b> <code>xbody/dist/xbody-net.tar</code> е в GitHub (branch <code>main</code>), версията е в <code>xbody/overlay/opt/xems/VERSION</code>.</div>
      <div class="step"><b>Стъпка 2.</b> Въведи версията и натисни „Публикувай“ — сървърът изтегля пакета и записва SHA-256.</div>
    </div>
    <div class="row">
      <div><label>Версия <span class="field-hint">(число, напр. 21)</span></label><input id="xb_ver" type="number" placeholder="21" style="width:90px"></div>
      <div style="flex:1;min-width:240px"><label>URL на пакета</label><input id="xb_url" style="width:100%" value="https://github.com/Radilovk/ems/raw/main/xbody/dist/xbody-net.tar"></div>
    </div>
    <div class="row">
      <div style="flex:1"><label>Какво е ново <span class="field-hint">(за теб)</span></label><input id="xb_notes" placeholder="Поправки…" style="width:100%"></div>
      <div><label>&nbsp;</label><button onclick="publishUnit()">Публикувай</button></div>
    </div>
    <div id="xb_msg"></div>
  </div>
  <div class="card">
    <h2>Версии</h2>
    <table id="xb_rel"><thead><tr><th>Версия</th><th>Размер</th><th>Публикувана</th><th>Бележка</th><th>Действия</th></tr></thead><tbody></tbody></table>
  </div>
  <div class="card">
    <h2>Логове от машините</h2>
    <p class="hint" style="margin-bottom:.5rem">Пазят се 60 дни. Номерът е същият, който машината показва след „Изпрати лог“.</p>
    <table id="xb_logs"><thead><tr><th>№</th><th>Кога</th><th>Машина</th><th>Мод</th><th>Размер</th><th>Действия</th></tr></thead><tbody></tbody></table>
  </div>
</section>

<section id="use" class="panel">
  <div class="intro">
    <b>Какво е правено на машините и в очилата.</b> Отчетните таблети (отметка в „Таблети“) пращат всяка процедура
    веднъж на ден: кога, колко, коя програма, кой клиент. VR очилата с отчетчика пращат игрите и времето сами.
    Записите не могат да се променят или трият. Процедури под 2 минути са тестове — броят се само с отметката.
  </div>
  <div class="card">
    <div class="row">
      <label>Студио<br><select id="u_lic"><option value="">всички</option></select></label>
      <label>От<br><input type="date" id="u_from"></label>
      <label>До<br><input type="date" id="u_to"></label>
      <label>Вид<br><select id="u_mode">
        <option value="">всички процедури</option><option value="deepwave">Deep Wave</option><option value="manual">ръчна</option>
        <option value="auto">автоматична</option><option value="ai">AI</option><option value="face">лице</option>
        <option value="massage">масаж</option><option value="other">друго</option><option value="vr">VR очила</option>
      </select></label>
      <label>Клиент / програма / игра<br><input id="u_q" placeholder="търси…"></label>
      <label style="align-self:center"><input type="checkbox" id="u_tests"> и тестовете</label>
      <button onclick="loadUsage()">Покажи</button>
      <button class="secondary" onclick="usageCsv()">CSV</button>
    </div>
    <div id="u_stats" class="stats"></div>
  </div>
  <div class="card">
    <h2 id="u_by_title">По програми</h2>
    <table id="u_by"><thead></thead><tbody></tbody></table>
  </div>
  <div class="card">
    <h2>Записи <span id="u_count" style="color:#8b949e;font-weight:normal"></span></h2>
    <table id="u_rows"><thead></thead><tbody></tbody></table>
  </div>
  <div class="card">
    <h2>VR очила</h2>
    <table id="vr_table"><thead><tr>
      <th>Очила</th><th>Модел</th><th>Студио</th><th>Име</th><th>Последно обаждане</th><th>История до</th><th>Състояние</th><th></th>
    </tr></thead><tbody></tbody></table>
  </div>
</section>

<section id="log" class="panel">
  <div class="intro">
    <b>История на действията</b> — създаване на ключове, активиране на таблети, спиране, обновявания.
  </div>
  <div class="card">
    <table id="log_table"><thead><tr>
      <th>Кога</th><th>Действие</th><th>Лиценз</th><th>Таблет</th><th>Детайли</th>
    </tr></thead><tbody></tbody></table>
  </div>
</section>

<div id="lic_modal" class="modal" onclick="if(event.target===this)closeLic()">
  <div class="modal-box">
    <h2 id="m_title">Лиценз</h2>
    <div id="m_body"></div>
    <div class="row actions" style="margin-top:.75rem">
      <button class="secondary" onclick="closeLic()">Затвори</button>
      <span id="m_actions"></span>
    </div>
  </div>
</div>

<div id="manage_modal" class="modal" onclick="if(event.target===this)closeManage()">
  <div class="modal-box wide">
    <h2 id="manage_title">Управление</h2>
    <div class="tabs">
      <button class="on" id="tab_mods" onclick="manageTab('mods')">Модули (абонамент)</button>
      <button id="tab_ems" onclick="manageTab('ems')">EMS костюми</button>
    </div>
    <div id="manage_mods">
      <p class="hint">Включи/изключи модули за този клиент. Промяната стига до таблета при следващо опресняване (до 24 ч).</p>
      <div id="mods_grid" class="mod-grid"></div>
      <h3 style="margin-top:.75rem">Функции</h3>
      <div id="feat_grid" class="mod-grid"></div>
      <div class="row actions" style="margin-top:.75rem"><button onclick="saveEntitlements()">Запази модули</button></div>
    </div>
    <div id="manage_ems" style="display:none">
      <p class="hint">Добави MAC <b>преди</b> клиентът да включи костюма — таблетът ще го види дистанционно.</p>
      <p id="ems_paired" class="plan-box"></p>
      <div class="row">
        <div><label>MAC адрес</label><input id="ems_mac" placeholder="AA:BB:CC:DD:EE:FF" style="width:180px"></div>
        <div style="flex:1"><label>Име (за теб)</label><input id="ems_label" placeholder="Костюм 2 — горнище" style="width:100%"></div>
        <button onclick="addEmsDevice()">Добави костюм</button>
      </div>
      <div class="row actions" style="margin-top:.35rem">
        <button class="secondary" onclick="approvePaired()">Вземи сдвоените от таблетите</button>
      </div>
      <table style="margin-top:.75rem"><thead><tr><th>MAC</th><th>Име</th><th>Статус</th><th>Добавен</th><th></th></tr></thead><tbody id="ems_table"></tbody></table>
    </div>
    <div class="row actions" style="margin-top:.75rem"><button class="secondary" onclick="closeManage()">Затвори</button></div>
  </div>
</div>

<script>
const PLAN_INFO={
  full:{label:'Всичко',mods:'таймер, музика, пулс, AI, гривна',feat:''},
  pro:{label:'Pro',mods:'таймер, музика, пулс',feat:''},
  base:{label:'Базов',mods:'само тренировка (модулите заключени)',feat:''},
  'base+arms':{label:'Базов + ръце',mods:'само тренировка',feat:'ръце с нормална сила (1:1)'},
  custom:{label:'По поръчка',mods:'задава се ръчно',feat:''},
};
const ACTION_LABELS={
  activate:'Активиране на таблет',
  refresh:'Опресняване на жетон',
  create_license:'Създаден ключ',
  update_license:'Променен лиценз',
  remove_device:'Премахнат таблет',
  auto_pending:'Нов таблет чака одобрение',
  studio_license:'Студио по кода на таблета: нов лиценз',
  studio_join:'Таблет по кода на студиото',
  moved_to_studio:'Таблетът мина към своето студио',
  approve_device:'Одобрен таблет',
  open_setup:'Отворена настройка',
  setup_code:'Настройка с кода',
  update_release:'Променена версия',
  delete_release:'Изтрита версия',
  add_ems_device:'Добавен EMS костюм',
  update_ems_device:'Променен EMS костюм',
  delete_ems_device:'Премахнат EMS костюм',
  approve_paired_ems:'Одобрени сдвоени костюми',
  update_entitlements:'Променени модули',
  reporting_on:'Таблетът е отчетен',
  reporting_off:'Таблетът вече не е отчетен',
  deepwave_off:'Deep Wave е скрит на таблета',
  deepwave_menu:'Deep Wave е в менюто на таблета',
  deepwave_only:'Таблетът е само за Deep Wave',
  deepwave_studio:'Таблетът е на студио: Клиенти · Тренировка · Deep Wave · Настройки',
  vr_headset:'VR очила — студио / име',
};
const EMS_STATUS={active:'активен',pending:'чака клиента',revoked:'спрян'};

async function api(path,opts={}){
  const r=await fetch('/admin/api/'+path,{...opts,headers:{'Content-Type':'application/json',...(opts.headers||{})}});
  if(r.status===401){location.reload();throw new Error('Нужна е отново автентикация');}
  const j=await r.json().catch(()=>({ok:false,message:'Невалиден отговор'}));
  if(!j.ok) throw new Error(j.message||j.error||'Грешка');
  return j;
}

function tab(id){
  document.querySelectorAll('.panel').forEach(p=>p.classList.remove('on'));
  document.querySelectorAll('nav button').forEach(b=>b.classList.toggle('on',b.dataset.tab===id));
  document.getElementById(id).classList.add('on');
  if(id==='dev') loadDevices();
  if(id==='log') loadAudit();
  if(id==='use') openUsage();
  if(id==='svc') loadCatalog();
  if(id==='xb') loadUnits();
  window.scrollTo({top:0,behavior:'smooth'});
}

function updatePlanHint(){
  const p=document.getElementById('c_plan').value;
  const info=PLAN_INFO[p]||PLAN_INFO.custom;
  let txt='<b>'+info.label+'</b> отключва: '+info.mods;
  if(info.feat) txt+=' + <b>'+info.feat+'</b>';
  document.getElementById('plan_hint').innerHTML=txt;
}
updatePlanHint();

function fmtTs(t){if(!t)return'—';return new Date(t*1000).toLocaleString('bg-BG',{dateStyle:'short',timeStyle:'short'})}
function fmtSize(n){n=+n||0;if(n>1e6)return(n/1e6).toFixed(1)+' MB';if(n>1e3)return(n/1e3).toFixed(0)+' KB';return n+' B'}
function fmtDev(id){if(!id)return'—';return id.length===16?id.slice(0,4)+'-'+id.slice(4,8)+'-'+id.slice(8,12)+'-'+id.slice(12):id}
function emsCount(t){try{return JSON.parse(t||'[]').length}catch(e){return 0}}
function planLabel(p){return(PLAN_INFO[p]||{}).label||p}
function actionLabel(a){return ACTION_LABELS[a]||a}

function copyText(text,btn){
  navigator.clipboard.writeText(text).then(()=>{
    const old=btn.textContent;btn.textContent='Копирано!';setTimeout(()=>btn.textContent=old,1500);
  }).catch(()=>prompt('Копирай:',text));
}

async function load(){
  const s=await api('stats');
  document.getElementById('stats').innerHTML=
    '<div class="stat"><span>Активни ключове</span><b>'+s.active_licenses+'</b></div>'+
    '<div class="stat"><span>Таблети онлайн</span><b>'+s.active_devices+'</b></div>'+
    '<div class="stat"><span>Последна версия</span><b>'+(s.latest_version_name||s.latest_version||'—')+'</b></div>';

  const l=await api('licenses');
  window._licenses=l.licenses||[];
  const licRows=window._licenses.map(x=>'<tr><td><code>'+x.id+'</code></td><td>'+(x.customer||'—')+'</td><td title="'+x.plan+'">'+planLabel(x.plan)+'</td><td id="key_'+x.id+'"><code>…'+x.key_hint+'</code> <button class="secondary" onclick="revealKey(\\''+x.id+'\\')">Покажи</button></td><td>'+(x.studio_code?'<code>'+x.studio_code+'</code> ':'— ')+'<button class="secondary" onclick="setStudio(\\''+x.id+'\\',\\''+(x.studio_code||'')+'\\')">Смени</button>'+(x.usage_key?'<br><small style="color:#8b949e" title="Студиото го въвежда веднъж в своя админ: Настройки → Код за отчета">отчет: <code>'+x.usage_key+'</code></small>':'')+'</td><td>'+x.max_devices+'</td><td>'+emsCount(x.ems)+' <button class="secondary" onclick="openManage(\\''+x.id+'\\')">Управление</button></td><td><span class="tag '+x.status+'">'+x.status+'</span></td><td class="actions">'+
    '<button class="secondary" onclick="showLic(\\''+x.id+'\\')">Детайли</button>'+
    (x.status==='active'?'<button class="danger" onclick="disable(\\''+x.id+'\\',\\''+(x.customer||x.id).replace(/'/g,"")+'\\')">Спри</button>':'<button class="secondary" onclick="enable(\\''+x.id+'\\')">Пусни отново</button>')+
    '</td></tr>').join('');
  document.querySelector('#lic_table tbody').innerHTML=licRows||'<tr><td colspan="9" class="empty">Няма ключове — създай първия от формата по-горе.</td></tr>';

  const r=await api('releases');
  document.querySelector('#rel_table tbody').innerHTML=(r.releases||[]).map(x=>
    '<tr><td>'+x.version_code+'</td><td>'+x.version_name+'</td><td>'+fmtSize(x.size)+'</td><td>'+fmtTs(x.published_at)+'</td><td>'+(x.notes||'—')+'</td><td>'+(x.mandatory?'да':'не')+'</td><td class="actions">'+
    '<button class="secondary" onclick="toggleMandatory('+x.version_code+','+(x.mandatory?0:1)+')" title="Промени дали обновяването е задължително">'+(x.mandatory?'Направи по избор':'Направи задължително')+'</button>'+
    '<button class="danger" onclick="deleteRelease('+x.version_code+',\\''+x.version_name+'\\')">Изтрий</button></td></tr>'
  ).join('')||'<tr><td colspan="7" class="empty">Няма регистрирани версии — таблетите няма да видят обновяване.</td></tr>';
}

async function loadDevices(){
  const d=await api('devices');
  document.querySelector('#dev_table tbody').innerHTML=(d.devices||[]).map(x=>'<tr><td><code>'+fmtDev(x.device_id)+'</code></td><td>'+(x.customer||'—')+'</td><td>'+(x.device_model||'—')+'</td><td>'+(x.app_version||'?')+' <span style="color:#8b949e">('+x.app_code+')</span></td><td>'+fmtTs(x.last_seen)+'</td><td>'+(x.setup?'<span class="tag active">да — админ</span>':'не')+'</td><td>'+(x.status==='active'?'<input type="checkbox" data-lic="'+x.license_id+'" data-dev="'+x.device_id+'" onchange="setReporting(this)"'+(x.reporting?' checked':'')+'>':'—')+'</td><td>'+(x.status==='active'?'<select data-lic="'+x.license_id+'" data-dev="'+x.device_id+'" onchange="setDeepWave(this)">'+[['0','—'],['1','В менюто'],['2','Само Deep Wave'],['3','Студио']].map(o=>'<option value="'+o[0]+'"'+(String(x.deepwave||0)===o[0]?' selected':'')+'>'+o[1]+'</option>').join('')+'</select>':'—')+'</td><td>'+
    (x.status==='pending'?'<span class="tag disabled">чака одобрение</span> <select id="ap_'+x.device_id+'" title="Към кое студио принадлежи">'+(window._licenses||[]).map(l=>'<option value="'+l.id+'"'+(l.id===x.license_id?' selected':'')+'>'+(l.customer||l.id)+'</option>').join('')+'</select> <button onclick="approveDevice(\\''+x.license_id+'\\',\\''+x.device_id+'\\')">Одобри</button>':
     x.status==='active'?(x.setup?'':'<button class="secondary" onclick="openSetup(\\''+x.license_id+'\\',\\''+x.device_id+'\\')" title="Таблетът влиза в настройка при следващото опресняване">Отвори настройка</button> ')+'<button class="danger" onclick="removeDevice(\\''+x.license_id+'\\',\\''+x.device_id+'\\')" title="Освобождава слот за нов таблет">Премахни таблет</button>':'<span class="tag removed">премахнат</span>')+
    '</td></tr>').join('')||'<tr><td colspan="9" class="empty">Няма активирани таблети. Ключът още не е ползван.</td></tr>';
}

async function loadAudit(){
  const a=await api('audit');
  document.querySelector('#log_table tbody').innerHTML=(a.audit||[]).map(x=>'<tr><td>'+fmtTs(x.ts)+'</td><td>'+actionLabel(x.action)+'</td><td><code>'+(x.license_id||'—')+'</code></td><td><code>'+fmtDev(x.device_id)+'</code></td><td>'+(x.detail||'—')+'</td></tr>').join('')||'<tr><td colspan="5" class="empty">Журналът е празен.</td></tr>';
}

async function verifyRelease(){
  const el=document.getElementById('rel_verify');
  el.innerHTML='<div class="msg">Проверявам APK файла…</div>';
  try{
    const r=await api('releases/verify',{method:'POST',body:JSON.stringify({url:document.getElementById('r_url').value})});
    el.innerHTML='<div class="msg">✓ Файлът е валиден · '+fmtSize(r.size)+' · SHA256: <code>'+r.sha256+'</code><br>Можеш да натиснеш „Регистрирай версия“.</div>';
  }catch(e){el.innerHTML='<div class="msg err">'+e.message+'</div>';}
}

async function registerRelease(){
  const el=document.getElementById('rel_msg');
  const code=+document.getElementById('r_code').value;
  const name=document.getElementById('r_name').value.trim();
  if(!code||!name){el.innerHTML='<div class="msg err">Попълни version code и version name.</div>';return;}
  el.innerHTML='<div class="msg">Регистрирам…</div>';
  try{
    const r=await api('releases/register',{method:'POST',body:JSON.stringify({
      version_code:code,version_name:name,
      object_key:document.getElementById('r_url').value,
      notes:document.getElementById('r_notes').value,
      mandatory:document.getElementById('r_mandatory').checked
    })});
    el.innerHTML='<div class="msg">✓ Версия <b>'+r.version_name+'</b> (code '+r.version_code+') е регистрирана. Таблетите ще я видят при следващ старт.</div>';
    document.getElementById('rel_verify').innerHTML='';
    load();
  }catch(e){el.innerHTML='<div class="msg err">'+e.message+'</div>';}
}

async function toggleMandatory(code,val){
  await api('releases/'+code,{method:'PATCH',body:JSON.stringify({mandatory:!!val})});
  load();
}
async function deleteRelease(code,name){
  if(!confirm('Изтрий версия '+name+' (code '+code+')?\\n\\nТаблетите няма да я виждат повече.')) return;
  await api('releases/'+code,{method:'DELETE'});
  load();
}

async function loadUnits(){
  const u=await api('units');
  document.querySelector('#xb_rel tbody').innerHTML=(u.releases||[]).map(x=>
    '<tr><td><b>v'+x.version+'</b></td><td>'+fmtSize(x.size)+'</td><td>'+fmtTs(x.published_at)+'</td><td>'+(x.notes||'—')+'</td><td class="actions">'+
    '<button class="danger" onclick="deleteUnitRelease('+x.version+')">Изтрий</button></td></tr>'
  ).join('')||'<tr><td colspan="5" class="empty">Няма публикувани версии — машината ще казва, че има последната.</td></tr>';
  document.querySelector('#xb_logs tbody').innerHTML=(u.logs||[]).map(x=>
    '<tr><td><b>'+x.id+'</b></td><td>'+fmtTs(x.ts)+'</td><td><code>'+x.unit+'</code></td><td>v'+x.version+'</td><td>'+fmtSize(x.size)+'</td><td class="actions">'+
    '<button class="secondary" onclick="openUnitLog('+x.id+')">Отвори</button>'+
    '<button class="danger" onclick="deleteUnitLog('+x.id+')">Изтрий</button></td></tr>'
  ).join('')||'<tr><td colspan="6" class="empty">Още няма изпратени логове.</td></tr>';
}
async function publishUnit(){
  const el=document.getElementById('xb_msg');
  const v=+document.getElementById('xb_ver').value;
  if(!v){el.innerHTML='<div class="msg err">Въведи версията (числото от VERSION).</div>';return;}
  el.innerHTML='<div class="msg">Изтеглям пакета и проверявам…</div>';
  try{
    const r=await api('units/release',{method:'POST',body:JSON.stringify({app:'xbody',version:v,
      url:document.getElementById('xb_url').value,notes:document.getElementById('xb_notes').value})});
    el.innerHTML='<div class="msg">✓ Версия <b>v'+r.version+'</b> е публикувана · '+fmtSize(r.size)+'. Машината я взима при „Обнови от интернет“.</div>';
    loadUnits();
  }catch(e){el.innerHTML='<div class="msg err">'+e.message+'</div>';}
}
async function deleteUnitRelease(v){
  if(!confirm('Изтрий версия v'+v+' на XBody мода?')) return;
  await api('units/release/xbody/'+v,{method:'DELETE'});
  loadUnits();
}
function openUnitLog(id){window.open('/admin/api/units/log/'+id,'_blank')}
async function deleteUnitLog(id){
  if(!confirm('Изтрий лог №'+id+'?')) return;
  await api('units/log/'+id,{method:'DELETE'});
  loadUnits();
}

async function createLicense(){
  const customer=document.getElementById('c_customer').value.trim();
  if(!customer){document.getElementById('new_key').innerHTML='<div class="msg err">Въведи име на клиента / залата.</div>';return;}
  const r=await api('licenses/create',{method:'POST',body:JSON.stringify({
    customer,plan:document.getElementById('c_plan').value,
    max_devices:+document.getElementById('c_devices').value,
    expires_days:+document.getElementById('c_days').value||null
  })});
  document.getElementById('new_key').innerHTML=
    '<div class="msg">✓ Ключът е готов за <b>'+customer+'</b>:<br>'+
    '<span class="key-display"><code id="created_key">'+r.key+'</code></span>'+
    '<button class="secondary copy-btn" onclick="copyText(document.getElementById(\\'created_key\\').textContent,this)">Копирай</button><br>'+
    '<span style="font-size:.8rem;color:#8b949e">ID: '+r.id+' · Винаги можеш да го видиш пак от „Покажи“ в списъка · На таблета: Настройки → Достъп и лиценз → Активирай</span></div>';
  load();
}

// The key again, on demand (one licence at a time). Old keys (made before the server kept them) can't be read
// back: the admin may issue a new one — tablets already on this licence keep working.
async function revealKey(id){
  const cell=document.getElementById('key_'+id);
  const r=await api('licenses/'+id+'/key');
  if(r.key){
    cell.innerHTML='<code class="key-display" id="kv_'+id+'">'+r.key+'</code> '+
      '<button class="secondary copy-btn" onclick="copyText(document.getElementById(\\'kv_'+id+'\\').textContent,this)">Копирай</button>';
    return;
  }
  if(!confirm('Този ключ е създаден преди сървърът да пази ключовете и не може да се покаже.\\n\\nДа издам ли НОВ ключ за същия лиценз? Таблетите, които вече са активирани, продължават да работят; старият ключ спира да активира нови таблети.')) return;
  const n=await api('licenses/'+id+'/rekey',{method:'POST'});
  if(!n.key){alert('Не успях да издам нов ключ.');return;}
  await load();
  const c=document.getElementById('key_'+id);
  if(c) c.innerHTML='<code class="key-display" id="kv_'+id+'">'+n.key+'</code> '+
    '<button class="secondary copy-btn" onclick="copyText(document.getElementById(\\'kv_'+id+'\\').textContent,this)">Копирай</button>';
}

let _manageLicId=null;
let _catalog=null;

async function loadCatalog(){
  if(!_catalog) _catalog=await api('catalog');
  document.getElementById('catalog_modules').innerHTML='<div class="mod-grid">'+(_catalog.modules||[]).map(m=>
    '<div class="mod-item"><span><b>'+m.name+'</b> <code>'+m.id+'</code><br><span style="color:#8b949e;font-size:.75rem">'+m.desc+'</span></span></div>'
  ).join('')+'</div>';
  document.getElementById('catalog_features').innerHTML='<div class="mod-grid">'+(_catalog.features||[]).map(f=>
    '<div class="mod-item"><span><b>'+f.name+'</b> <code>'+f.id+'</code><br><span style="color:#8b949e;font-size:.75rem">'+f.desc+'</span></span></div>'
  ).join('')+'</div>';
}

function manageTab(which){
  document.getElementById('manage_mods').style.display=which==='mods'?'block':'none';
  document.getElementById('manage_ems').style.display=which==='ems'?'block':'none';
  document.getElementById('tab_mods').classList.toggle('on',which==='mods');
  document.getElementById('tab_ems').classList.toggle('on',which==='ems');
}

async function openManage(id){
  _manageLicId=id;
  const lic=(window._licenses||[]).find(x=>x.id===id)||{};
  if(!_catalog) _catalog=await api('catalog');
  document.getElementById('manage_title').textContent='Управление — '+(lic.customer||id);
  manageTab('ems');
  let mods=[];let feat=[];
  try{mods=JSON.parse(lic.mods||'[]')}catch(e){}
  try{feat=JSON.parse(lic.feat||'[]')}catch(e){}
  document.getElementById('mods_grid').innerHTML=(_catalog.modules||[]).map(m=>
    '<label class="mod-item"><input type="checkbox" data-mod="'+m.id+'" '+(mods.includes(m.id)?'checked':'')+'><span><b>'+m.name+'</b><br><span style="color:#8b949e;font-size:.72rem">'+m.id+'</span></span></label>'
  ).join('');
  document.getElementById('feat_grid').innerHTML=(_catalog.features||[]).map(f=>
    '<label class="mod-item"><input type="checkbox" data-feat="'+f.id+'" '+(feat.includes(f.id)?'checked':'')+'><span><b>'+f.name+'</b></span></label>'
  ).join('');
  await refreshEmsTable();
  document.getElementById('manage_modal').classList.add('on');
}
function closeManage(){document.getElementById('manage_modal').classList.remove('on');_manageLicId=null;}

async function refreshEmsTable(){
  if(!_manageLicId) return;
  const r=await api('licenses/'+_manageLicId+'/ems-devices');
  document.getElementById('ems_paired').innerHTML=(r.paired||[]).length
    ?'<b>Вече сдвоени от таблетите:</b> '+r.paired.join(', ')
    :'<b>От таблетите:</b> все още няма сдвоени (нормално при дистанционно добавяне).';
  document.getElementById('ems_table').innerHTML=(r.devices||[]).map(d=>
    '<tr><td><code>'+d.mac+'</code></td><td>'+(d.label||'—')+'</td><td><span class="tag '+d.status+'">'+((EMS_STATUS[d.status])||d.status)+'</span></td><td>'+fmtTs(d.created_at)+'</td><td class="actions">'+
    (d.status!=='revoked'?'<button class="danger" onclick="revokeEms('+d.id+')">Спри</button>':'<button class="secondary" onclick="activateEms('+d.id+')">Пусни</button>')+
    '<button class="danger" onclick="deleteEms('+d.id+')">Изтрий</button></td></tr>'
  ).join('')||'<tr><td colspan="5" class="empty">Няма костюми — добави MAC от етикета на устройството.</td></tr>';
}

async function saveEntitlements(){
  if(!_manageLicId) return;
  const mods=[...document.querySelectorAll('#mods_grid input[data-mod]:checked')].map(x=>x.dataset.mod);
  const feat=[...document.querySelectorAll('#feat_grid input[data-feat]:checked')].map(x=>x.dataset.feat);
  await api('licenses/'+_manageLicId+'/entitlements',{method:'PATCH',body:JSON.stringify({mods,feat})});
  alert('Модулите са запазени. Таблетът ще ги получи при следващо опресняване.');
  load();
}

async function addEmsDevice(){
  if(!_manageLicId) return;
  const mac=document.getElementById('ems_mac').value.trim();
  const label=document.getElementById('ems_label').value.trim();
  if(!mac){alert('Въведи MAC адрес от етикета на костюма.');return;}
  await api('licenses/'+_manageLicId+'/ems-devices',{method:'POST',body:JSON.stringify({mac,label,status:'pending'})});
  document.getElementById('ems_mac').value='';
  document.getElementById('ems_label').value='';
  await refreshEmsTable();load();
  alert('Костюмът е добавен. Клиентът: Настройки → Таблет и данни → „Обнови от сървъра“, после включва костюма в залата.');
}

async function approvePaired(){
  if(!_manageLicId) return;
  const r=await api('licenses/'+_manageLicId+'/ems-devices/approve-paired',{method:'POST'});
  await refreshEmsTable();load();
  alert('Добавени '+r.added.length+' нови MAC от таблетите (общо видени: '+r.total+').');
}

async function revokeEms(id){
  if(!_manageLicId||!confirm('Спри този костюм? Таблетът няма да може да се свърже с него.')) return;
  await api('licenses/'+_manageLicId+'/ems-devices/'+id,{method:'PATCH',body:JSON.stringify({status:'revoked'})});
  await refreshEmsTable();load();
}
async function activateEms(id){
  if(!_manageLicId) return;
  await api('licenses/'+_manageLicId+'/ems-devices/'+id,{method:'PATCH',body:JSON.stringify({status:'active'})});
  await refreshEmsTable();load();
}
async function deleteEms(id){
  if(!_manageLicId||!confirm('Изтрий записа за този костюм?')) return;
  await api('licenses/'+_manageLicId+'/ems-devices/'+id,{method:'DELETE'});
  await refreshEmsTable();load();
}

async function showLic(id){
  const lic=(window._licenses||[]).find(x=>x.id===id)||{};
  const a=await api('activations/'+id);
  const acts=a.activations||[];
  const active=acts.filter(x=>x.status==='active').length;
  document.getElementById('m_title').textContent=lic.customer||id;
  document.getElementById('m_body').innerHTML=
    '<p><b>План:</b> '+planLabel(lic.plan)+' · <b>Статус:</b> '+lic.status+' · <b>Таблети:</b> '+active+' / '+lic.max_devices+'</p>'+
    '<p><b>Костюми от сървъра:</b> '+(JSON.parse(lic.ems||'[]').join(', ')||'няма — добави с бутон „Костюми“')+'</p>'+
    '<h3 style="margin-top:.75rem">Таблети с този ключ</h3>'+
    (acts.length?'<table><tr><th>ID</th><th>Модел</th><th>Версия</th><th>Последно</th><th>Статус</th></tr>'+
    acts.map(x=>'<tr><td><code>'+fmtDev(x.device_id)+'</code></td><td>'+(x.device_model||'—')+'</td><td>'+(x.app_version||'?')+'</td><td>'+fmtTs(x.last_seen)+'</td><td><span class="tag '+x.status+'">'+x.status+'</span></td></tr>').join('')+'</table>'
    :'<p class="hint">Ключът още не е активиран на таблет. Дай го на клиента: Настройки → Достъп и лиценз.</p>');
  document.getElementById('m_actions').innerHTML=
    '<button class="secondary" onclick="closeLic();openManage(\\''+id+'\\')">Управление</button>'+
    (lic.status==='active'?'<button class="danger" onclick="closeLic();disable(\\''+id+'\\',\\''+(lic.customer||id).replace(/'/g,"")+'\\')">Спри ключа</button>':'<button onclick="closeLic();enable(\\''+id+'\\')">Пусни ключа</button>');
  document.getElementById('lic_modal').classList.add('on');
}
function closeLic(){document.getElementById('lic_modal').classList.remove('on')}

async function openSetup(licId,devId){
  if(!confirm('Отвори настройката на таблет '+fmtDev(devId)+'?\\n\\nВсички модули са отворени, докато на таблета не натиснат „Заключи“.')) return;
  await api('activations/'+licId+'/'+devId+'/setup',{method:'POST'});
  loadDevices();
}

async function approveDevice(licId,devId){
  const sel=document.getElementById('ap_'+devId);
  const target=sel?sel.value:licId;
  await api('activations/'+licId+'/'+devId+'/approve',{method:'POST',body:JSON.stringify({license_id:target})});
  loadDevices();load();
}

async function removeDevice(licId,devId){
  if(!confirm('Премахни таблет '+fmtDev(devId)+'?\\n\\nОсвобождава един слот — нов таблет може да активира същия ключ.')) return;
  await api('activations/'+licId+'/'+devId+'/remove',{method:'POST'});
  loadDevices();load();
}

async function disable(id,name){
  if(!confirm('Спри ключа за „'+name+'“?\\n\\nТаблетите ще заключат модулите при следващото опресняване (до 24 ч).')) return;
  await api('licenses/'+id,{method:'PATCH',body:JSON.stringify({status:'disabled'})});load();
}
async function setStudio(id,cur){
  const v=prompt('Код на студиото (вписва се в xbody.html — XEMS_STUDIO). 4–24 малки латински букви, цифри или тире:',cur);
  if(v===null||v.trim()===cur)return;
  try{await api('licenses/'+id,{method:'PATCH',body:JSON.stringify({studio_code:v.trim()})});load();}catch(e){alert(e.message);}
}

async function enable(id){
  await api('licenses/'+id,{method:'PATCH',body:JSON.stringify({status:'active'})});load();
}

async function setDeepWave(el){
  el.disabled=true;
  try{await api('activations/'+el.dataset.lic+'/'+el.dataset.dev+'/deepwave',{method:'POST',body:JSON.stringify({mode:Number(el.value)})});}
  catch(e){alert(e.message);loadDevices();}
  el.disabled=false;
}
async function setReporting(el){
  el.disabled=true;
  try{await api('activations/'+el.dataset.lic+'/'+el.dataset.dev+'/reporting',{method:'POST',body:JSON.stringify({on:el.checked})});}
  catch(e){el.checked=!el.checked;alert(e.message);}
  el.disabled=false;
}

const MODE_LABEL={manual:'ръчна',auto:'автоматична',ai:'AI',deepwave:'Deep Wave',face:'лице',massage:'масаж',other:'друго'};
function esc(s){return String(s==null?'':s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]))}
function fmtMs(t){return t?new Date(t).toLocaleString('bg-BG',{dateStyle:'short',timeStyle:'short'}):'—'}
function fmtDur(s){s=Math.round(+s||0);const h=Math.floor(s/3600),m=Math.round((s%3600)/60);return h?h+' ч '+m+' мин':m+' мин'}
function day(d){return d.toISOString().slice(0,10)}
function licName(id){const l=(window._licenses||[]).find(x=>x.id===id);return l?(l.customer||l.id):(id||'— (не е зачислен)')}

function openUsage(){
  const sel=document.getElementById('u_lic');
  if(sel.options.length<2) sel.innerHTML='<option value="">всички</option>'+(window._licenses||[]).map(l=>'<option value="'+esc(l.id)+'">'+esc(l.customer||l.id)+'</option>').join('');
  if(!document.getElementById('u_from').value){
    const t=new Date();document.getElementById('u_to').value=day(t);
    document.getElementById('u_from').value=day(new Date(t.getTime()-29*86400000));
  }
  loadUsage();loadHeadsets();
}

function usageQuery(){
  const q=new URLSearchParams();
  const v=k=>document.getElementById(k).value.trim();
  if(v('u_lic'))q.set('lic',v('u_lic'));
  if(v('u_from'))q.set('from',v('u_from'));
  if(v('u_to'))q.set('to',v('u_to'));
  if(v('u_mode')&&v('u_mode')!=='vr')q.set('mode',v('u_mode'));
  if(v('u_q'))q.set('q',v('u_q'));
  if(document.getElementById('u_tests').checked)q.set('tests','1');
  return q;
}

async function loadUsage(){
  const vr=document.getElementById('u_mode').value==='vr';
  const st=document.getElementById('u_stats');
  st.innerHTML='<div class="msg">Зареждам…</div>';
  try{
    const r=await api((vr?'vr?':'usage?')+usageQuery().toString());
    const by=document.getElementById('u_by'),rows=document.getElementById('u_rows');
    if(vr){
      st.innerHTML='<div class="stat"><span>Сесии в игри</span><b>'+r.total.n+'</b></div><div class="stat"><span>Време в игри</span><b>'+fmtDur(r.total.secs)+'</b></div>';
      document.getElementById('u_by_title').textContent='По игри';
      by.tHead.innerHTML='<tr><th>Игра</th><th>Пакет</th><th>Сесии</th><th>Време</th></tr>';
      by.tBodies[0].innerHTML=r.byApp.map(x=>'<tr><td>'+esc(x.label||'—')+'</td><td><code>'+esc(x.pkg)+'</code></td><td>'+x.n+'</td><td>'+fmtDur(x.secs)+'</td></tr>').join('')||'<tr><td colspan="4" class="empty">Няма записи.</td></tr>';
      rows.tHead.innerHTML='<tr><th>Начало</th><th>Край</th><th>Време</th><th>Игра</th><th>Студио</th><th>Очила</th></tr>';
      rows.tBodies[0].innerHTML=r.rows.map(x=>'<tr><td>'+fmtMs(x.id)+'</td><td>'+fmtMs(x.end_ms)+'</td><td>'+fmtDur((x.end_ms-x.id)/1000)+'</td><td>'+esc(x.label||x.pkg)+'</td><td>'+esc(licName(x.license_id))+'</td><td>'+esc(x.headset_label||x.headset_id)+'</td></tr>').join('')||'<tr><td colspan="6" class="empty">Няма записи за този период.</td></tr>';
    }else{
      st.innerHTML='<div class="stat"><span>Процедури</span><b>'+r.total.n+'</b></div><div class="stat"><span>Време на машината</span><b>'+fmtDur(r.total.work)+'</b></div><div class="stat"><span>Клиенти</span><b>'+r.total.clients+'</b></div><div class="stat"><span>Гости</span><b>'+r.total.guests+'</b></div>';
      document.getElementById('u_by_title').textContent='По програми';
      by.tHead.innerHTML='<tr><th>Програма</th><th>Вид</th><th>Брой</th><th>Време</th></tr>';
      by.tBodies[0].innerHTML=r.byProgram.map(x=>'<tr><td>'+esc(x.program||'—')+'</td><td>'+esc(MODE_LABEL[x.mode]||x.mode)+'</td><td>'+x.n+'</td><td>'+fmtDur(x.work)+'</td></tr>').join('')||'<tr><td colspan="4" class="empty">Няма записи.</td></tr>';
      rows.tHead.innerHTML='<tr><th>Начало</th><th>Работа</th><th>Вид</th><th>Програма</th><th>Клиент</th><th>Студио</th><th>Таблет</th><th></th></tr>';
      rows.tBodies[0].innerHTML=r.rows.map(x=>'<tr><td>'+fmtMs(x.id)+'</td><td>'+fmtDur(x.work_s)+'</td><td>'+esc(MODE_LABEL[x.mode]||x.mode)+'</td><td>'+esc(x.program||'—')+'</td><td>'+(x.client_id?esc(x.client):'<i>гост</i>')+'</td><td>'+esc(licName(x.license_id))+'</td><td><code>'+fmtDev(x.device_id)+'</code></td><td>'+(x.short?'<span class="tag disabled">тест</span> ':'')+(x.stopped?'<span class="tag removed">прекъсната</span>':'')+'</td></tr>').join('')||'<tr><td colspan="8" class="empty">Няма записи за този период.</td></tr>';
    }
    document.getElementById('u_count').textContent=r.rows.length>=2000?'(първите 2000 — стесни периода или свали CSV)':'('+r.rows.length+')';
  }catch(e){st.innerHTML='<div class="msg err">'+esc(e.message)+'</div>';}
}

async function usageCsv(){
  const vr=document.getElementById('u_mode').value==='vr';
  const r=await fetch('/admin/api/'+(vr?'vr.csv?':'usage.csv?')+usageQuery().toString());
  if(!r.ok){alert('Грешка '+r.status);return;}
  const a=document.createElement('a');a.href=URL.createObjectURL(await r.blob());
  a.download=(vr?'xems-vr-':'xems-usage-')+day(new Date())+'.csv';a.click();
}

async function loadHeadsets(){
  const h=await api('vr/headsets');
  const opts=id=>'<option value="">— избери студио —</option>'+(window._licenses||[]).map(l=>'<option value="'+esc(l.id)+'"'+(l.id===id?' selected':'')+'>'+esc(l.customer||l.id)+'</option>').join('');
  document.querySelector('#vr_table tbody').innerHTML=(h.headsets||[]).map(x=>'<tr><td><code>'+esc(x.id)+'</code></td><td>'+esc(x.model||'—')+'</td><td><select id="hs_l_'+x.id+'">'+opts(x.license_id)+'</select></td><td><input id="hs_n_'+x.id+'" value="'+esc(x.label)+'" placeholder="напр. Ерголайн 1" style="width:9rem"></td><td>'+fmtTs(x.last_seen)+'</td><td>'+fmtMs(x.covered_to)+'</td><td>'+
    (x.silent?'<span class="tag removed">не се обажда над 2 дни</span> ':'')+(x.gap?'<span class="tag disabled">дупка в историята</span> ':'')+(!x.license_id?'<span class="tag disabled">чака студио</span>':'')+(!x.silent&&!x.gap&&x.license_id?'<span class="tag active">наред</span>':'')+
    '</td><td><button class="secondary" data-id="'+x.id+'" onclick="saveHeadset(this)">Запази</button></td></tr>').join('')||'<tr><td colspan="8" class="empty">Още няма очила с отчетчик.</td></tr>';
}

async function saveHeadset(b){
  const id=b.dataset.id;
  try{await api('vr/headsets/'+id,{method:'POST',body:JSON.stringify({license_id:document.getElementById('hs_l_'+id).value,label:document.getElementById('hs_n_'+id).value})});loadHeadsets();}
  catch(e){alert(e.message);}
}

load();
</script>
</body>
</html>`;
