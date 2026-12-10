---
hide: false
layout: center
---

# Арихтектура ПО

<div class="text-xl text-gray-400 font-light mt-3 tracking-[0.2em] uppercase">Часть 3. Документирование архитектуры. Архитектурные каты</div>
<div class="mt-5 mx-auto w-20 h-1 bg-gradient-to-r from-blue-500 to-indigo-600 rounded-full"></div>

<style>
h1 {
  background-color: #2B90B6;
  background-image: linear-gradient(45deg, #4EC5D4 10%, #146b8c 20%);
  background-size: 100%;
  -webkit-background-clip: text;
  -moz-background-clip: text;
  -webkit-text-fill-color: transparent;
  -moz-text-fill-color: transparent;
}
</style>

---
hide: false
layout: default
---

# Архитектурные каты

<p class="text-sm opacity-70 italic -mt-2">Формализованное упражнение для тренировки архитектурного мышления вне проектной рутины</p>

<blockquote class="border-l-4 border-blue-500 bg-blue-50 pl-4 pr-3 py-2.5 my-2 italic text-sm text-slate-700">
  Архитектурная ката — это способ целенаправленно практиковать навыки архитектурного проектирования: берётся вымышленная задача с конкретными нефункциональными требованиями, и за ограниченное время нужно предложить архитектуру, которая им удовлетворяет; затем решение сравнивается с эталонным.
</blockquote>

<div class="grid grid-cols-2 gap-4 mt-3">

<!-- Production column -->
<div class="bg-white border border-slate-200 rounded-lg p-3">
<div class="flex items-center gap-2 mb-2">
<span class="bg-orange-100 text-orange-700 rounded px-2 py-0.5 font-bold text-xs">Production</span>
<strong class="text-sm text-slate-900">Работа на боевом проекте</strong>
</div>
<ul class="text-xs text-slate-700 leading-relaxed space-y-1">
<li>— Реальные сроки, бюджеты, согласования</li>
<li>— Легаси-код и технический долг</li>
<li>— Политики, устаревшие решения, риски</li>
<li>— Гетерогенная команда по уровню</li>
<li>— Ошибки дорого стоят (деньги/репутация)</li>
<li>— Решение привязано к конкретному контексту</li>
</ul>
</div>

<!-- Kata column -->
<div class="bg-white border border-slate-200 rounded-lg p-3">
<div class="flex items-center gap-2 mb-2">
<span class="bg-emerald-100 text-emerald-700 rounded px-2 py-0.5 font-bold text-xs">Kata</span>
<strong class="text-sm text-slate-900">Тренировка</strong>
</div>
<ul class="text-xs text-slate-700 leading-relaxed space-y-1">
<li>— Фиктивная задача с заданными NFR</li>
<li>— Жёсткий time-box (30 мин — 2 часа)</li>
<li>— Только текст требований и вы</li>
<li>— Чистый лист, нет легаси</li>
<li>— Ошибки ничего не стоят (throwaway)</li>
<li>— Сравнение с эталонным решением</li>
</ul>
</div>

</div>

<p class="text-xs text-slate-500 italic mt-3 text-center">
  Source: Richards M., Ford N. <em>Fundamentals of Software Architecture</em>. — Sebastopol, CA: O'Reilly Media, 2020. — 432 p. — ISBN 978-0-596-55555-1.
</p>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/title">← Титульный слайд</a>
  <a href="/lesson12">Занятие 12 →</a>
</div>

---
hide: false
layout: default
---

# 1 шаг. Понять что требуется

<p class="text-sm opacity-70 italic -mt-2">Какие входные данные собираем и какие артефакты получаем на выходе первого шага</p>

<div class="grid grid-cols-2 gap-4 mt-2">

<!-- =============== ВХОД =============== -->
<div class="bg-blue-50 border-2 border-blue-200 rounded-lg p-2">
<h3 class="text-sm font-bold text-blue-900 mb-1.5 flex items-center gap-1">
<span class="bg-blue-500 text-white rounded px-2 py-0 font-bold text-xs">ВХОД</span>
Что анализируем
</h3>

<v-clicks>

<div class="bg-white border border-blue-200 rounded p-2 mb-1.5">
<strong class="text-xs text-blue-800">Контекст</strong>
<p class="text-xs text-slate-700 leading-tight">Краткое описание ИТ-решения, мотивация к его появлению. Пользователи и бизнес-цели.</p>
</div>

<div class="bg-white border border-blue-200 rounded p-2 mb-1.5">
<strong class="text-xs text-blue-800">Функциональные требования</strong>
<p class="text-xs text-slate-700 leading-tight">Функции, которые будут реализованы в компонентах системы.</p>
</div>

<div class="bg-white border border-blue-200 rounded p-2">
<strong class="text-xs text-blue-800">Нефункциональные требования</strong>
<p class="text-xs text-slate-700 leading-tight">Архитектурные характеристики, которые необходимо учесть при проектировании системы (с обоснованием их применения).</p>
</div>

</v-clicks>
</div>

<!-- =============== ВЫХОД =============== -->
<div class="bg-emerald-50 border-2 border-emerald-200 rounded-lg p-2">
<h3 class="text-sm font-bold text-emerald-900 mb-1.5 flex items-center gap-2">
<span class="bg-emerald-500 text-white rounded px-2 py-0 font-bold text-xs">ВЫХОД</span>
Что получаем
</h3>

<v-clicks>

<div class="bg-white border border-emerald-200 rounded p-2 mb-1.5 flex items-start gap-2">
<span class="shrink-0 w-5 h-5 bg-emerald-500 text-white rounded-full flex items-center justify-center text-[10px] font-bold">1</span>
<div class="leading-tight">
<strong class="text-xs text-emerald-800">Мета-модель Системы</strong>
<p class="text-xs text-slate-600 leading-tight">Список доменов: ядро, вспомогтельные, внешние</p>
</div>
</div>

<div class="bg-white border border-emerald-200 rounded p-2 mb-1.5 flex items-start gap-2">
<span class="shrink-0 w-5 h-5 bg-emerald-500 text-white rounded-full flex items-center justify-center text-[10px] font-bold">2</span>
<div class="leading-tight">
<strong class="text-xs text-emerald-800">Описание основных компонентов</strong>
<p class="text-xs text-slate-600 leading-tight">диаграмма компонентов</p>
</div>
</div>

<div class="bg-white border border-emerald-200 rounded p-2 mb-1.5 flex items-start gap-2">
<span class="shrink-0 w-5 h-5 bg-emerald-500 text-white rounded-full flex items-center justify-center text-[10px] font-bold">3</span>
<div class="leading-tight">
<strong class="text-xs text-emerald-800">Спецификации основных интерфейсов</strong>
<p class="text-xs text-slate-600 leading-tight">API Системы</p>
</div>
</div>

<div class="bg-white border border-emerald-200 rounded p-1.5 flex items-start gap-2">
<span class="shrink-0 w-5 h-5 bg-emerald-500 text-white rounded-full flex items-center justify-center text-[10px] font-bold">4</span>
<div class="leading-tight">
<strong class="text-xs text-emerald-800">Модель данных компонентов</strong>
<p class="text-xs text-slate-600 leading-tight">ER-диаграммы / схемы БД</p>
</div>
</div>

</v-clicks>
</div>

</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/title">← Титульный слайд</a>
  <a href="/lesson12">Занятие 12 →</a>
</div>

---
hide: false
layout: default
---

# Формализация задачи

<p class="text-sm opacity-70 italic -mt-2">Шаг 1 архитектурного проектирования: разложить задачу на четыре оси анализа</p>

<v-clicks>

<div class="bg-white border border-blue-200 rounded-lg p-2 mb-1.5 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-blue-500 text-white rounded-full flex items-center justify-center font-bold text-xs">1</span>
<div>
<strong class="text-sm text-blue-900">Scope</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Определить границы задачи (что делаем / что не делаем).</p>
</div>
</div>

<div class="bg-white border border-emerald-200 rounded-lg p-2 mb-1.5 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-emerald-500 text-white rounded-full flex items-center justify-center font-bold text-xs">2</span>
<div>
<strong class="text-sm text-emerald-900">Функционал</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Сформировать список сценариев работы системы.</p>
</div>
</div>

<div class="bg-white border border-amber-200 rounded-lg p-2 mb-1.5 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-amber-500 text-white rounded-full flex items-center justify-center font-bold text-xs">3</span>
<div>
<strong class="text-sm text-amber-900">Качество (-ilities)</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Выявить критичные нефункциональные требования.</p>
</div>
</div>

<div class="bg-white border border-purple-200 rounded-lg p-2 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-purple-500 text-white rounded-full flex items-center justify-center font-bold text-xs">4</span>
<div>
<strong class="text-sm text-purple-900">Trade-offs</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Расставить приоритеты и найти баланс между конкурирующими требованиями.</p>
</div>
</div>

</v-clicks>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/title">← Титульный слайд</a>
  <a href="/lesson13">Занятие 13 →</a>
</div>

---
hide: false
layout: default
---

# Управление границами и интеграциями

<p class="text-sm opacity-70 italic -mt-2">Шаг 2 архитектурного проектирования: выбрать как именно компоненты будут общаться</p>

<v-clicks>

<div class="bg-white border border-blue-200 rounded-lg p-2 mb-1.5 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-blue-500 text-white rounded-full flex items-center justify-center font-bold text-xs">1</span>
<div>
<strong class="text-sm text-blue-900">Паттерны</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Выбрать стиль интеграции: Файлы · Shared DB · Sync RPC · Async Messaging.</p>
</div>
</div>

<div class="bg-white border border-emerald-200 rounded-lg p-2 mb-1.5 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-emerald-500 text-white rounded-full flex items-center justify-center font-bold text-xs">2</span>
<div>
<strong class="text-sm text-emerald-900">Сценарии</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Спроектировать точки интеграции под конкретные Use Cases.</p>
</div>
</div>

<div class="bg-white border border-amber-200 rounded-lg p-2 mb-1.5 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-amber-500 text-white rounded-full flex items-center justify-center font-bold text-xs">3</span>
<div>
<strong class="text-sm text-amber-900">Протоколы</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Определить стиль API: REST · GraphQL · gRPC · AsyncAPI.</p>
</div>
</div>

<div class="bg-white border border-purple-200 rounded-lg p-2 flex items-start gap-2.5">
<span class="shrink-0 w-7 h-7 bg-purple-500 text-white rounded-full flex items-center justify-center font-bold text-xs">4</span>
<div>
<strong class="text-sm text-purple-900">Контракты</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Зафиксировать спецификации и схемы данных.</p>
</div>
</div>

</v-clicks>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/title">← Титульный слайд</a>
  <a href="/lesson13">Занятие 13 →</a>
</div>

---
hide: false
layout: default
---

# Точка зрения на архитектуру

<p class="text-sm opacity-70 italic -mt-2">Понятийный аппарат ISO/IEC/IEEE 42010 «Системная и программная инженерия — Описание архитектуры»</p>

<div class="grid grid-cols-2 gap-3 mt-2">

<!-- ЛЕВАЯ КОЛОНКА: стандарт -->
<div class="flex flex-col gap-2.5">

<div class="bg-blue-50 border border-blue-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<span class="bg-blue-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-[10px] shrink-0">VP</span>
<strong class="text-[12.5px] text-blue-900 leading-tight">Определение стандарта</strong>
</div>
<div class="border-l-4 border-blue-400 pl-2 text-[10.5px] leading-tight text-slate-700 italic">
  «Architecture viewpoint: work product establishing the conventions for the construction, interpretation and use of architecture views to frame specific system concerns» — <span class="not-italic text-slate-500">ISO/IEC/IEEE 42010:2011, 3.6</span>
</div>
<div class="mt-1.5 text-[10.5px] leading-tight text-slate-700">
  <strong class="text-blue-900">Точка зрения на архитектуру</strong> — рабочий продукт, устанавливающий соглашения для представлений архитектуры и задающий отражаемые ими интересы (concerns).
</div>
</div>

<div class="bg-white border border-slate-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<strong class="text-[12px] text-slate-800">Ключевые понятия стандарта</strong>
</div>
<ol class="text-[10px] leading-tight text-slate-700 space-y-1">
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">1</span><span><strong class="text-slate-900">Точка зрения (Viewpoint)</strong> — соглашения для представлений архитектуры</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">2</span><span><strong class="text-slate-900">Представление (View)</strong> — продукт, выражающий архитектуру</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">3</span><span><strong class="text-slate-900">Интерес (Concern)</strong> — интерес к системе, значимый для стейкхолдера</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">4</span><span><strong class="text-slate-900">Вид модели (Model Kind)</strong> — соглашения для типа моделирования</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">5</span><span><strong class="text-slate-900">Заинтересованная сторона (Stakeholder)</strong> — лицо или организация с интересом</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">6</span><span><strong class="text-slate-900">Описание архитектуры (AD)</strong> — продукт, выражающий архитектуру</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">7</span><span><strong class="text-slate-900">Язык описания (ADL)</strong> — язык представления информации об архитектуре</span></li>
</ol>
</div>

</div>

<!-- ПРАВАЯ КОЛОНКА: наборы точек зрения -->
<div class="flex flex-col gap-2.5">

<div class="bg-white border border-emerald-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<span class="bg-emerald-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-[10px] shrink-0">VP</span>
<strong class="text-[12.5px] text-emerald-900 leading-tight">Существующие наборы точек зрения</strong>
</div>
<ol class="text-[10px] leading-tight text-slate-700 space-y-1">
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">1</span><span><strong class="text-slate-900">Kruchten 4+1</strong> — logical, development, process, physical + сценарийный<br><a href="http://www.cs.ubc.ca/~gregor/teaching/papers/4+1view-architecture.pdf" target="_blank" rel="noopener" class="text-emerald-700 underline hover:text-emerald-900">Kruchten P. Architectural Blueprints — The “4+1” View Model of Software Architecture // IEEE Software, 1995, 12(6), 42–50</a></span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">2</span><span><strong class="text-slate-900">RM-ODP</strong> — enterprise, information, computational, engineering, technology<br><a href="https://www.itu.int/rec/T-REC-X.901" target="_blank" rel="noopener" class="text-emerald-700 underline hover:text-emerald-900">ITU-T X.901–X.904 | ISO/IEC 10746. Open distributed processing — Reference model, 1995</a></span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">3</span><span><strong class="text-slate-900">Rozanski &amp; Woods</strong> — capability, design, deployment, implementation, integration<br><a href="https://www.informit.com/store/software-architecture-creating-a-foundation-for-practice-9780321127427" target="_blank" rel="noopener" class="text-emerald-700 underline hover:text-emerald-900">Rozanski N., Woods N. Software Architecture: Creating a Foundation for Practice. Addison-Wesley, 2012 (ISBN 978-0-321-12712-4)</a></span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">4</span><span><strong class="text-slate-900 border-b-2 border-red-500">C4</strong> — system context, container, component, code (+ dynamic, deployment, landscape)<br><a href="https://c4model.com/diagrams" target="_blank" rel="noopener" class="text-emerald-700 underline hover:text-emerald-900">Brown S. The C4 Model for Software Architecture. O'Reilly, 2019; c4model.com (CC BY 4.0)</a></span></li>
</ol>
</div>

<div class="bg-slate-50 border border-slate-200 rounded-lg px-2 py-1">
<p class="text-[9.5px] leading-tight text-slate-600">
  <strong class="text-slate-800">Стандарт:</strong> ISO/IEC/IEEE 42010:2011 (ГОСТ Р 57100-2016) — <a href="https://www.iso.org/standard/50508.html" target="_blank" rel="noopener" class="underline hover:text-slate-800">iso.org/standard/50508</a>; изд. 2, 2022 — <a href="https://www.iso.org/standard/74393.html" target="_blank" rel="noopener" class="underline hover:text-slate-800">iso.org/standard/74393</a>
</p>
</div>

</div>

</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/120">← Управление границами и интеграциями</a>
  <a href="/122">Модель C4 →</a>
</div>

---
hide: false
layout: default
---

# Модель C4

<p class="text-sm leading-snug -mt-4 text-gray-500">
  Четыре уровня описания одной системы: от окружения до кода. Каждый следующий уровень <strong class="text-gray-700">детализирует один блок</strong> предыдущего (zoom-in).
</p>

<div class="flex items-stretch gap-0 mt-3 h-[292px]">

  <!-- L1: Context -->
  <div class="flex-1 bg-blue-50 border-2 border-blue-300 rounded-xl p-2.5 flex flex-col">
    <div class="flex items-center gap-1.5 mb-2 pb-1.5 border-b border-blue-200">
      <span class="bg-blue-600 text-white rounded px-1.5 py-0.5 font-mono font-bold text-[10px]">L1</span>
      <strong class="text-blue-900 text-[13px] leading-[16px]">Context</strong>
    </div>
    <div class="flex-1 flex flex-col items-center justify-center gap-1.5">
      <div class="flex flex-col items-center">
        <span class="w-9 h-9 rounded-full bg-blue-100 border-2 border-blue-400 flex items-center justify-center">
          <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1d4ed8" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="7" r="4"/>
            <path d="M4 21a8 8 0 0 1 16 0"/>
          </svg>
        </span>
        <span class="text-[10px] text-gray-600 mt-1">User</span>
      </div>
      <svg viewBox="0 0 12 16" class="w-3 h-4">
        <path d="M6 0 V13" stroke="#94a3b8" stroke-width="1.6"/>
        <path d="M2 9 L6 14 L10 9" fill="none" stroke="#94a3b8" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/>
      </svg>
      <div class="w-full bg-white border-2 border-blue-400 rounded-lg px-2 py-1.5 text-center">
        <div class="text-[12px] font-semibold text-blue-900 leading-[15px]">System</div>
        <div class="text-[9px] text-gray-500 italic leading-[11px]">software system in scope</div>
      </div>
    </div>
  </div>

  <!-- стрелка L1 -> L2 -->
  <div class="w-8 flex items-center justify-center">
    <svg viewBox="0 0 32 24" class="w-8 h-6">
      <line x1="2" y1="12" x2="22" y2="12" stroke="#94a3b8" stroke-width="2.5"/>
      <path d="M20 6 L28 12 L20 18 Z" fill="#94a3b8"/>
    </svg>
  </div>

  <!-- L2: Container -->
  <div class="flex-1 bg-indigo-50 border-2 border-indigo-300 rounded-xl p-2.5 flex flex-col">
    <div class="flex items-center gap-1.5 mb-2 pb-1.5 border-b border-indigo-200">
      <span class="bg-indigo-600 text-white rounded px-1.5 py-0.5 font-mono font-bold text-[10px]">L2</span>
      <strong class="text-indigo-900 text-[13px] leading-[16px]">Container</strong>
    </div>
    <div class="flex-1 flex flex-col items-center justify-center gap-1.5">
      <div class="w-full bg-white border-2 border-indigo-400 rounded-lg px-2 py-1.5 text-center">
        <div class="text-[12px] font-semibold text-indigo-900 leading-[15px]">Web App</div>
        <div class="text-[9px] text-gray-500 italic leading-[11px]">приложение</div>
      </div>
      <svg viewBox="0 0 12 16" class="w-3 h-4">
        <path d="M6 0 V13" stroke="#94a3b8" stroke-width="1.6"/>
        <path d="M2 9 L6 14 L10 9" fill="none" stroke="#94a3b8" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/>
      </svg>
      <div class="w-full bg-white border-2 border-indigo-400 rounded-lg px-2 py-1.5 text-center">
        <div class="text-[12px] font-semibold text-indigo-900 leading-[15px]">Database</div>
        <div class="text-[9px] text-gray-500 italic leading-[11px]">хранилище</div>
      </div>
    </div>
  </div>

  <!-- стрелка L2 -> L3 -->
  <div class="w-8 flex items-center justify-center">
    <svg viewBox="0 0 32 24" class="w-8 h-6">
      <line x1="2" y1="12" x2="22" y2="12" stroke="#94a3b8" stroke-width="2.5"/>
      <path d="M20 6 L28 12 L20 18 Z" fill="#94a3b8"/>
    </svg>
  </div>

  <!-- L3: Component -->
  <div class="flex-1 bg-violet-50 border-2 border-violet-300 rounded-xl p-2.5 flex flex-col">
    <div class="flex items-center gap-1.5 mb-2 pb-1.5 border-b border-violet-200">
      <span class="bg-violet-600 text-white rounded px-1.5 py-0.5 font-mono font-bold text-[10px]">L3</span>
      <strong class="text-violet-900 text-[13px] leading-[16px]">Component</strong>
    </div>
    <div class="flex-1 flex flex-col items-center justify-center gap-1">
      <div class="w-full bg-white border-2 border-violet-400 rounded-lg px-2 py-1 text-center">
        <div class="text-[12px] font-semibold text-violet-900 leading-[15px]">Controller</div>
      </div>
      <svg viewBox="0 0 12 12" class="w-3 h-3">
        <path d="M6 0 V9" stroke="#94a3b8" stroke-width="1.6"/>
        <path d="M3 6 L6 10 L9 6" fill="none" stroke="#94a3b8" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/>
      </svg>
      <div class="w-full bg-white border-2 border-violet-400 rounded-lg px-2 py-1 text-center">
        <div class="text-[12px] font-semibold text-violet-900 leading-[15px]">Service</div>
      </div>
      <svg viewBox="0 0 12 12" class="w-3 h-3">
        <path d="M6 0 V9" stroke="#94a3b8" stroke-width="1.6"/>
        <path d="M3 6 L6 10 L9 6" fill="none" stroke="#94a3b8" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/>
      </svg>
      <div class="w-full bg-white border-2 border-violet-400 rounded-lg px-2 py-1 text-center">
        <div class="text-[12px] font-semibold text-violet-900 leading-[15px]">Model</div>
      </div>
    </div>
  </div>

  <!-- стрелка L3 -> L4 -->
  <div class="w-8 flex items-center justify-center">
    <svg viewBox="0 0 32 24" class="w-8 h-6">
      <line x1="2" y1="12" x2="22" y2="12" stroke="#94a3b8" stroke-width="2.5"/>
      <path d="M20 6 L28 12 L20 18 Z" fill="#94a3b8"/>
    </svg>
  </div>

  <!-- L4: Code -->
  <div class="flex-1 bg-fuchsia-50 border-2 border-fuchsia-300 rounded-xl p-2.5 flex flex-col">
    <div class="flex items-center gap-1.5 mb-2 pb-1.5 border-b border-fuchsia-200">
      <span class="bg-fuchsia-600 text-white rounded px-1.5 py-0.5 font-mono font-bold text-[10px]">L4</span>
      <strong class="text-fuchsia-900 text-[13px] leading-[16px]">Code</strong>
    </div>
    <div class="flex-1 flex flex-col items-center justify-center gap-1.5">
      <div class="w-full bg-white border-2 border-fuchsia-400 rounded-lg px-2 py-1.5 text-center">
        <div class="text-[12px] font-semibold text-fuchsia-900 leading-[15px]">Class</div>
      </div>
      <div class="w-full bg-white border-2 border-fuchsia-400 rounded-lg px-2 py-1.5 text-center">
        <div class="text-[12px] font-semibold text-fuchsia-900 leading-[15px]">Interface</div>
      </div>
      <div class="w-full bg-white border-2 border-fuchsia-400 rounded-lg px-2 py-1.5 text-center">
        <div class="text-[12px] font-semibold text-fuchsia-900 leading-[15px]">Function</div>
      </div>
    </div>
  </div>

</div>

<!-- Принцип zoom-in -->
<div class="mt-3 bg-slate-50 border border-slate-200 rounded-lg px-3 py-2 text-[11px] text-gray-700 leading-snug text-center">
  <strong class="text-gray-900">Принцип zoom-in:</strong> каждый уровень раскрывает <em>один</em> блок предыдущего — от окружения к коду, а не «всё сразу».
</div>

<!-- Источник -->
<div class="text-[9px] text-gray-400 leading-tight italic text-center mt-2">
  Источник: Simon Brown. <em>The C4 Model: Visualizing Software Architecture</em> —
  <a href="https://c4model.com" class="underline hover:text-gray-600">c4model.com</a>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/116">← Архитектура ПО</a>
  <a href="/lesson10">Занятие 10 →</a>
</div>

---
hide: false
layout: default
---

# 1 уровень. Контекст

<div class="grid grid-cols-2 gap-4 mt-2">

  <!-- ЛЕВАЯ ЧАСТЬ: текст -->
  <div>
    <p class="text-[13.5px] leading-[19px] text-gray-700">
      Диаграмма контекста подходит для бизнес-пользователей, которым не нужно погружаться в технические нюансы. Основное внимание должно быть уделено <strong class="text-gray-900">людям</strong> (акторам, ролям, пользователям и т. д.) и <strong class="text-gray-900">программным системам</strong>, а не технологиям, протоколам и другим деталям низкого уровня.
    </p>
    <p class="mt-3 text-[13.5px] font-semibold text-gray-800 leading-[19px]">
      Цели диаграммы — ответить на следующие вопросы:
    </p>
    <ul class="mt-1.5 space-y-1.5 text-[13px] leading-[18px] text-gray-700">
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Какие пользователи используют документируемую систему?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>С какими системами взаимодействует документируемая система?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Для чего нужны взаимодействия с другими системами?</span>
      </li>
    </ul>
    <div class="mt-3 rounded-lg border border-gray-200 bg-gray-50 px-3 py-2 text-[12px] leading-[16px] text-gray-600">
      <strong class="text-gray-800">Нотация:</strong> прямоугольник — программная система, человечек — актор.
      Стрелка подписана целью взаимодействия.
    </div>
  </div>

  <!-- ПРАВАЯ ЧАСТЬ: диаграмма контекста -->
  <div class="flex flex-col items-center justify-center">
    <img src="/Level1_C4.webp" alt="Диаграмма контекста C4 уровня 1: пользователь (user) взаимодействует с внутренней системой Internal company system, отмеченной зелёным, и с внешней системой Email system, показанной серым" class="w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
    <div class="mt-2 text-[11px] leading-[15px] text-gray-500 text-center">
      <strong class="text-gray-700">Уровень 1:</strong> <em>Internal company system</em> — система в области описания (зелёная);
      <em>Email system</em> — внешняя система (серая).
    </div>
  </div>

</div>

<!-- Источник -->
<div class="text-[9px] text-gray-400 leading-tight italic text-center mt-2">
  Источник: Simon Brown. <em>The C4 Model: Visualizing Software Architecture</em> —
  <a href="https://c4model.com" class="underline hover:text-gray-600">c4model.com</a>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/122">← Модель C4</a>
  <a href="/lesson10">Занятие 10 →</a>
</div>

---
hide: false
layout: default
---

# 2 уровень. Контейнеры

<div class="grid grid-cols-2 gap-4 mt-2">

  <!-- ЛЕВАЯ ЧАСТЬ: текст -->
  <div>
    <p class="text-[13.5px] leading-[19px] text-gray-700">
      Диаграмма контейнеров подходит для пользователей, которым нужно понять <strong class="text-gray-900">архитектуру приложения</strong> без глубокого погружения в техническую часть. Это <strong class="text-gray-900">наиболее полезная и обязательная абстракция</strong> при документировании системы.
    </p>
    <p class="mt-3 text-[13.5px] font-semibold text-gray-800 leading-[19px]">
      Цели диаграммы — ответить на следующие вопросы:
    </p>
    <ul class="mt-1.5 space-y-1.5 text-[13px] leading-[18px] text-gray-700">
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Из каких контейнеров состоит система?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Как контейнеры взаимодействуют между собой?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Как контейнеры взаимодействуют с внешними системами?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Как пользователи взаимодействуют с документируемой системой?</span>
      </li>
    </ul>
    <div class="mt-3 rounded-lg border border-gray-200 bg-gray-50 px-3 py-2 text-[12px] leading-[16px] text-gray-600">
      <strong class="text-gray-800">Нотация:</strong> контейнер — отдельный запускаемый процесс или хранилище
      (приложение, БД, очередь). Контейнеры <em>внутри</em> системы показаны в её рамке, внешние — за её пределами.
    </div>
  </div>

  <!-- ПРАВАЯ ЧАСТЬ: диаграмма контейнеров -->
  <div class="flex flex-col items-center justify-center">
    <img src="/Level2_C4.webp" alt="Диаграмма контейнеров C4 уровня 2: пользователь посещает портал (SPA на ReactJS), который обращается по HTTPS к API-приложению на ASP.NET Core, взаимодействующему с БД MySQL и отправляющему email через внешнюю систему Email System" class="w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
    <div class="mt-2 text-[11px] leading-[15px] text-gray-500 text-center">
      <strong class="text-gray-700">Уровень 2:</strong> внутренняя система — <em>Internal company system</em>: SPA, API-приложение и БД; Email System — внешняя система.
    </div>
  </div>

</div>

<!-- Источник -->
<div class="text-[9px] text-gray-400 leading-tight italic text-center mt-2">
  Источник: Simon Brown. <em>The C4 Model: Visualizing Software Architecture</em> —
  <a href="https://c4model.com" class="underline hover:text-gray-600">c4model.com</a>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/123">← 1 уровень. Контекст</a>
  <a href="/lesson10">Занятие 10 →</a>
</div>

---
hide: false
layout: default
---

# Уровень 3. Компоненты

<div class="grid grid-cols-2 gap-4 mt-2">

  <!-- ЛЕВАЯ ЧАСТЬ: текст -->
  <div>
    <p class="text-[13px] leading-[18px] text-gray-700">
      Целевая аудитория этого уровня абстракции — <strong class="text-gray-900">программисты и архитекторы</strong>. В этом контексте <strong class="text-gray-900">компонент</strong> — группа связанных функций, объединённых чётко определённым интерфейсом. В Java или C#, например, это набор классов реализации, стоящих за интерфейсом. Все компоненты <em>не являются</em> отдельно развертываемыми единицами и обычно выполняются внутри контейнера в одном и том же пространстве процесса.
    </p>
    <p class="mt-2.5 text-[13.5px] font-semibold text-gray-800 leading-[19px]">
      Цели диаграммы — ответить на следующие вопросы:
    </p>
    <ul class="mt-1 space-y-1.5 text-[12.5px] leading-[17px] text-gray-700">
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Из каких компонентов состоит контейнер?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Как компоненты взаимодействуют между собой?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Как компоненты взаимодействуют с внешними системами?</span>
      </li>
      <li class="flex gap-2">
        <span class="text-indigo-500 font-bold">•</span>
        <span>Как пользователи взаимодействуют с компонентами?</span>
      </li>
    </ul>
    <div class="mt-2.5 rounded-lg border border-gray-200 bg-gray-50 px-3 py-2 text-[12px] leading-[16px] text-gray-600">
      <strong class="text-gray-800">Нотация:</strong> компонент не имеет своего процесса развёртывания.
    </div>
  </div>

  <!-- ПРАВАЯ ЧАСТЬ: диаграмма компонентов -->
  <div class="flex flex-col items-center justify-center">
    <img src="/Level3_C4.webp" alt="Диаграмма компонентов C4 уровня 3: внутри контейнера API application выделены компоненты AuthController (авторизация юзера), RegistrationController (регистрация юзера) и Email component (отправка эмейлов); SPA вызывает API по json/https, компоненты обращаются к контейнеру Database и к внешней системе Email System" class="max-h-[326px] w-auto object-contain rounded shadow-md border border-gray-200 bg-white" />
    <div class="mt-2 text-[11px] leading-[15px] text-gray-500 text-center">
      <strong class="text-gray-700">Уровень 3:</strong> раскрыт контейнер <em>API application</em> — компоненты
      <em>AuthController</em>, <em>RegistrationController</em>, <em>Email component</em>; Database и Email System — снаружи.
    </div>
  </div>

</div>

<!-- Источник -->
<div class="text-[9px] text-gray-400 leading-tight italic text-center mt-2">
  Источник: Simon Brown. <em>The C4 Model: Visualizing Software Architecture</em> —
  <a href="https://c4model.com" class="underline hover:text-gray-600">c4model.com</a>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/124">← 2 уровень. Контейнеры</a>
  <a href="/lesson10">Занятие 10 →</a>
</div>

---
hide: false
layout: default
---

# Уровень 4. Диаграмма кода

<div class="grid grid-cols-2 gap-4 mt-2">

  <!-- ЛЕВАЯ ЧАСТЬ: текст -->
  <div>
    <p class="text-[13px] leading-[18px] text-gray-700">
      Диаграмма кода используется для <strong class="text-gray-900">низкоуровневой детализации</strong> системы. Это <em>необязательный</em> уровень детализации, и он часто доступен по запросу с помощью таких инструментов, как IDE. В идеале эта диаграмма была бы <strong class="text-gray-900">автоматически сгенерирована</strong> с использованием инструментария (например, IDE или UML modeling tool), и вам следует рассмотреть возможность отображения только тех атрибутов и методов, которые позволяют вам рассказать историю, которую вы хотите рассказать.
    </p>
    <div class="mt-3 rounded-lg border-2 border-indigo-200 bg-indigo-50 px-3 py-2 text-[12.5px] leading-[17px] text-gray-700">
      <strong class="text-indigo-900">Рекомендация c4model.com:</strong> на официальной странице модели C4
      рекомендовано использовать <strong class="text-gray-900">UML Class diagram / Entity relationship diagram</strong>
      или схожие нотации.
    </div>
    <div class="mt-3 rounded-lg border border-gray-200 bg-gray-50 px-3 py-2 text-[12px] leading-[16px] text-gray-600">
      <strong class="text-gray-800">Нотация:</strong> UML-классы и интерфейсы; композиция (закрашенный ромб),
      агрегация (пустой ромб), реализация (пунктир с треугольником) и зависимость (пунктирная стрелка).
    </div>
  </div>

  <!-- ПРАВАЯ ЧАСТЬ: диаграмма кода -->
  <div class="flex flex-col items-center justify-center">
    <img src="/Level4_C4.webp" alt="Диаграмма кода в нотации UML: классы Sensor, MeasureCount, TemperatureMeasure и ShowTemperature, интерфейс ITemperatureMeasure с методами setValue и getValue; показаны связи композиции, агрегации, реализации и зависимости" class="w-full max-h-[380px] object-contain rounded shadow-md border border-gray-200 bg-white" />
    <div class="mt-2 text-[11px] leading-[15px] text-gray-500 text-center">
      <strong class="text-gray-700">Уровень 4:</strong> нотация UML — <em>TemperatureMeasure</em> реализует интерфейс
      <em>ITemperatureMeasure</em> и агрегирует <em>Sensor</em> и <em>MeasureCount</em>.
    </div>
  </div>

</div>

<!-- Источник -->
<div class="text-[9px] text-gray-400 leading-tight italic text-center mt-2">
  Источник: Simon Brown. <em>The C4 Model: Visualizing Software Architecture</em> —
  <a href="https://c4model.com" class="underline hover:text-gray-600">c4model.com</a>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/125">← Уровень 3. Компоненты</a>
  <a href="/lesson10">Занятие 10 →</a>
</div>

---
hide: false
layout: default
---

# Ката: Сервис доставки еды

<p class="text-sm opacity-70 italic -mt-2">Учебный пример: спроектируйте систему с нуля за 30 минут, используя 4 актора и 2 архитектурных ограничения</p>

<!-- 1. Контекст -->
<div class="bg-blue-50 border-l-4 border-blue-500 rounded-r p-2 mb-2 flex items-start gap-2">
<span class="bg-blue-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">1</span>
<div>
<strong class="text-xs text-blue-900 uppercase tracking-wider">Контекст</strong>
<p class="text-xs text-slate-700 leading-snug mt-0.5">Компания хочет выйти на рынок с приложением по доставке еды из произвольного ресторана.</p>
</div>
</div>

<!-- 2. Функциональные требования -->
<div class="mb-2">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-emerald-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">2</span>
<strong class="text-xs text-emerald-900 uppercase tracking-wider">Функциональные требования</strong>
</div>

<div class="grid grid-cols-3 gap-2">

<div class="bg-white border border-emerald-200 rounded p-2">
<div class="text-xs font-bold text-emerald-800 mb-1">👤 Пользователь</div>
<ul class="text-[11px] text-slate-700 leading-snug space-y-0.5">
<li>— Создать заказ</li>
<li>— Посмотреть статус заказа</li>
<li>— Отменить заказ</li>
</ul>
</div>

<div class="bg-white border border-emerald-200 rounded p-2">
<div class="text-xs font-bold text-emerald-800 mb-1">🍳 Кухня</div>
<ul class="text-[11px] text-slate-700 leading-snug space-y-0.5">
<li>— Уведомить курьера о старте готовности</li>
<li>— Уведомить клиента о передаче курьеру</li>
</ul>
</div>

<div class="bg-white border border-emerald-200 rounded p-2">
<div class="text-xs font-bold text-emerald-800 mb-1">🛵 Курьер</div>
<ul class="text-[11px] text-slate-700 leading-snug space-y-0.5">
<li>— Забрать готовый заказ</li>
<li>— Доставить заказ до клиента</li>
</ul>
</div>

</div>
</div>

<!-- 3. Нефункциональные требования -->
<div>
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-amber-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">3</span>
<strong class="text-xs text-amber-900 uppercase tracking-wider">Нефункциональные требования</strong>
</div>

<div class="grid grid-cols-2 gap-2">

<div class="bg-amber-50 border border-amber-200 rounded p-2">
<div class="text-[11px] font-bold text-amber-800 mb-0.5">Согласованность данных</div>
<p class="text-[11px] text-slate-700 leading-snug">Согласованность данных во всех системах.</p>
</div>

<div class="bg-amber-50 border border-amber-200 rounded p-2">
<div class="text-[11px] font-bold text-amber-800 mb-0.5">Доступность</div>
<p class="text-[11px] text-slate-700 leading-snug">SLA 99.99% (four nines) — допускается простой не более ~53 мин/год.</p>
</div>

</div>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/title">← Титульный слайд</a>
  <a href="/128">Задание →</a>
</div>

---
hide: false
layout: default
---

# Сервис доставки еды. Задание

<p class="text-sm opacity-70 italic -mt-2">Домашнее задание: спроектируйте сервис доставки еды по кате с предыдущего слайда</p>

<div class="grid grid-cols-5 gap-3 mt-2">

<!-- ЛЕВАЯ КОЛОНКА -->
<div class="col-span-3 flex flex-col gap-2.5">

<!-- 1. Мета-модель и бизнес-цели -->
<div class="bg-white border border-blue-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-blue-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">1</span>
<strong class="text-sm text-blue-900 leading-tight">Мета-модель Системы и бизнес-цели</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-1">
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">•</span><span>Разработать мета-модель Системы и <strong class="text-slate-900">бизнес-цели</strong>, которые может преследовать организация при разработке Системы — по критериям <strong class="text-slate-900">SMART</strong>, <strong class="text-slate-900">min 3 шт.</strong></span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">•</span><span>Составить список стейкхолдеров и их интересов</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">•</span><span>Разработать контекстную диаграмму (<strong class="text-slate-900">L1</strong> по нотации C4)</span></li>
</ul>
</div>

<!-- 2. Компоненты и архитектурные решения -->
<div class="bg-white border border-emerald-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-emerald-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">2</span>
<strong class="text-sm text-emerald-900 leading-tight">Компоненты Системы и архитектурные решения</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-1">
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Подготовить описание основных компонентов Системы и архитектурных решений</span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Разработать диаграмму компонентов Системы (<strong class="text-slate-900">L2</strong> по нотации C4)</span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Описать способы интеграции между компонентами Системы: <strong class="text-slate-900">rpc / messaging</strong>, список программных интерфейсов, описание контрактов взаимодействия</span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Показать связь <strong class="text-slate-900">ФТ, НФТ</strong> и выбранных архитектурных решений</span></li>
</ul>
</div>

</div>

<!-- ПРАВАЯ КОЛОНКА -->
<div class="col-span-2 flex flex-col gap-2.5">

<!-- 3. Happy Path -->
<div class="bg-white border border-amber-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-amber-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">3</span>
<strong class="text-sm text-amber-900 leading-tight">Happy Path сценария</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-1">
<li class="flex gap-1.5"><span class="text-amber-500 font-bold shrink-0">•</span><span>Описать <strong class="text-slate-900">Happy Path</strong> одного из сценариев работы Системы</span></li>
<li class="flex gap-1.5"><span class="text-amber-500 font-bold shrink-0">•</span><span>Разработать <strong class="text-slate-900">Sequence</strong> диаграмму процесса</span></li>
</ul>
</div>

<!-- 4. Спецификация интерфейсов -->
<div class="bg-white border border-violet-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-violet-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">4</span>
<strong class="text-sm text-violet-900 leading-tight">Спецификация интерфейсов</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-1">
<li class="flex gap-1.5"><span class="text-violet-500 font-bold shrink-0">•</span><span>Для программных интерфейсов Системы разработать спецификацию в формате <strong class="text-slate-900">OpenAPI</strong> — <strong class="text-slate-900">min 3 шт.</strong></span></li>
</ul>
</div>

<!-- 5. Модель данных -->
<div class="bg-white border border-rose-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-rose-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">5</span>
<strong class="text-sm text-rose-900 leading-tight">Модель данных</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-1">
<li class="flex gap-1.5"><span class="text-rose-500 font-bold shrink-0">•</span><span>Разработать модель данных для выбранной Системы: <strong class="text-slate-900">Entity Relationship</strong> диаграмма</span></li>
</ul>
</div>

</div>

</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/127">← Ката: Сервис доставки еды</a>
  <a href="/129">Контекст →</a>
</div>

---
hide: false
layout: default
---

# Сервис доставки еды. Контекст

<p class="text-sm opacity-70 italic -mt-2">Уровень 1 (C4): границы Системы и её связи с внешним миром</p>

<div class="grid grid-cols-5 gap-4 mt-2">

<!-- ЛЕВАЯ ЧАСТЬ: текст -->
<div class="col-span-2 flex flex-col gap-2.5">

<!-- 1. Рассматриваемые подсистемы -->
<div class="bg-white border border-blue-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-blue-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">1</span>
<strong class="text-sm text-blue-900 leading-tight">Рассматриваемые подсистемы</strong>
</div>
<div class="flex flex-wrap gap-1.5">
<span class="bg-blue-50 border border-blue-200 text-blue-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Заказы</span>
<span class="bg-blue-50 border border-blue-200 text-blue-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Кухня</span>
<span class="bg-blue-50 border border-blue-200 text-blue-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Доставка</span>
<span class="bg-blue-50 border border-blue-200 text-blue-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Клиент (Профиль клиента)</span>
<span class="bg-blue-50 border border-blue-200 text-blue-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Платежи (платежный шлюз)</span>
</div>
</div>

<!-- 2. Вне scope, но в контексте -->
<div class="bg-white border border-slate-300 rounded-lg p-2.5">
<div class="flex items-start gap-2 mb-1.5">
<span class="bg-slate-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">2</span>
<strong class="text-sm text-slate-700 leading-tight">Не входят в scope задачи,<br>но необходимо учесть в контексте</strong>
</div>
<div class="flex flex-wrap gap-1.5">
<span class="bg-slate-100 border border-slate-300 text-slate-700 rounded-full px-2 py-0.5 text-[11px] font-medium">Авторизация</span>
<span class="bg-slate-100 border border-slate-300 text-slate-700 rounded-full px-2 py-0.5 text-[11px] font-medium">Нотификация</span>
</div>
</div>

<!-- 3. Внешние ИС -->
<div class="bg-white border border-violet-200 rounded-lg p-2.5">
<div class="flex items-center gap-2 mb-1.5">
<span class="bg-violet-500 text-white rounded-full w-6 h-6 flex items-center justify-center font-bold text-xs shrink-0">3</span>
<strong class="text-sm text-violet-900 leading-tight">Внешние ИС <span class="text-slate-500 font-normal">(не указаны на схеме)</span></strong>
</div>
<div class="flex flex-wrap gap-1.5">
<span class="bg-violet-50 border border-violet-200 text-violet-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Рассылка Email/SMS</span>
<span class="bg-violet-50 border border-violet-200 text-violet-900 rounded-full px-2 py-0.5 text-[11px] font-medium">Банковская платежная система</span>
</div>
</div>

</div>

<!-- ПРАВАЯ ЧАСТЬ: диаграмма контекста -->
<div class="col-span-3 flex flex-col items-center justify-center">
<img src="/FoodDelivery_Context.webp" alt="Диаграмма контекста C4 уровня 1 сервиса доставки еды: в центре подсистема «Заказы» с Order REST API, справа «Restaurant» с Restaurant REST API и поваром, «Delivery» с Delivery REST API и курьером, слева «User Profile», «Auth» и «Notification», снизу два блока «Payment»" class="w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
<div class="mt-2 text-[11px] leading-[15px] text-gray-500 text-center">
  <strong class="text-gray-700">Уровень 1:</strong> в центре — <em>Заказы</em>; <em>Кухня</em> и <em>Доставка</em> — смежные подсистемы,
  <em>Профиль клиента</em> и <em>Платежи</em> — обслуживают заказ.
</div>
</div>

</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/128">← Сервис доставки еды. Задание</a>
  <a href="/130">Контейнеры →</a>
</div>

---
hide: false
layout: default
---

# Сервис доставки еды. Контейнеры

<div class="flex justify-center mt-1">
<img src="/FoodDelivery_Containers.webp" alt="Диаграмма контейнеров C4 уровня 2 сервиса доставки еды: клиент обращается через API Gateway в Order System; Order System работает с Order DB (PostgreSQL Master и Slave) и с Payment gateway, а также обменивается сообщениями через очереди RabbitMQ с Restaurant System и Delivery System; Restaurant System хранит данные в Restaurant DB, Restaurant Cache и S3 Storage, Delivery System — в Delivery DB" class="max-h-[372px] w-auto max-w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
</div>

<div class="mt-1.5 text-[11px] leading-[15px] text-gray-500 text-center">
  <strong class="text-gray-700">Уровень 2 (C4):</strong> ядро — <em>Order System</em>; синхронные связи через API и контракты,
  асинхронные — через очереди RabbitMQ; данные разделены по доменам (Order DB, Restaurant DB, Delivery DB, Payment DB).
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/129">← Сервис доставки еды. Контекст</a>
  <a href="/131">Принципы →</a>
</div>

---
hide: false
layout: default
---

# Ключевые принципы организации приложения

<p class="text-sm opacity-70 italic -mt-2">Архитектурные решения, заложенные в контейнеры Системы</p>

<div class="grid grid-cols-2 gap-3 mt-2">

<!-- 1. Сервисная архитектура -->
<div class="bg-white border border-blue-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<span class="bg-blue-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">1</span>
<strong class="text-[13px] text-blue-900 leading-tight">Сервисная архитектура (service based)</strong>
</div>
<p class="text-xs text-slate-700 leading-snug mb-1">Синхронно-асинхронное взаимодействие между контейнерами.</p>
<ul class="text-xs text-slate-700 leading-snug space-y-0.5">
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">•</span><span>На каждый сервис своя база данных</span></li>
<li class="flex gap-1.5"><span class="text-blue-500 font-bold shrink-0">•</span><span>Обмен событиями между различными сервисами</span></li>
</ul>
</div>

<!-- 2. API Gateway -->
<div class="bg-white border border-indigo-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<span class="bg-indigo-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">2</span>
<strong class="text-[13px] text-indigo-900 leading-tight">Контейнер API Gateway</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-0.5">
<li class="flex gap-1.5"><span class="text-indigo-500 font-bold shrink-0">•</span><span>Авторизация/аутентификация пользователя</span></li>
<li class="flex gap-1.5"><span class="text-indigo-500 font-bold shrink-0">•</span><span>Балансировщик нагрузки (Load Balancer)</span></li>
<li class="flex gap-1.5"><span class="text-indigo-500 font-bold shrink-0">•</span><span>Предоставление API для различных каналов (Web, Mobile)</span></li>
<li class="flex gap-1.5"><span class="text-indigo-500 font-bold shrink-0">•</span><span>Контроль количества запросов (Rate Limiting)</span></li>
</ul>
</div>

<!-- 3. Кэш -->
<div class="bg-white border border-amber-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<span class="bg-amber-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">3</span>
<strong class="text-[13px] text-amber-900 leading-tight">Кэш — источник оперативных данных</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-0.5">
<li class="flex gap-1.5"><span class="text-amber-500 font-bold shrink-0">•</span><span>Уменьшение latency приложения. Данные по меню ресторана/-ов — слабоизменяемые данные: их можно кэшировать (для GET-запросов). Основная технология — noSQL БД <strong class="text-slate-900">Redis</strong>, хранящая данные в RAM в виде пары ключ-значение (key/value)<sup class="text-amber-700">*</sup></span></li>
</ul>
</div>

<!-- 4. Повышение доступности -->
<div class="bg-white border border-emerald-200 rounded-lg p-2">
<div class="flex items-center gap-2 mb-1">
<span class="bg-emerald-500 text-white rounded-full w-5 h-5 flex items-center justify-center font-bold text-xs shrink-0">4</span>
<strong class="text-[13px] text-emerald-900 leading-tight">Для повышения доступности</strong>
</div>
<ul class="text-xs text-slate-700 leading-snug space-y-0.5">
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Контейнеризация приложения: несколько реплик сервиса <strong class="text-slate-900">Order</strong> + балансировка</span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Master-slave репликация (разделение read/write запросов)</span></li>
<li class="flex gap-1.5"><span class="text-emerald-500 font-bold shrink-0">•</span><span>Настройка политики ретраев<sup class="text-emerald-700">**</sup> при обращении к сервису заказов</span></li>
</ul>
</div>

</div>

<!-- Примечания -->
<div class="mt-2 bg-amber-50 border border-amber-200 rounded-lg px-2.5 py-1.5">
<span class="text-[10.5px] text-slate-700 leading-snug">
<strong class="text-amber-800">Примечание 1</strong> — необходимо помнить про политику заполнения/инвалидации кэша.
<span class="mx-2 text-amber-400">|</span>
<strong class="text-amber-800">Примечание 2</strong> — Retry → необходимо обеспечить идемпотентность API.
</span>
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/130">← Сервис доставки еды. Контейнеры</a>
  <a href="/132">Модель данных →</a>
</div>

---
hide: false
layout: default
---

# Модель данных

<p class="text-sm opacity-70 italic -mt-2">ER-диаграммы по доменам: у каждого сервиса своя база данных</p>

<div class="flex gap-4 mt-2 items-start justify-center">

<img src="/Restaurant_DB.webp" alt="ER-диаграмма базы данных Restaurant: таблицы Restaurant (id, address, isWorking), Menu_Items (id, name, price, image_url, restaurant_id) и Tasks (id, order_id, menu_item, quantity, restaurant_id), связанные отношениями 1:n и 1:1" class="max-h-[350px] w-auto object-contain rounded shadow-md border border-gray-200 bg-white" />

<div class="flex flex-col gap-3">
<img src="/Order_DB.webp" alt="ER-диаграмма базы данных Order: таблицы Order (id, created_at, restaurant_id, courier_id, status) и Order_Items (id, order_id, restaurant_menu_item, quantity, price), а также перечисление статусов заказа NEW, WAITING_PAYMENT, IN_PROCESS, DELIVERING, FINISHED, CANCELLED" class="w-[386px] h-auto max-w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
<img src="/Delivery_DB.webp" alt="ER-диаграмма базы данных Delivery: таблицы Courier (id, phone, coordinates) и Task (id, courier_id, order_id, restaurant_id, action_type, action_hire), а также перечисление типов действий ACCEPTED, COMPLETED, DENIED" class="w-[386px] h-auto max-w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
</div>

</div>

<div class="mt-1.5 text-[11px] leading-[15px] text-gray-500 text-center">
  <strong class="text-gray-700">БД Restaurant</strong> — меню и задания ресторана; <strong class="text-gray-700">БД Order</strong> — заказ, его позиции и статусы;
  <strong class="text-gray-700">БД Delivery</strong> — курьеры и задания. Связи — по идентификаторам заказа, ресторана и курьера.
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/131">← Ключевые принципы организации приложения</a>
  <a href="/133">Happy Path →</a>
</div>

---
hide: false
layout: default
---

# Happy Path. Заказ еды из ресторана

<p class="text-sm opacity-70 italic -mt-2">Sequence-диаграмма в нотации UML 2: сплошная стрелка — синхронный вызов, открытая — асинхронное сообщение</p>

<div class="flex justify-center mt-1">
<img src="/FoodDelivery_Sequence.svg" alt="Sequence-диаграмма сценария заказа еды: клиент создаёт заказ через API Gateway в Order System, подтверждает заказ, Order System списывает средства через Payment Gateway и публикует задание OrderCreated в RabbitMQ, Restaurant System выполняет внутреннюю бизнес-логику и публикует задание DeliveryTask, Delivery System выполняет внутреннюю бизнес-логику, Restaurant System и Delivery System публикуют статус заказа в отдельные очереди для Order System" class="max-h-[372px] w-auto max-w-full object-contain rounded shadow-md border border-gray-200 bg-white" />
</div>

<div class="mt-1 text-[10.5px] leading-[14px] text-gray-500 text-center">
  Диаграмма построена в PlantUML. Исходник: <code class="font-mono">public/FoodDelivery_Sequence.puml</code>.
</div>

<div class="abs-b m-4 flex justify-between items-center text-sm opacity-70">
  <a href="/132">← Модель данных</a>
  <a href="/lesson12">Занятие 12 →</a>
</div>