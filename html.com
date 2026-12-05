<!DOCTYPE html>
<html lang="ru" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Алгоритмика — Международная школа программирования и цифровых навыков</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Шрифты Inter и JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                        mono: ['JetBrains Mono', 'monospace'],
                    },
                    colors: {
                        brand: {
                            purple: '#6D28D9',
                            violet: '#7C3AED',
                            blue: '#2563EB',
                            emerald: '#10B981',
                            amber: '#F59E0B',
                        }
                    }
                }
            }
        }
    </script>
    <style>
        body {
            background-color: #F8FAFC;
            color: #0F172A;
            overflow-x: hidden;
        }
        /* Стили для редактора кода */
        .code-editor {
            font-family: 'JetBrains Mono', monospace;
            line-height: 1.6;
            tab-size: 4;
            resize: none;
        }
        /* Анимация появления */
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(12px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-up {
            animation: fadeUp 0.35s ease-out forwards;
        }
        /* Кастомный скроллбар */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #F1F5F9;
        }
        ::-webkit-scrollbar-thumb {
            background: #CBD5E1;
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #94A3B8;
        }
    </style>
</head>
<body class="antialiased selection:bg-violet-500/20 selection:text-violet-900">

    <!-- Контейнер всплывающих уведомлений (вместо alert) -->
    <div id="toast-container" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2.5 pointer-events-none"></div>

    <!-- ШАПКА САЙТА (НАВИГАЦИЯ) -->
    <header class="sticky top-0 z-40 bg-white/90 backdrop-blur-md border-b border-slate-200/80 shadow-sm">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 sm:h-20 flex items-center justify-between gap-4">
            <!-- Логотип «Алгоритмика» -->
            <a href="#hero" class="flex items-center gap-3 group shrink-0">
                <div class="w-10 h-10 rounded-2xl bg-gradient-to-br from-violet-600 via-indigo-600 to-blue-600 flex items-center justify-center text-white shadow-lg shadow-violet-600/25 group-hover:scale-105 transition-transform">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                    </svg>
                </div>
                <div>
                    <span class="font-extrabold text-xl sm:text-2xl tracking-tight text-slate-900 block leading-none">Алгоритмика</span>
                    <span class="text-[11px] font-semibold text-violet-600 tracking-wide uppercase">Школа цифровых навыков</span>
                </div>
            </a>

            <!-- Навигационные ссылки (Десктоп) -->
            <nav class="hidden md:flex items-center gap-1.5 bg-slate-100 p-1.5 rounded-2xl">
                <a href="#courses" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-700 hover:text-violet-700 hover:bg-white transition-all">Курсы</a>
                <a href="#sandbox" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-700 hover:text-violet-700 hover:bg-white transition-all flex items-center gap-1.5">
                    <span>Интерактивный тренажёр</span>
                    <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
                </a>
                <a href="#cabinet" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-700 hover:text-violet-700 hover:bg-white transition-all">Личный кабинет</a>
            </nav>

            <!-- Виджет прогресса ученика в шапке -->
            <div class="flex items-center gap-2 sm:gap-3">
                <a href="#cabinet" class="flex items-center gap-2 sm:gap-3 bg-slate-50 hover:bg-violet-50 border border-slate-200 hover:border-violet-200 px-3 py-1.5 sm:px-4 sm:py-2 rounded-2xl transition-all">
                    <!-- Уровень и XP -->
                    <div class="flex items-center gap-1.5">
                        <span class="px-2 py-0.5 rounded-lg bg-violet-600 text-white text-xs font-bold" id="header-level">Ур. 1</span>
                        <span class="hidden sm:inline text-xs font-bold text-slate-700" id="header-xp">0 XP</span>
                    </div>
                    <div class="h-4 w-[1px] bg-slate-200"></div>
                    <!-- Астрокоины -->
                    <div class="flex items-center gap-1 text-amber-600 font-bold text-xs sm:text-sm" title="Астрокоины — виртуальная валюта за успехи!">
                        <span>🪙</span>
                        <span id="header-coins">50</span>
                    </div>
                </a>

                <!-- Кнопка мобильного меню -->
                <button id="mobile-menu-toggle" class="md:hidden p-2 rounded-xl bg-slate-100 text-slate-700 hover:bg-slate-200">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"/></svg>
                </button>
            </div>
        </div>

        <!-- Мобильное выпадающее меню -->
        <div id="mobile-nav" class="hidden md:hidden bg-white border-b border-slate-200 px-4 py-3 space-y-1.5">
            <a href="#courses" class="block px-4 py-2.5 rounded-xl font-semibold text-slate-700 hover:bg-violet-50 hover:text-violet-700">📚 Каталог курсов</a>
            <a href="#sandbox" class="block px-4 py-2.5 rounded-xl font-semibold text-slate-700 hover:bg-violet-50 hover:text-violet-700">💻 Интерактивный тренажёр</a>
            <a href="#cabinet" class="block px-4 py-2.5 rounded-xl font-semibold text-slate-700 hover:bg-violet-50 hover:text-violet-700">🚀 Личный кабинет / Прогресс</a>
        </div>
    </header>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-20 pb-24">

        <!-- 1. ГЛАВНЫЙ ЭКРАН (HERO) -->
        <section id="hero" class="pt-8 sm:pt-14">
            <div class="relative overflow-hidden rounded-3xl bg-gradient-to-br from-violet-700 via-indigo-700 to-blue-600 text-white p-6 sm:p-12 lg:p-16 shadow-2xl shadow-indigo-900/15">
                <!-- Декоративные круги на фоне -->
                <div class="absolute -top-24 -right-24 w-80 h-80 bg-white/10 rounded-full blur-2xl pointer-events-none"></div>
                <div class="absolute -bottom-24 -left-24 w-80 h-80 bg-emerald-400/20 rounded-full blur-2xl pointer-events-none"></div>

                <div class="relative z-10 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
                    <div class="lg:col-span-7 space-y-6">
                        <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/15 backdrop-blur-sm border border-white/20 text-xs sm:text-sm font-semibold">
                            <span>🚀</span>
                            <span>Для детей и подростков от 7 до 17 лет</span>
                        </div>
                        <h1 class="text-3xl sm:text-5xl lg:text-[52px] font-black tracking-tight leading-[1.12]">
                            Освой код, нейросети и компьютер <span class="text-emerald-300">на практике!</span>
                        </h1>
                        <p class="text-base sm:text-lg text-indigo-100 max-w-2xl leading-relaxed">
                            От первых шагов за компьютером и вёрстки собственных сайтов на HTML до программирования игр на Python и управления искусственным интеллектом. Учись играя, зарабатывай астрокоины и собирай достижения!
                        </p>
                        <div class="flex flex-wrap items-center gap-3 pt-2">
                            <a href="#courses" class="px-6 py-3.5 rounded-2xl bg-emerald-500 hover:bg-emerald-400 text-slate-950 font-bold text-sm sm:text-base transition-all shadow-lg shadow-emerald-950/20 flex items-center gap-2">
                                <span>Выбрать курс</span>
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M13 7l5 5m0 0l-5 5m5-5H6"/></svg>
                            </a>
                            <a href="#sandbox" class="px-6 py-3.5 rounded-2xl bg-white/15 hover:bg-white/25 backdrop-blur-sm border border-white/25 text-white font-bold text-sm sm:text-base transition-all">
                                Открыть тренажёр кода
                            </a>
                        </div>
                    </div>

                    <!-- Интерактивная карточка-превью справа -->
                    <div class="lg:col-span-5">
                        <div class="bg-slate-900/95 backdrop-blur-md border border-white/15 rounded-2xl p-5 shadow-2xl space-y-4">
                            <div class="flex items-center justify-between border-b border-slate-800 pb-3">
                                <div class="flex items-center gap-1.5">
                                    <span class="w-3 h-3 rounded-full bg-rose-500"></span>
                                    <span class="w-3 h-3 rounded-full bg-amber-400"></span>
                                    <span class="w-3 h-3 rounded-full bg-emerald-500"></span>
                                </div>
                                <span class="text-xs font-mono text-slate-400">hello_future.py</span>
                            </div>
                            <pre class="font-mono text-xs sm:text-sm text-slate-200 leading-relaxed overflow-x-auto"><code><span class="text-violet-400">name</span> = <span class="text-emerald-400">"Юный разработчик"</span>
<span class="text-violet-400">skills</span> = [<span class="text-emerald-400">"Python"</span>, <span class="text-emerald-400">"HTML/CSS"</span>, <span class="text-emerald-400">"Нейросети"</span>]

<span class="text-blue-400">for</span> skill <span class="text-blue-400">in</span> skills:
    <span class="text-amber-300">print</span>(<span class="text-emerald-400">"Изучаю:"</span>, skill)

<span class="text-slate-500"># Результат: +100 XP и новый уровень! 🚀</span></code></pre>
                            <div class="grid grid-cols-3 gap-2 pt-2">
                                <div class="bg-slate-800/80 rounded-xl p-2.5 text-center">
                                    <div class="text-lg font-extrabold text-emerald-400">5</div>
                                    <div class="text-[11px] text-slate-400">Курсов</div>
                                </div>
                                <div class="bg-slate-800/80 rounded-xl p-2.5 text-center">
                                    <div class="text-lg font-extrabold text-violet-400">4</div>
                                    <div class="text-[11px] text-slate-400">Тренажёра</div>
                                </div>
                                <div class="bg-slate-800/80 rounded-xl p-2.5 text-center">
                                    <div class="text-lg font-extrabold text-amber-400">100%</div>
                                    <div class="text-[11px] text-slate-400">Практики</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- 2. КАТАЛОГ КУРСОВ С ФИЛЬТРАЦИЕЙ -->
        <section id="courses" class="scroll-mt-24 space-y-8">
            <div class="flex flex-col lg:flex-row lg:items-end justify-between gap-4">
                <div>
                    <span class="inline-block px-3 py-1 rounded-full bg-violet-100 text-violet-700 text-xs font-bold uppercase tracking-wider mb-2">Программа обучения</span>
                    <h2 class="text-2xl sm:text-4xl font-extrabold text-slate-900">Выбери свой трек развития</h2>
                    <p class="text-slate-600 text-sm sm:text-base mt-1">Нажми на любой курс, чтобы изучить модули и пройти интерактивный мини-урок.</p>
                </div>

                <!-- Фильтр по возрасту / уровню -->
                <div class="flex items-center gap-2">
                    <label for="age-filter" class="text-xs font-bold text-slate-500 uppercase">Возраст / Уровень:</label>
                    <select id="age-filter" class="bg-white border border-slate-200 text-slate-800 text-sm font-semibold rounded-xl px-3.5 py-2 focus:outline-none focus:border-violet-500 shadow-sm">
                        <option value="all">Все возрасты (7–17 лет)</option>
                        <option value="7-10">7–10 лет (Начальный)</option>
                        <option value="10-14">10–14 лет (Базовый)</option>
                        <option value="12-17">12–17 лет (Продвинутый)</option>
                    </select>
                </div>
            </div>

            <!-- Вкладки категорий -->
            <div class="flex flex-wrap gap-2" id="category-filters">
                <button data-cat="all" class="cat-btn active px-4 py-2 rounded-xl text-sm font-bold bg-violet-600 text-white shadow-md shadow-violet-600/20 transition-all">Все курсы</button>
                <button data-cat="programming" class="cat-btn px-4 py-2 rounded-xl text-sm font-bold bg-white text-slate-700 border border-slate-200 hover:border-violet-300 transition-all">Программирование</button>
                <button data-cat="web" class="cat-btn px-4 py-2 rounded-xl text-sm font-bold bg-white text-slate-700 border border-slate-200 hover:border-violet-300 transition-all">Веб-разработка</button>
                <button data-cat="ai" class="cat-btn px-4 py-2 rounded-xl text-sm font-bold bg-white text-slate-700 border border-slate-200 hover:border-violet-300 transition-all">ИИ и Нейросети</button>
                <button data-cat="literacy" class="cat-btn px-4 py-2 rounded-xl text-sm font-bold bg-white text-slate-700 border border-slate-200 hover:border-violet-300 transition-all">Компьютерная грамотность</button>
            </div>

            <!-- Сетка карточек курсов -->
            <div id="courses-grid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <!-- Карточки рендерятся через JS -->
            </div>
        </section>

        <!-- 3. ВСТРОЕННЫЙ ИНТЕРАКТИВНЫЙ ТРЕНАЖЁР КОДА И НАВЫКОВ -->
        <section id="sandbox" class="scroll-mt-24 space-y-6">
            <div class="flex flex-col md:flex-row md:items-end justify-between gap-4">
                <div>
                    <span class="inline-block px-3 py-1 rounded-full bg-emerald-100 text-emerald-700 text-xs font-bold uppercase tracking-wider mb-2">Практика без установки программ</span>
                    <h2 class="text-2xl sm:text-4xl font-extrabold text-slate-900">Интерактивный тренажёр</h2>
                    <p class="text-slate-600 text-sm sm:text-base mt-1">Пиши код, верстай сайты, настраивай нейросети и собирай компьютер прямо в браузере!</p>
                </div>
            </div>

            <!-- Переключатель 4 режимов тренажёра -->
            <div class="grid grid-cols-2 lg:grid-cols-4 gap-2.5 bg-white p-2 rounded-2xl border border-slate-200 shadow-sm" id="sandbox-tabs">
                <button data-mode="python" class="sandbox-tab active flex items-center justify-center gap-2 px-4 py-3 rounded-xl font-bold text-sm bg-violet-600 text-white shadow-md transition-all">
                    <span>🐍</span>
                    <span>Python-тренажёр</span>
                </button>
                <button data-mode="html" class="sandbox-tab flex items-center justify-center gap-2 px-4 py-3 rounded-xl font-bold text-sm text-slate-700 hover:bg-slate-100 transition-all">
                    <span>🌐</span>
                    <span>HTML/CSS Студия</span>
                </button>
                <button data-mode="ai" class="sandbox-tab flex items-center justify-center gap-2 px-4 py-3 rounded-xl font-bold text-sm text-slate-700 hover:bg-slate-100 transition-all">
                    <span>🤖</span>
                    <span>Лаборатория ИИ</span>
                </button>
                <button data-mode="pc" class="sandbox-tab flex items-center justify-center gap-2 px-4 py-3 rounded-xl font-bold text-sm text-slate-700 hover:bg-slate-100 transition-all">
                    <span>🖥️</span>
                    <span>Знаток ПК</span>
                </button>
            </div>

            <!-- РАБОЧАЯ ОБЛАСТЬ ТРЕНАЖЁРА -->
            <div class="bg-white border border-slate-200 rounded-3xl shadow-xl overflow-hidden">

                <!-- РЕЖИМ 1: PYTHON-ТРЕНАЖЁР -->
                <div id="mode-python" class="sandbox-panel p-5 sm:p-8 space-y-6">
                    <!-- Выбор задачи Python -->
                    <div class="flex flex-col lg:flex-row lg:items-center justify-between gap-4 bg-violet-50 border border-violet-100 p-4 rounded-2xl">
                        <div class="space-y-1">
                            <div class="flex items-center gap-2">
                                <span class="px-2.5 py-0.5 rounded-lg bg-violet-600 text-white text-xs font-bold" id="py-task-badge">Задача 1 из 3</span>
                                <h3 class="font-extrabold text-slate-900 text-base sm:text-lg" id="py-task-title">Переменные и приветствие</h3>
                            </div>
                            <p class="text-sm text-slate-700" id="py-task-desc">Создай переменную <code class="bg-white px-1.5 py-0.5 rounded font-mono text-violet-700">hero</code> со своим именем и выведи её на экран с помощью <code class="bg-white px-1.5 py-0.5 rounded font-mono text-violet-700">print(hero)</code>.</p>
                        </div>
                        <div class="flex items-center gap-2 shrink-0">
                            <select id="py-task-select" class="bg-white border border-violet-200 text-slate-800 text-sm font-semibold rounded-xl px-3 py-2 focus:outline-none">
                                <option value="0">1. Переменные и print()</option>
                                <option value="1">2. Условия if / else</option>
                                <option value="2">3. Цикл for и range()</option>
                            </select>
                            <button id="py-hint-btn" class="px-3.5 py-2 rounded-xl bg-white hover:bg-violet-100 text-violet-700 border border-violet-200 text-sm font-bold transition-colors">
                                💡 Подсказка
                            </button>
                        </div>
                    </div>

                    <!-- Подсказка Python (скрыта по умолчанию) -->
                    <div id="py-hint-box" class="hidden bg-amber-50 border border-amber-200 text-amber-900 px-4 py-3 rounded-xl text-sm"></div>

                    <!-- Редактор и Консоль -->
                    <div class="grid grid-cols-1 lg:grid-cols-2 gap-5">
                        <!-- Редактор кода -->
                        <div class="flex flex-col rounded-2xl overflow-hidden border border-slate-800 bg-slate-900">
                            <div class="flex items-center justify-between px-4 py-2.5 bg-slate-950 border-b border-slate-800">
                                <span class="text-xs font-mono text-slate-400">main.py</span>
                                <div class="flex items-center gap-2">
                                    <button id="py-reset-btn" class="text-xs text-slate-400 hover:text-white px-2 py-1 rounded">Сбросить код</button>
                                    <button id="py-run-btn" class="px-4 py-1.5 rounded-xl bg-emerald-500 hover:bg-emerald-400 text-slate-950 font-bold text-xs sm:text-sm flex items-center gap-1.5 transition-all shadow-md">
                                        <span>▶ Запустить и проверить</span>
                                    </button>
                                </div>
                            </div>
                            <textarea id="py-code-input" rows="11" spellcheck="false" class="code-editor w-full bg-slate-900 text-emerald-300 p-4 text-sm focus:outline-none"></textarea>
                        </div>

                        <!-- Консоль вывода -->
                        <div class="flex flex-col rounded-2xl overflow-hidden border border-slate-800 bg-slate-950">
                            <div class="flex items-center justify-between px-4 py-2.5 bg-slate-900 border-b border-slate-800">
                                <span class="text-xs font-mono text-slate-400">Консоль вывода (Terminal)</span>
                                <span id="py-status-badge" class="text-xs font-semibold text-slate-500">Ожидание запуска...</span>
                            </div>
                            <div id="py-console-output" class="font-mono text-sm text-slate-200 p-4 flex-1 min-h-[220px] whitespace-pre-wrap overflow-y-auto">Нажми «Запустить и проверить», чтобы увидеть результат работы программы.</div>
                        </div>
                    </div>
                </div>

                <!-- РЕЖИМ 2: HTML/CSS LIVE-РЕДАКТОР -->
                <div id="mode-html" class="sandbox-panel hidden p-5 sm:p-8 space-y-6">
                    <!-- Панель заданий HTML/CSS -->
                    <div class="flex flex-col lg:flex-row lg:items-center justify-between gap-4 bg-blue-50 border border-blue-100 p-4 rounded-2xl">
                        <div class="space-y-1">
                            <div class="flex items-center gap-2">
                                <span class="px-2.5 py-0.5 rounded-lg bg-blue-600 text-white text-xs font-bold" id="html-task-badge">Задание 1 из 3</span>
                                <h3 class="font-extrabold text-slate-900 text-base sm:text-lg" id="html-task-title">Главный заголовок сайта</h3>
                            </div>
                            <p class="text-sm text-slate-700" id="html-task-desc">Добавь внутрь страницы тег <code class="bg-white px-1.5 py-0.5 rounded font-mono text-blue-700">&lt;h1&gt;...&lt;/h1&gt;</code> с любым названием твоей будущей игры или сайта.</p>
                        </div>
                        <div class="flex items-center gap-2 shrink-0">
                            <select id="html-task-select" class="bg-white border border-blue-200 text-slate-800 text-sm font-semibold rounded-xl px-3 py-2 focus:outline-none">
                                <option value="0">1. Создать заголовок &lt;h1&gt;</option>
                                <option value="1">2. Стилизовать кнопку &lt;button&gt;</option>
                                <option value="2">3. Собрать карточку профиля</option>
                            </select>
                            <button id="html-check-btn" class="px-4 py-2 rounded-xl bg-blue-600 hover:bg-blue-500 text-white text-sm font-bold transition-colors shadow-md">
                                ✓ Проверить задание
                            </button>
                        </div>
                    </div>

                    <!-- Редактор слева + Live Iframe справа -->
                    <div class="grid grid-cols-1 lg:grid-cols-2 gap-5">
                        <div class="flex flex-col rounded-2xl overflow-hidden border border-slate-800 bg-slate-900">
                            <div class="flex items-center justify-between px-4 py-2.5 bg-slate-950 border-b border-slate-800">
                                <span class="text-xs font-mono text-slate-400">index.html (HTML + CSS)</span>
                                <button id="html-reset-btn" class="text-xs text-slate-400 hover:text-white px-2 py-1 rounded">Сбросить шаблон</button>
                            </div>
                            <textarea id="html-code-input" rows="13" spellcheck="false" class="code-editor w-full bg-slate-900 text-sky-300 p-4 text-sm focus:outline-none"></textarea>
                        </div>

                        <div class="flex flex-col rounded-2xl overflow-hidden border border-slate-300 bg-white">
                            <div class="flex items-center justify-between px-4 py-2.5 bg-slate-100 border-b border-slate-200">
                                <div class="flex items-center gap-1.5">
                                    <span class="w-2.5 h-2.5 rounded-full bg-rose-400"></span>
                                    <span class="w-2.5 h-2.5 rounded-full bg-amber-400"></span>
                                    <span class="w-2.5 h-2.5 rounded-full bg-emerald-400"></span>
                                    <span class="text-xs font-medium text-slate-500 ml-2">Предпросмотр браузера (Live)</span>
                                </div>
                                <span class="text-[11px] font-semibold text-emerald-600">Обновляется мгновенно</span>
                            </div>
                            <iframe id="html-preview-frame" title="Предпросмотр HTML" class="w-full flex-1 min-h-[280px] bg-white"></iframe>
                        </div>
                    </div>
                </div>

                <!-- РЕЖИМ 3: ЛАБОРАТОРИЯ НЕЙРОСЕТЕЙ (PROMPT & AI STUDIO) -->
                <div id="mode-ai" class="sandbox-panel hidden p-5 sm:p-8 space-y-8">
                    <!-- Часть А: Конструктор промптов -->
                    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
                        <div class="lg:col-span-6 space-y-4">
                            <div class="flex items-center justify-between">
                                <h3 class="text-lg font-extrabold text-slate-900">1. Конструктор умного промпта</h3>
                                <span class="text-xs font-bold px-2.5 py-1 rounded-lg bg-violet-100 text-violet-700">Промпт-инжиниринг</span>
                            </div>
                            <p class="text-sm text-slate-600">Нейросеть отвечает намного точнее, если задать ей <b>Роль</b>, чёткую <b>Задачу</b>, <b>Контекст</b> и <b>Формат</b>.</p>

                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                                <div>
                                    <label class="block text-xs font-bold text-slate-600 mb-1">Роль ИИ</label>
                                    <select id="ai-role" class="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 text-sm font-medium">
                                        <option value="">(Не задана)</option>
                                        <option value="Ты опытный геймдизайнер и программист.">Геймдизайнер</option>
                                        <option value="Ты дружелюбный учитель физики для школьников.">Учитель физики</option>
                                        <option value="Ты капитан космического корабля из 3026 года.">Космический капитан</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-xs font-bold text-slate-600 mb-1">Формат ответа</label>
                                    <select id="ai-format" class="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 text-sm font-medium">
                                        <option value="">(Обычный текст)</option>
                                        <option value="Оформи ответ в виде списка из 3 пунктов с эмодзи.">Список из 3 пунктов</option>
                                        <option value="Объясни коротко в 2 предложениях простыми словами.">Коротко (2 предложения)</option>
                                    </select>
                                </div>
                            </div>

                            <div>
                                <label class="block text-xs font-bold text-slate-600 mb-1">Задача и контекст (можешь отредактировать вручную)</label>
                                <textarea id="ai-prompt-text" rows="3" class="w-full bg-slate-50 border border-slate-200 rounded-xl p-3 text-sm text-slate-800 focus:outline-none focus:border-violet-500" placeholder="Например: Придумай идею для игры на Python про космос...">Придумай идею для 2D-игры на Python про путешествие во времени.</textarea>
                            </div>

                            <!-- Слайдер температуры -->
                            <div class="bg-slate-50 border border-slate-200 rounded-xl p-3.5 space-y-1.5">
                                <div class="flex justify-between text-xs font-bold">
                                    <span class="text-slate-700">Температура (Креативность ИИ):</span>
                                    <span id="ai-temp-label" class="text-violet-600">0.5 — Сбалансированный</span>
                                </div>
                                <input type="range" id="ai-temp" min="0" max="10" value="5" class="w-full accent-violet-600">
                                <div class="flex justify-between text-[10px] text-slate-400">
                                    <span>0.0 (Строгая логика)</span>
                                    <span>1.0 (Максимум фантазии)</span>
                                </div>
                            </div>

                            <button id="ai-generate-btn" class="w-full py-3 rounded-xl bg-gradient-to-r from-violet-600 to-indigo-600 hover:from-violet-500 hover:to-indigo-500 text-white font-bold text-sm shadow-lg shadow-violet-600/20 transition-all">
                                ✨ Сгенерировать ответ нейросети
                            </button>
                        </div>

                        <!-- Окно ответа нейросети и оценка качества промпта -->
                        <div class="lg:col-span-6 flex flex-col justify-between bg-slate-900 text-white rounded-2xl p-5 border border-slate-800 space-y-4">
                            <div class="space-y-3">
                                <div class="flex items-center justify-between border-b border-slate-800 pb-3">
                                    <div class="flex items-center gap-2">
                                        <span class="w-2.5 h-2.5 rounded-full bg-emerald-400 animate-pulse"></span>
                                        <span class="font-bold text-sm">AlgoGPT-4 Simulator</span>
                                    </div>
                                    <div class="text-xs font-bold px-2.5 py-1 rounded-lg bg-slate-800 text-amber-400" id="ai-quality-score">
                                        Качество промпта: 40%
                                    </div>
                                </div>
                                <div id="ai-response-box" class="text-sm text-slate-200 leading-relaxed min-h-[160px] whitespace-pre-line">
                                    Настрой параметры промпта слева и нажми «Сгенерировать ответ нейросети», чтобы увидеть, как ИИ реагирует на твои инструкции!
                                </div>
                            </div>

                            <div class="bg-slate-950/80 border border-slate-800 rounded-xl p-3 text-xs text-slate-400" id="ai-feedback-tip">
                                💡 Совет: Добавь «Роль» и «Формат ответа», чтобы повысить качество промпта до 100% и получить бейдж «Повелитель нейросетей»!
                            </div>
                        </div>
                    </div>

                    <!-- Часть Б: Мини-квест «Обучи нейросеть распознавать паттерны» -->
                    <div class="border-t border-slate-200 pt-6">
                        <div class="bg-emerald-50/70 border border-emerald-200 rounded-2xl p-5 flex flex-col md:flex-row items-center justify-between gap-4">
                            <div class="space-y-1">
                                <div class="flex items-center gap-2">
                                    <span class="px-2.5 py-0.5 rounded-lg bg-emerald-600 text-white text-xs font-bold">Мини-квест ML</span>
                                    <h4 class="font-extrabold text-slate-900">Обучи классификатор спама и полезных писем</h4>
                                </div>
                                <p class="text-sm text-slate-700" id="ml-quest-text">Нейросеть учится на примерах (датасете). Определи, какое письмо является <b>СПАМОМ</b>, чтобы модель запомнила паттерн:</p>
                                <div class="mt-2 p-3 bg-white rounded-xl border border-emerald-200 font-medium text-sm text-slate-800" id="ml-sample-box">
                                    📩 Пример №1: «ПОЗДРАВЛЯЕМ! Вы выиграли 1 000 000 астрокоинов, срочно перейдите по ссылке!»
                                </div>
                            </div>
                            <div class="flex items-center gap-2 shrink-0" id="ml-buttons">
                                <button onclick="answerMLQuest(true)" class="px-4 py-2.5 rounded-xl bg-rose-600 hover:bg-rose-500 text-white font-bold text-sm transition-colors">Это СПАМ 🚫</button>
                                <button onclick="answerMLQuest(false)" class="px-4 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-white font-bold text-sm transition-colors">Полезное письмо ✅</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- РЕЖИМ 4: ТРЕНАЖЁР «ЗНАТОК ПК» -->
                <div id="mode-pc" class="sandbox-panel hidden p-5 sm:p-8 space-y-8">
                    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                        <!-- Сборка системного блока -->
                        <div class="lg:col-span-7 space-y-4">
                            <div>
                                <h3 class="text-lg font-extrabold text-slate-900">1. Интерактивная сборка системного блока</h3>
                                <p class="text-sm text-slate-600">Выбери правильный компонент из списка и установи его в подходящий слот материнской платы.</p>
                            </div>

                            <!-- Кнопки выбора комплектующих -->
                            <div class="flex flex-wrap gap-2" id="pc-parts-palette">
                                <button data-part="cpu" class="pc-part-btn px-3.5 py-2 rounded-xl bg-violet-100 text-violet-800 border-2 border-violet-300 font-bold text-xs sm:text-sm hover:bg-violet-200 transition-all">🧠 Процессор (CPU)</button>
                                <button data-part="ram" class="pc-part-btn px-3.5 py-2 rounded-xl bg-blue-100 text-blue-800 border-2 border-blue-300 font-bold text-xs sm:text-sm hover:bg-blue-200 transition-all">⚡ Оперативная память (RAM)</button>
                                <button data-part="gpu" class="pc-part-btn px-3.5 py-2 rounded-xl bg-emerald-100 text-emerald-800 border-2 border-emerald-300 font-bold text-xs sm:text-sm hover:bg-emerald-200 transition-all">🎮 Видеокарта (GPU)</button>
                                <button data-part="ssd" class="pc-part-btn px-3.5 py-2 rounded-xl bg-amber-100 text-amber-800 border-2 border-amber-300 font-bold text-xs sm:text-sm hover:bg-amber-200 transition-all">💾 SSD-накопитель</button>
                            </div>

                            <!-- Схема системного блока -->
                            <div class="bg-slate-900 rounded-2xl p-5 border-2 border-slate-700 text-white space-y-3">
                                <div class="flex items-center justify-between text-xs text-slate-400 border-b border-slate-800 pb-2">
                                    <span>МАТЕРИНСКАЯ ПЛАТА (ATX)</span>
                                    <span id="pc-build-status" class="text-amber-400 font-bold">Установлено: 0 / 4</span>
                                </div>

                                <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                                    <div onclick="installPCPart('cpu')" id="slot-cpu" class="pc-slot cursor-pointer p-4 rounded-xl border-2 border-dashed border-slate-600 hover:border-violet-400 bg-slate-800/60 transition-all">
                                        <div class="text-xs font-bold text-slate-400 uppercase">Сокет LGA1700</div>
                                        <div class="text-sm font-semibold text-slate-200 mt-1">Нажми, чтобы установить «мозг» ПК</div>
                                    </div>

                                    <div onclick="installPCPart('ram')" id="slot-ram" class="pc-slot cursor-pointer p-4 rounded-xl border-2 border-dashed border-slate-600 hover:border-blue-400 bg-slate-800/60 transition-all">
                                        <div class="text-xs font-bold text-slate-400 uppercase">Слоты DDR5</div>
                                        <div class="text-sm font-semibold text-slate-200 mt-1">Нажми, чтобы установить быструю память</div>
                                    </div>

                                    <div onclick="installPCPart('gpu')" id="slot-gpu" class="pc-slot cursor-pointer p-4 rounded-xl border-2 border-dashed border-slate-600 hover:border-emerald-400 bg-slate-800/60 transition-all">
                                        <div class="text-xs font-bold text-slate-400 uppercase">Слот PCI-Express x16</div>
                                        <div class="text-sm font-semibold text-slate-200 mt-1">Нажми, чтобы установить модуль для 3D-графики</div>
                                    </div>

                                    <div onclick="installPCPart('ssd')" id="slot-ssd" class="pc-slot cursor-pointer p-4 rounded-xl border-2 border-dashed border-slate-600 hover:border-amber-400 bg-slate-800/60 transition-all">
                                        <div class="text-xs font-bold text-slate-400 uppercase">Разъём M.2 NVMe</div>
                                        <div class="text-sm font-semibold text-slate-200 mt-1">Нажми, чтобы установить хранилище файлов</div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Викторина по горячим клавишам и кибербезопасности -->
                        <div class="lg:col-span-5 bg-slate-50 border border-slate-200 rounded-2xl p-5 space-y-4">
                            <div class="flex items-center justify-between">
                                <h3 class="text-lg font-extrabold text-slate-900">2. Блиц по кибербезопасности</h3>
                                <span class="text-xs font-bold px-2.5 py-1 rounded-lg bg-blue-100 text-blue-700" id="pc-quiz-counter">Вопрос 1/3</span>
                            </div>
                            <div id="pc-quiz-box" class="space-y-3">
                                <!-- Рендерится через JS -->
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </section>

        <!-- 4. ЛИЧНЫЙ КАБИНЕТ УЧЕНИКА И ГЕЙМИФИКАЦИЯ -->
        <section id="cabinet" class="scroll-mt-24 space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
                <div>
                    <span class="inline-block px-3 py-1 rounded-full bg-amber-100 text-amber-800 text-xs font-bold uppercase tracking-wider mb-2">Твоя космическая станция</span>
                    <h2 class="text-2xl sm:text-4xl font-extrabold text-slate-900">Личный кабинет и прогресс</h2>
                </div>
                <button id="reset-progress-btn" class="self-start sm:self-auto px-3.5 py-2 rounded-xl bg-white hover:bg-rose-50 text-slate-500 hover:text-rose-600 border border-slate-200 text-xs font-semibold transition-colors">
                    Сбросить весь прогресс
                </button>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
                <!-- Карточка профиля ученика -->
                <div class="lg:col-span-4 bg-white border border-slate-200 rounded-3xl p-6 shadow-sm space-y-6">
                    <div class="flex items-center gap-4">
                        <div class="w-16 h-16 rounded-2xl bg-gradient-to-tr from-violet-600 to-emerald-400 flex items-center justify-center text-3xl shadow-md">
                            🧑‍🚀
                        </div>
                        <div>
                            <h3 class="font-extrabold text-xl text-slate-900">Кадет Алгоритмики</h3>
                            <p class="text-sm font-semibold text-violet-600" id="profile-rank">Новичок цифрового мира</p>
                        </div>
                    </div>

                    <!-- Шкала уровня -->
                    <div class="space-y-2 bg-slate-50 p-4 rounded-2xl border border-slate-100">
                        <div class="flex justify-between text-xs font-bold">
                            <span class="text-slate-700" id="profile-level-label">Уровень 1</span>
                            <span class="text-violet-600" id="profile-xp-label">0 / 200 XP</span>
                        </div>
                        <div class="w-full h-3 bg-slate-200 rounded-full overflow-hidden">
                            <div id="profile-xp-bar" class="h-full bg-gradient-to-r from-violet-600 to-blue-500 rounded-full transition-all duration-500" style="width: 5%"></div>
                        </div>
                    </div>

                    <!-- Баланс астрокоинов и статистика -->
                    <div class="grid grid-cols-2 gap-3">
                        <div class="p-4 rounded-2xl bg-amber-50 border border-amber-100">
                            <div class="text-xs font-bold text-amber-800">Астрокоины</div>
                            <div class="text-2xl font-black text-amber-600 mt-1 flex items-center gap-1.5">
                                <span>🪙</span>
                                <span id="profile-coins">50</span>
                            </div>
                        </div>
                        <div class="p-4 rounded-2xl bg-emerald-50 border border-emerald-100">
                            <div class="text-xs font-bold text-emerald-800">Достижения</div>
                            <div class="text-2xl font-black text-emerald-600 mt-1" id="profile-badges-count">0 / 4</div>
                        </div>
                    </div>

                    <!-- Достижения (Бейджи) -->
                    <div class="space-y-3">
                        <h4 class="text-xs font-extrabold text-slate-400 uppercase tracking-wider">Твои бейджи</h4>
                        <div class="grid grid-cols-2 gap-2.5" id="badges-grid">
                            <!-- Рендерятся через JS -->
                        </div>
                    </div>
                </div>

                <!-- Прогресс по курсам -->
                <div class="lg:col-span-8 bg-white border border-slate-200 rounded-3xl p-6 shadow-sm space-y-5">
                    <div class="flex items-center justify-between">
                        <h3 class="font-extrabold text-xl text-slate-900">Прогресс по курсам</h3>
                        <span class="text-xs font-semibold text-slate-400">Сохраняется автоматически</span>
                    </div>
                    <div class="space-y-4" id="cabinet-courses-progress">
                        <!-- Прогресс-бары курсов рендерятся через JS -->
                    </div>
                </div>
            </div>
        </section>

    </main>

    <!-- МОДАЛЬНОЕ ОКНО ПРОГРАММЫ КУРСА И МИНИ-УРОКА -->
    <div id="course-modal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-950/60 backdrop-blur-sm p-4 overflow-y-auto">
        <div class="bg-white rounded-3xl max-w-2xl w-full shadow-2xl border border-slate-200 overflow-hidden my-8 animate-fade-up">
            <!-- Шапка модального окна -->
            <div id="modal-header-bg" class="p-6 sm:p-8 text-white bg-gradient-to-r from-violet-600 to-indigo-600 relative">
                <button id="close-modal-btn" class="absolute top-5 right-5 w-9 h-9 rounded-full bg-white/20 hover:bg-white/30 flex items-center justify-center text-white font-bold transition-colors">✕</button>
                <span id="modal-age-badge" class="inline-block px-3 py-1 rounded-full bg-white/20 text-xs font-bold mb-3">10–14 лет</span>
                <h3 id="modal-course-title" class="text-2xl sm:text-3xl font-black leading-tight">Название курса</h3>
                <p id="modal-course-subtitle" class="text-sm text-white/90 mt-2">Описание курса</p>
            </div>

            <!-- Тело модального окна -->
            <div class="p-6 sm:p-8 space-y-6 max-h-[75vh] overflow-y-auto">
                <!-- Программа модулей -->
                <div class="space-y-3">
                    <h4 class="text-sm font-extrabold text-slate-900 uppercase tracking-wider">Программа модулей курса</h4>
                    <div id="modal-modules-list" class="space-y-2">
                        <!-- Модули -->
                    </div>
                </div>

                <!-- Интерактивный мини-урок по выбранному курсу -->
                <div class="bg-slate-50 border border-slate-200 rounded-2xl p-5 space-y-4">
                    <div class="flex items-center justify-between">
                        <span class="px-2.5 py-1 rounded-lg bg-emerald-100 text-emerald-800 text-xs font-bold">⚡ Интерактивный мини-урок (+50 XP)</span>
                        <span class="text-xs font-semibold text-slate-400">Проверь себя прямо сейчас</span>
                    </div>
                    <p id="modal-lesson-theory" class="text-sm text-slate-700 leading-relaxed"></p>
                    <div class="space-y-2">
                        <div id="modal-lesson-question" class="font-bold text-sm text-slate-900"></div>
                        <div id="modal-lesson-options" class="grid grid-cols-1 gap-2"></div>
                    </div>
                    <div id="modal-lesson-feedback" class="hidden text-sm font-semibold p-3 rounded-xl"></div>
                </div>

                <!-- Кнопка перехода к практике в тренажёре -->
                <div class="flex flex-col sm:flex-row items-center justify-between gap-3 pt-2 border-t border-slate-100">
                    <span class="text-xs text-slate-500">Готов закрепить теорию на практике?</span>
                    <button id="modal-start-btn" class="w-full sm:w-auto px-6 py-3 rounded-2xl bg-violet-600 hover:bg-violet-500 text-white font-bold text-sm shadow-lg shadow-violet-600/20 transition-all">
                        Начать обучение в тренажёре →
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- ФУТЕР -->
    <footer class="bg-white border-t border-slate-200 py-10">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-4 text-sm text-slate-500">
            <div class="flex items-center gap-2.5">
                <div class="w-8 h-8 rounded-xl bg-violet-600 text-white flex items-center justify-center font-bold">⚡</div>
                <span class="font-extrabold text-slate-900">Алгоритмика</span>
                <span>— Образовательная платформа нового поколения</span>
            </div>
            <div>Python • HTML/CSS • Нейросети • Компьютерная грамотность</div>
        </div>
    </footer>

    <!-- JAVASCRIPT ЛОГИКА ПЛАТФОРМЫ -->
    <script>
        // ==========================================
        // 1. БАЗА ДАННЫХ КУРСОВ И БЕЙДЖЕЙ
        // ==========================================
        const COURSES_DATA = [
            {
                id: 'pc-literacy',
                title: 'Основы компьютера и цифровая грамотность',
                category: 'literacy',
                categoryLabel: 'Компьютерная грамотность',
                age: '7-10',
                ageLabel: '7–10 лет • Старт',
                icon: '🖥️',
                gradient: 'from-amber-500 to-orange-500',
                badgeColor: 'bg-amber-100 text-amber-800',
                sandboxMode: 'pc',
                description: 'Устройство системного блока, быстрая работа с файлами и облаком, горячие клавиши и правила кибербезопасности в интернете.',
                modules: [
                    'Модуль 1: Из чего состоит компьютер (процессор, память, видеокарта)',
                    'Модуль 2: Файловая система, папки и облачные хранилища',
                    'Модуль 3: Суперсила горячих клавиш (Ctrl+C, Ctrl+V, Alt+Tab)',
                    'Модуль 4: Кибербезопасность: надёжные пароли и защита от фишинга'
                ],
                miniLesson: {
                    theory: 'Оперативная память (ОЗУ / RAM) хранит данные программ, которые запущены прямо сейчас. Когда компьютер выключается, оперативная память очищается, а файлы остаются на SSD-диске.',
                    question: 'Какое устройство отвечает за долговременное хранение твоих игр, фото и документов даже после выключения ПК?',
                    options: ['Оперативная память (RAM)', 'SSD-накопитель', 'Видеокарта (GPU)'],
                    correct: 1
                }
            },
            {
                id: 'python-zero',
                title: 'Python: от нуля до создания игр и ботов',
                category: 'programming',
                categoryLabel: 'Программирование',
                age: '10-14',
                ageLabel: '10–14 лет • Хит',
                icon: '🐍',
                gradient: 'from-violet-600 to-indigo-600',
                badgeColor: 'bg-violet-100 text-violet-800',
                sandboxMode: 'python',
                description: 'Изучи один из самых популярных языков программирования в мире: переменные, условия, циклы, функции и создание собственных игр.',
                modules: [
                    'Модуль 1: Знакомство с Python, переменные и типы данных',
                    'Модуль 2: Условные операторы if / elif / else и логика выбора',
                    'Модуль 3: Циклы for и while — автоматизируем повторяющиеся действия',
                    'Модуль 4: Создание текстового квеста и чат-бота'
                ],
                miniLesson: {
                    theory: 'В Python команда print() выводит текст или числа на экран, а цикл for i in range(3): позволяет повторить блок кода ровно 3 раза без копирования строк.',
                    question: 'Что выведет на экран код: print(2 + 3 * 4)?',
                    options: ['20', '14', '24'],
                    correct: 1
                }
            },
            {
                id: 'web-dev',
                title: 'Веб-разработка: HTML, CSS и JavaScript',
                category: 'web',
                categoryLabel: 'Веб-разработка',
                age: '10-14',
                ageLabel: '10–14 лет • Практика',
                icon: '🌐',
                gradient: 'from-blue-600 to-cyan-500',
                badgeColor: 'bg-blue-100 text-blue-800',
                sandboxMode: 'html',
                description: 'Научись создавать красивые современные сайты с нуля: структура страниц на HTML, дизайн и анимации на CSS, интерактив на JS.',
                modules: [
                    'Модуль 1: Каркас веб-страницы, заголовки, списки и ссылки в HTML5',
                    'Модуль 2: Стилизация на CSS: цвета, шрифты, отступы и карточки',
                    'Модуль 3: Современная сетка Flexbox и адаптация под смартфоны',
                    'Модуль 4: Публикация собственного сайта-портфолио'
                ],
                miniLesson: {
                    theory: 'HTML отвечает за «скелет» сайта (теги <h1>, <p>, <button>), а CSS — за его внешний вид: цвет фона (background), скругление углов (border-radius) и размер шрифта.',
                    question: 'Какой HTML-тег используется для создания самого главного заголовка на странице?',
                    options: ['<title>', '<h1>', '<header>'],
                    correct: 1
                }
            },
            {
                id: 'ai-neural',
                title: 'Нейросети и Искусственный Интеллект',
                category: 'ai',
                categoryLabel: 'ИИ и Нейросети',
                age: '12-17',
                ageLabel: '12–17 лет • Тренд',
                icon: '🤖',
                gradient: 'from-emerald-500 to-teal-600',
                badgeColor: 'bg-emerald-100 text-emerald-800',
                sandboxMode: 'ai',
                description: 'Узнай, как устроены большие языковые модели (LLM), освой промпт-инжиниринг, генерацию изображений и базовые принципы машинного обучения.',
                modules: [
                    'Модуль 1: Как нейросети учатся на данных и находят паттерны',
                    'Модуль 2: Искусство промпт-инжиниринга: формула идеального запроса',
                    'Модуль 3: Генерация иллюстраций и дизайн-концептов с помощью ИИ',
                    'Модуль 4: Этика ИИ и создание собственного ИИ-ассистента'
                ],
                miniLesson: {
                    theory: 'Промпт — это текстовый запрос к нейросети. Чтобы получить точный результат, в промпте указывают Роль («Ты опытный программист»), Задачу и Формат ответа.',
                    question: 'За что отвечает параметр «Температура» (Temperature) в языковых нейросетях?',
                    options: ['За нагрев процессора видеокарты', 'За степень креативности и случайности ответов', 'За скорость интернета'],
                    correct: 1
                }
            },
            {
                id: 'algorithms-logic',
                title: 'Алгоритмы и логика',
                category: 'programming',
                categoryLabel: 'Программирование',
                age: '7-10',
                ageLabel: '7–10 лет • База',
                icon: '🧩',
                gradient: 'from-purple-600 to-pink-600',
                badgeColor: 'bg-purple-100 text-purple-800',
                sandboxMode: 'python',
                description: 'Развиваем алгоритмическое мышление: блок-схемы, ветвления, поиск закономерностей и решение олимпиадных задач на смекалку.',
                modules: [
                    'Модуль 1: Что такое алгоритм и как составлять блок-схемы',
                    'Модуль 2: Ветвления «Если — То — Иначе» в жизни и в коде',
                    'Модуль 3: Оптимизация: как найти путь в лабиринте за минимум шагов',
                    'Модуль 4: Логические шифры и командный турнир'
                ],
                miniLesson: {
                    theory: 'Алгоритм — это чёткая последовательность шагов, которая приводит к решению задачи. Даже рецепт приготовления бутерброда — это линейный алгоритм!',
                    question: 'Как называется алгоритм, в котором выбор следующего действия зависит от выполнения условия?',
                    options: ['Линейный алгоритм', 'Алгоритм с ветвлением', 'Бесконечный цикл'],
                    correct: 1
                }
            }
        ];

        const BADGES_DATA = [
            { id: 'py_master', title: 'Первый код на Python', desc: 'Реши задачу в Python-тренажёре', icon: '🐍' },
            { id: 'html_master', title: 'Мастер HTML', desc: 'Выполни задание в HTML/CSS Студии', icon: '🌐' },
            { id: 'ai_master', title: 'Повелитель нейросетей', desc: 'Создай промпт на 100% или пройди ML-квест', icon: '🤖' },
            { id: 'pc_master', title: 'Знаток железа', desc: 'Собери системный блок в тренажёре ПК', icon: '🖥️' }
        ];

        // ==========================================
        // 2. СОСТОЯНИЕ ПОЛЬЗОВАТЕЛЯ И LOCALSTORAGE
        // ==========================================
        const DEFAULT_STATE = {
            xp: 0,
            coins: 50,
            badges: [],
            courseProgress: {
                'pc-literacy': 10,
                'python-zero': 15,
                'web-dev': 10,
                'ai-neural': 5,
                'algorithms-logic': 10
            },
            completedTasks: []
        };

        let userState = loadState();

        function loadState() {
            try {
                const saved = localStorage.getItem('algoritmika_user_state_v1');
                if (saved) {
                    return { ...DEFAULT_STATE, ...JSON.parse(saved) };
                }
            } catch (e) {
                console.warn('Не удалось прочитать localStorage', e);
            }
            return JSON.parse(JSON.stringify(DEFAULT_STATE));
        }

        function saveState() {
            try {
                localStorage.setItem('algoritmika_user_state_v1', JSON.stringify(userState));
            } catch (e) {
                console.warn('Не удалось сохранить в localStorage', e);
            }
            updateGamificationUI();
        }

        function addReward({ xp = 0, coins = 0, badgeId = null, courseId = null, progressInc = 0, taskKey = null }) {
            // Если задание уже выполнялось ранее, даём небольшую награду за повтор, но не дублируем прогресс
            const alreadyDone = taskKey && userState.completedTasks.includes(taskKey);

            if (!alreadyDone) {
                if (taskKey) userState.completedTasks.push(taskKey);
                userState.xp += xp;
                userState.coins += coins;

                if (courseId && progressInc > 0) {
                    const current = userState.courseProgress[courseId] || 0;
                    userState.courseProgress[courseId] = Math.min(100, current + progressInc);
                }

                if (xp > 0 || coins > 0) {
                    showToast(`🎉 Награда: +${xp} XP и +${coins} 🪙 астрокоинов!`, 'success');
                }
            } else {
                showToast('Отлично! Задание выполнено повторно 👍', 'info');
            }

            if (badgeId && !userState.badges.includes(badgeId)) {
                userState.badges.push(badgeId);
                const badgeInfo = BADGES_DATA.find(b => b.id === badgeId);
                if (badgeInfo) {
                    setTimeout(() => {
                        showToast(`🏆 Новое достижение: «${badgeInfo.title}»!`, 'amber');
                    }, 500);
                }
            }

            saveState();
        }

        function updateGamificationUI() {
            const level = Math.floor(userState.xp / 200) + 1;
            const xpInLevel = userState.xp % 200;
            const xpPercent = Math.max(5, Math.round((xpInLevel / 200) * 100));

            const ranks = ['Новичок цифрового мира', 'Юный исследователь кода', 'Архитектор алгоритмов', 'Инженер будущего', 'Магистр Алгоритмики'];
            const rankName = ranks[Math.min(level - 1, ranks.length - 1)];

            // Шапка
            document.getElementById('header-level').textContent = `Ур. ${level}`;
            document.getElementById('header-xp').textContent = `${userState.xp} XP`;
            document.getElementById('header-coins').textContent = userState.coins;

            // Личный кабинет
            document.getElementById('profile-rank').textContent = rankName;
            document.getElementById('profile-level-label').textContent = `Уровень ${level}`;
            document.getElementById('profile-xp-label').textContent = `${xpInLevel} / 200 XP`;
            document.getElementById('profile-xp-bar').style.width = `${xpPercent}%`;
            document.getElementById('profile-coins').textContent = userState.coins;
            document.getElementById('profile-badges-count').textContent = `${userState.badges.length} / ${BADGES_DATA.length}`;

            // Бейджи
            const badgesGrid = document.getElementById('badges-grid');
            badgesGrid.innerHTML = BADGES_DATA.map(badge => {
                const unlocked = userState.badges.includes(badge.id);
                return `
                    <div class="p-3 rounded-2xl border ${unlocked ? 'bg-violet-50 border-violet-200' : 'bg-slate-50 border-slate-200 opacity-55'} transition-all">
                        <div class="text-2xl mb-1">${unlocked ? badge.icon : '🔒'}</div>
                        <div class="font-bold text-xs text-slate-900">${badge.title}</div>
                        <div class="text-[10px] text-slate-500 mt-0.5 leading-tight">${badge.desc}</div>
                    </div>
                `;
            }).join('');

            // Прогресс по курсам в кабинете
            const cabinetCourses = document.getElementById('cabinet-courses-progress');
            cabinetCourses.innerHTML = COURSES_DATA.map(course => {
                const pct = userState.courseProgress[course.id] || 0;
                return `
                    <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200/80 space-y-2.5">
                        <div class="flex flex-wrap items-center justify-between gap-2">
                            <div class="flex items-center gap-2.5">
                                <span class="text-xl">${course.icon}</span>
                                <div>
                                    <div class="font-bold text-sm text-slate-900">${course.title}</div>
                                    <div class="text-xs text-slate-500">${course.categoryLabel}</div>
                                </div>
                            </div>
                            <div class="flex items-center gap-3">
                                <span class="font-extrabold text-sm text-violet-700">${pct}%</span>
                                <button onclick="openCourseModal('${course.id}')" class="px-3 py-1.5 rounded-xl bg-white hover:bg-violet-50 text-violet-700 border border-slate-200 text-xs font-bold transition-colors">
                                    Продолжить
                                </button>
                            </div>
                        </div>
                        <div class="w-full h-2.5 bg-slate-200 rounded-full overflow-hidden">
                            <div class="h-full bg-gradient-to-r ${course.gradient} rounded-full transition-all duration-500" style="width: ${pct}%"></div>
                        </div>
                    </div>
                `;
            }).join('');

            // Обновляем карточки в каталоге
            renderCoursesCatalog();
        }

        // Уведомления Toast
        function showToast(message, type = 'info') {
            const container = document.getElementById('toast-container');
            const toast = document.createElement('div');
            const styles = {
                info: 'bg-slate-900 text-white border-blue-500',
                success: 'bg-slate-900 text-emerald-300 border-emerald-500',
                amber: 'bg-slate-900 text-amber-300 border-amber-400',
                error: 'bg-slate-900 text-rose-300 border-rose-500'
            };
            toast.className = `px-4 py-3 rounded-2xl border-l-4 shadow-2xl text-sm font-semibold transition-all duration-300 transform translate-y-3 opacity-0 ${styles[type] || styles.info}`;
            toast.textContent = message;
            container.appendChild(toast);

            requestAnimationFrame(() => toast.classList.remove('translate-y-3', 'opacity-0'));
            setTimeout(() => {
                toast.classList.add('opacity-0', 'translate-y-3');
                setTimeout(() => toast.remove(), 300);
            }, 3500);
        }

        // Мобильное меню
        document.getElementById('mobile-menu-toggle').addEventListener('click', () => {
            document.getElementById('mobile-nav').classList.toggle('hidden');
        });
        document.querySelectorAll('#mobile-nav a').forEach(a => {
            a.addEventListener('click', () => document.getElementById('mobile-nav').classList.add('hidden'));
        });

        // ==========================================
        // 3. КАТАЛОГ КУРСОВ И МОДАЛЬНОЕ ОКНО
        // ==========================================
        let selectedCategory = 'all';
        let selectedAge = 'all';

        function renderCoursesCatalog() {
            const grid = document.getElementById('courses-grid');
            const filtered = COURSES_DATA.filter(c => {
                const matchCat = selectedCategory === 'all' || c.category === selectedCategory;
                const matchAge = selectedAge === 'all' || c.age === selectedAge;
                return matchCat && matchAge;
            });

            if (filtered.length === 0) {
                grid.innerHTML = `
                    <div class="col-span-full text-center py-12 bg-white rounded-3xl border border-slate-200">
                        <div class="text-4xl mb-2">🔍</div>
                        <h3 class="font-bold text-lg text-slate-900">Курсы по выбранным фильтрам не найдены</h3>
                        <p class="text-sm text-slate-500 mt-1">Попробуй выбрать «Все возрасты» или другую категорию.</p>
                    </div>
                `;
                return;
            }

            grid.innerHTML = filtered.map(course => {
                const progress = userState.courseProgress[course.id] || 0;
                return `
                    <article onclick="openCourseModal('${course.id}')" class="group cursor-pointer bg-white rounded-3xl border border-slate-200 hover:border-violet-400 shadow-sm hover:shadow-xl transition-all duration-300 flex flex-col justify-between overflow-hidden hover:-translate-y-1">
                        <div>
                            <!-- Цветная шапка карточки -->
                            <div class="h-28 bg-gradient-to-r ${course.gradient} p-5 flex items-start justify-between relative overflow-hidden">
                                <span class="px-3 py-1 rounded-full bg-white/20 backdrop-blur-sm text-white text-xs font-bold">${course.ageLabel}</span>
                                <span class="text-4xl transform group-hover:scale-110 transition-transform">${course.icon}</span>
                            </div>

                            <!-- Контент карточки -->
                            <div class="p-6 space-y-3">
                                <span class="inline-block px-2.5 py-0.5 rounded-lg text-xs font-bold ${course.badgeColor}">${course.categoryLabel}</span>
                                <h3 class="text-xl font-extrabold text-slate-900 group-hover:text-violet-700 transition-colors leading-snug">${course.title}</h3>
                                <p class="text-sm text-slate-600 line-clamp-3 leading-relaxed">${course.description}</p>
                            </div>
                        </div>

                        <!-- Прогресс и кнопка -->
                        <div class="px-6 pb-6 pt-2 space-y-3">
                            <div class="space-y-1">
                                <div class="flex justify-between text-xs font-bold text-slate-500">
                                    <span>Твой прогресс</span>
                                    <span class="text-violet-700">${progress}%</span>
                                </div>
                                <div class="w-full h-2 bg-slate-100 rounded-full overflow-hidden">
                                    <div class="h-full bg-gradient-to-r ${course.gradient} rounded-full" style="width: ${progress}%"></div>
                                </div>
                            </div>

                            <div class="w-full py-2.5 rounded-xl bg-slate-100 group-hover:bg-violet-600 text-slate-800 group-hover:text-white font-bold text-sm text-center transition-colors">
                                Открыть программу и урок →
                            </div>
                        </div>
                    </article>
                `;
            }).join('');
        }

        // Обработчики фильтров каталога
        document.querySelectorAll('.cat-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                document.querySelectorAll('.cat-btn').forEach(b => {
                    b.classList.remove('active', 'bg-violet-600', 'text-white', 'shadow-md', 'shadow-violet-600/20');
                    b.classList.add('bg-white', 'text-slate-700', 'border', 'border-slate-200');
                });
                btn.classList.add('active', 'bg-violet-600', 'text-white', 'shadow-md', 'shadow-violet-600/20');
                btn.classList.remove('bg-white', 'text-slate-700', 'border', 'border-slate-200');
                selectedCategory = btn.dataset.cat;
                renderCoursesCatalog();
            });
        });

        document.getElementById('age-filter').addEventListener('change', (e) => {
            selectedAge = e.target.value;
            renderCoursesCatalog();
        });

        // Модальное окно курса
        const courseModal = document.getElementById('course-modal');
        let activeModalCourse = null;

        window.openCourseModal = function(courseId) {
            const course = COURSES_DATA.find(c => c.id === courseId);
            if (!course) return;
            activeModalCourse = course;

            document.getElementById('modal-header-bg').className = `p-6 sm:p-8 text-white bg-gradient-to-r ${course.gradient} relative`;
            document.getElementById('modal-age-badge').textContent = `${course.icon} ${course.ageLabel} • ${course.categoryLabel}`;
            document.getElementById('modal-course-title').textContent = course.title;
            document.getElementById('modal-course-subtitle').textContent = course.description;

            // Модули
            document.getElementById('modal-modules-list').innerHTML = course.modules.map(mod => `
                <div class="flex items-center gap-3 p-3 rounded-xl bg-slate-50 border border-slate-200/70 text-sm font-medium text-slate-800">
                    <span class="w-6 h-6 rounded-lg bg-violet-100 text-violet-700 flex items-center justify-center text-xs font-bold shrink-0">✓</span>
                    <span>${mod}</span>
                </div>
            `).join('');

            // Мини-урок
            document.getElementById('modal-lesson-theory').textContent = course.miniLesson.theory;
            document.getElementById('modal-lesson-question').textContent = `Вопрос: ${course.miniLesson.question}`;
            const feedbackEl = document.getElementById('modal-lesson-feedback');
            feedbackEl.classList.add('hidden');

            document.getElementById('modal-lesson-options').innerHTML = course.miniLesson.options.map((opt, idx) => `
                <button onclick="checkModalLesson(${idx})" class="modal-opt-btn text-left px-4 py-2.5 rounded-xl bg-white hover:bg-violet-50 border border-slate-200 text-sm font-semibold text-slate-800 transition-colors">
                    ${opt}
                </button>
            `).join('');

            // Кнопка перехода в тренажёр
            document.getElementById('modal-start-btn').onclick = () => {
                closeCourseModal();
                switchSandboxMode(course.sandboxMode);
                document.getElementById('sandbox').scrollIntoView({ behavior: 'smooth' });
            };

            courseModal.classList.remove('hidden');
            courseModal.classList.add('flex');
        };

        window.checkModalLesson = function(idx) {
            if (!activeModalCourse) return;
            const lesson = activeModalCourse.miniLesson;
            const feedbackEl = document.getElementById('modal-lesson-feedback');
            const buttons = document.querySelectorAll('.modal-opt-btn');

            buttons.forEach((b, i) => {
                b.disabled = true;
                if (i === lesson.correct) {
                    b.classList.add('bg-emerald-100', 'border-emerald-500', 'text-emerald-900');
                } else if (i === idx) {
                    b.classList.add('bg-rose-100', 'border-rose-500', 'text-rose-900');
                }
            });

            feedbackEl.classList.remove('hidden');
            if (idx === lesson.correct) {
                feedbackEl.className = 'text-sm font-bold p-3 rounded-xl bg-emerald-100 text-emerald-900';
                feedbackEl.textContent = '🎉 Правильно! Отличная работа!';
                addReward({
                    xp: 50,
                    coins: 25,
                    courseId: activeModalCourse.id,
                    progressInc: 25,
                    taskKey: `lesson_${activeModalCourse.id}`
                });
            } else {
                feedbackEl.className = 'text-sm font-bold p-3 rounded-xl bg-rose-100 text-rose-900';
                feedbackEl.textContent = `Почти! Правильный ответ: «${lesson.options[lesson.correct]}».`;
            }
        };

        function closeCourseModal() {
            courseModal.classList.add('hidden');
            courseModal.classList.remove('flex');
        }

        document.getElementById('close-modal-btn').addEventListener('click', closeCourseModal);
        courseModal.addEventListener('click', (e) => {
            if (e.target === courseModal) closeCourseModal();
        });

        // ==========================================
        // 4. ПЕРЕКЛЮЧЕНИЕ РЕЖИМОВ ТРЕНАЖЁРА
        // ==========================================
        function switchSandboxMode(mode) {
            document.querySelectorAll('.sandbox-tab').forEach(tab => {
                const isTarget = tab.dataset.mode === mode;
                if (isTarget) {
                    tab.classList.add('active', 'bg-violet-600', 'text-white', 'shadow-md');
                    tab.classList.remove('text-slate-700', 'hover:bg-slate-100');
                } else {
                    tab.classList.remove('active', 'bg-violet-600', 'text-white', 'shadow-md');
                    tab.classList.add('text-slate-700', 'hover:bg-slate-100');
                }
            });

            document.querySelectorAll('.sandbox-panel').forEach(panel => {
                panel.classList.add('hidden');
            });
            document.getElementById(`mode-${mode}`).classList.remove('hidden');
        }

        document.querySelectorAll('.sandbox-tab').forEach(tab => {
            tab.addEventListener('click', () => switchSandboxMode(tab.dataset.mode));
        });

        // ==========================================
        // 5. РЕЖИМ 1: PYTHON-ТРЕНАЖЁР И СИМУЛЯТОР
        // ==========================================
        const PYTHON_TASKS = [
            {
                badge: 'Задача 1 из 3',
                title: 'Переменные и приветствие',
                desc: 'Создай переменную hero со своим именем (в кавычках) и выведи её на экран с помощью команды print(hero).',
                hint: 'Например:\nhero = "Алиса"\nprint("Привет,", hero)',
                starter: '# Напиши свой код ниже:\nhero = ""\nprint(hero)',
                check: (code, outputLines) => {
                    const hasVar = /hero\s*=\s*["'].+["']/.test(code);
                    const hasOutput = outputLines.length > 0 && outputLines.join(' ').trim().length > 0;
                    if (!hasVar) return { ok: false, msg: 'Присвой переменной hero непустое имя в кавычках, например: hero = "Макс"' };
                    if (!hasOutput) return { ok: false, msg: 'Выведи значение переменной через print(hero)' };
                    return { ok: true, msg: 'Супер! Переменная создана и выведена в консоль!' };
                }
            },
            {
                badge: 'Задача 2 из 3',
                title: 'Условия if / else (Проверка доступа)',
                desc: 'Задана переменная level = 12. Напиши условие: если level >= 10, выведи "Доступ открыт", иначе выведи "Нужен 10 уровень".',
                hint: 'Не забудь двоеточие и 4 пробела отступа:\nif level >= 10:\n    print("Доступ открыт")\nelse:\n    print("Нужен 10 уровень")',
                starter: 'level = 12\n\n# Напиши проверку if / else ниже:\n',
                check: (code, outputLines) => {
                    const hasIf = /if\s+level\s*>=?\s*10\s*:/.test(code);
                    const out = outputLines.join(' ');
                    if (!hasIf) return { ok: false, msg: 'Используй конструкцию if level >= 10:' };
                    if (!out.includes('Доступ открыт')) return { ok: false, msg: 'Программа должна вывести фразу: Доступ открыт' };
                    return { ok: true, msg: 'Отлично! Ты освоил условный оператор if / else!' };
                }
            },
            {
                badge: 'Задача 3 из 3',
                title: 'Цикл for и функция range()',
                desc: 'Используй цикл for i in range(5): чтобы вывести числа от 0 до 4 (или 5 сообщений) на экран.',
                hint: 'Пример цикла на 5 повторений:\nfor i in range(5):\n    print("Шаг:", i)',
                starter: '# Запусти цикл на 5 шагов:\nfor i in range(5):\n    ',
                check: (code, outputLines) => {
                    const hasFor = /for\s+\w+\s+in\s+range\(\s*5\s*\)\s*:/.test(code);
                    if (!hasFor) return { ok: false, msg: 'Используй цикл: for i in range(5):' };
                    if (outputLines.length < 5) return { ok: false, msg: `Цикл должен вывести 5 строк, а сейчас выведено: ${outputLines.length}` };
                    return { ok: true, msg: 'Браво! Цикл for отработал все 5 итераций!' };
                }
            }
        ];

        let currentPyTaskIdx = 0;

        function loadPythonTask(idx) {
            currentPyTaskIdx = idx;
            const task = PYTHON_TASKS[idx];
            document.getElementById('py-task-badge').textContent = task.badge;
            document.getElementById('py-task-title').textContent = task.title;
            document.getElementById('py-task-desc').textContent = task.desc;
            document.getElementById('py-code-input').value = task.starter;
            document.getElementById('py-hint-box').classList.add('hidden');
            document.getElementById('py-console-output').textContent = 'Нажми «Запустить и проверить», чтобы увидеть результат.';
            document.getElementById('py-status-badge').textContent = 'Ожидание запуска...';
            document.getElementById('py-status-badge').className = 'text-xs font-semibold text-slate-500';
        }

        document.getElementById('py-task-select').addEventListener('change', (e) => loadPythonTask(parseInt(e.target.value)));
        document.getElementById('py-reset-btn').addEventListener('click', () => loadPythonTask(currentPyTaskIdx));
        document.getElementById('py-hint-btn').addEventListener('click', () => {
            const box = document.getElementById('py-hint-box');
            box.textContent = PYTHON_TASKS[currentPyTaskIdx].hint;
            box.classList.toggle('hidden');
        });

        // Безопасный учебный интерпретатор базового подмножества Python
        function executeMiniPython(code) {
            const lines = code.split('\n');
            const env = {};
            const output = [];

            function evalExpr(expr) {
                expr = expr.trim();
                // Строковые литералы
                if ((expr.startsWith('"') && expr.endsWith('"')) || (expr.startsWith("'") && expr.endsWith("'"))) {
                    return expr.slice(1, -1);
                }
                // Числа
                if (!isNaN(Number(expr)) && expr !== '') {
                    return Number(expr);
                }
                // Переменная из окружения
                if (Object.prototype.hasOwnProperty.call(env, expr)) {
                    return env[expr];
                }
                // Простые арифметические выражения с переменными
                const replaced = expr.replace(/\b[a-zA-Z_]\w*\b/g, (match) => {
                    if (Object.prototype.hasOwnProperty.call(env, match)) {
                        const val = env[match];
                        return typeof val === 'string' ? JSON.stringify(val) : val;
                    }
                    return match;
                });
                try {
                    // Разрешаем только безопасные операции (+, -, *, /, %, числа, строки)
                    if (/^[0-9+\-*/%().\s"']+$/.test(replaced)) {
                        return Function(`"use strict"; return (${replaced});`)();
                    }
                } catch (e) {
                    throw new Error(`Ошибка вычисления выражения: ${expr}`);
                }
                throw new Error(`Неизвестная переменная или синтаксис: ${expr}`);
            }

            function evalCondition(cond) {
                const match = cond.match(/^(.+?)\s*(==|!=|>=|<=|>|<)\s*(.+)$/);
                if (!match) throw new Error(`Неверное условие: ${cond}`);
                const left = evalExpr(match[1]);
                const op = match[2];
                const right = evalExpr(match[3]);
                switch (op) {
                    case '==': return left == right;
                    case '!=': return left != right;
                    case '>=': return left >= right;
                    case '<=': return left <= right;
                    case '>': return left > right;
                    case '<': return left < right;
                }
                return false;
            }

            function runStatement(stmt) {
                stmt = stmt.trim();
                if (!stmt || stmt.startsWith('#')) return;

                // print(...)
                const printMatch = stmt.match(/^print\((.*)\)$/);
                if (printMatch) {
                    const argsRaw = printMatch[1].trim();
                    if (!argsRaw) {
                        output.push('');
                        return;
                    }
                    // Разбиение аргументов по запятой вне кавычек
                    const args = argsRaw.match(/(".*?"|'.*?'|[^,]+)/g) || [];
                    const evaluated = args.map(a => evalExpr(a));
                    output.push(evaluated.join(' '));
                    return;
                }

                // Присваивание переменной: x = ...
                const assignMatch = stmt.match(/^([a-zA-Z_]\w*)\s*=\s*(.+)$/);
                if (assignMatch) {
                    const varName = assignMatch[1];
                    env[varName] = evalExpr(assignMatch[2]);
                    return;
                }

                throw new Error(`Неподдерживаемая команда: ${stmt}`);
            }

            let i = 0;
            while (i < lines.length) {
                const rawLine = lines[i];
                const trimmed = rawLine.trim();

                if (!trimmed || trimmed.startsWith('#')) {
                    i++;
                    continue;
                }

                // Цикл for var in range(N):
                const forMatch = trimmed.match(/^for\s+([a-zA-Z_]\w*)\s+in\s+range\(\s*(.+?)\s*\)\s*:$/);
                if (forMatch) {
                    const loopVar = forMatch[1];
                    const count = Number(evalExpr(forMatch[2]));
                    if (isNaN(count) || count < 0 || count > 100) {
                        throw new Error('range() должен принимать число от 0 до 100');
                    }
                    const body = [];
                    i++;
                    while (i < lines.length && (lines[i].startsWith('    ') || lines[i].startsWith('\t') || lines[i].trim() === '')) {
                        if (lines[i].trim() !== '') body.push(lines[i].trim());
                        i++;
                    }
                    if (body.length === 0) throw new Error('Пустое тело цикла for (нужен отступ 4 пробела)');
                    for (let k = 0; k < count; k++) {
                        env[loopVar] = k;
                        for (const bStmt of body) runStatement(bStmt);
                    }
                    continue;
                }

                // Условие if ... :
                const ifMatch = trimmed.match(/^if\s+(.+?)\s*:$/);
                if (ifMatch) {
                    const condResult = evalCondition(ifMatch[1]);
                    const ifBody = [];
                    const elseBody = [];
                    i++;
                    while (i < lines.length && (lines[i].startsWith('    ') || lines[i].startsWith('\t') || lines[i].trim() === '')) {
                        if (lines[i].trim() !== '') ifBody.push(lines[i].trim());
                        i++;
                    }
                    if (i < lines.length && lines[i].trim() === 'else:') {
                        i++;
                        while (i < lines.length && (lines[i].startsWith('    ') || lines[i].startsWith('\t') || lines[i].trim() === '')) {
                            if (lines[i].trim() !== '') elseBody.push(lines[i].trim());
                            i++;
                        }
                    }
                    const branch = condResult ? ifBody : elseBody;
                    for (const bStmt of branch) runStatement(bStmt);
                    continue;
                }

                runStatement(trimmed);
                i++;
            }

            return output;
        }

        document.getElementById('py-run-btn').addEventListener('click', () => {
            const code = document.getElementById('py-code-input').value;
            const consoleEl = document.getElementById('py-console-output');
            const statusEl = document.getElementById('py-status-badge');

            try {
                const outputLines = executeMiniPython(code);
                consoleEl.textContent = outputLines.length > 0 ? outputLines.join('\n') : '(Программа выполнилась без вывода в консоль)';
                consoleEl.className = 'font-mono text-sm text-emerald-300 p-4 flex-1 min-h-[220px] whitespace-pre-wrap overflow-y-auto';

                const task = PYTHON_TASKS[currentPyTaskIdx];
                const result = task.check(code, outputLines);
                if (result.ok) {
                    statusEl.textContent = '✓ Задача решена!';
                    statusEl.className = 'text-xs font-bold text-emerald-400';
                    addReward({
                        xp: 70,
                        coins: 30,
                        badgeId: 'py_master',
                        courseId: 'python-zero',
                        progressInc: 25,
                        taskKey: `py_task_${currentPyTaskIdx}`
                    });
                } else {
                    statusEl.textContent = '⚠ Требуется доработка';
                    statusEl.className = 'text-xs font-bold text-amber-400';
                    showToast(result.msg, 'amber');
                }
            } catch (err) {
                consoleEl.textContent = `❌ Ошибка Python:\n${err.message}`;
                consoleEl.className = 'font-mono text-sm text-rose-400 p-4 flex-1 min-h-[220px] whitespace-pre-wrap overflow-y-auto';
                statusEl.textContent = 'Ошибка в коде';
                statusEl.className = 'text-xs font-bold text-rose-400';
            }
        });

        // ==========================================
        // 6. РЕЖИМ 2: HTML/CSS LIVE-РЕДАКТОР
        // ==========================================
        const HTML_TASKS = [
            {
                badge: 'Задание 1 из 3',
                title: 'Главный заголовок сайта',
                desc: 'Добавь внутрь страницы тег <h1>...</h1> с названием твоей будущей игры или сайта.',
                starter: `<style>\n  body { font-family: sans-serif; padding: 20px; background: #f8fafc; }\n  h1 { color: #6d28d9; }\n</style>\n\n<!-- Напиши заголовок h1 ниже: -->\n<p>Добро пожаловать на мой первый сайт!</p>`,
                check: (code) => {
                    const ok = /<h1[^>]*>.*?<\/h1>/is.test(code);
                    return ok
                        ? { ok: true, msg: 'Отлично! Заголовок <h1> отображается на странице!' }
                        : { ok: false, msg: 'Добавь открывающий и закрывающий тег <h1>Твой заголовок</h1>' };
                }
            },
            {
                badge: 'Задание 2 из 3',
                title: 'Стилизовать кнопку <button>',
                desc: 'Создай кнопку <button>Играть</button> и задай ей цвет фона (background) в теге <style>.',
                starter: `<style>\n  body { font-family: sans-serif; padding: 24px; }\n  button {\n    /* Добавь background и color */\n    padding: 12px 24px;\n    border-radius: 12px;\n    border: none;\n    font-weight: bold;\n  }\n</style>\n\n<button>Начать игру</button>`,
                check: (code) => {
                    const hasBtn = /<button[^>]*>.*?<\/button>/is.test(code);
                    const hasBg = /background(-color)?\s*:/i.test(code);
                    if (!hasBtn) return { ok: false, msg: 'Добавь тег <button>...</button>' };
                    if (!hasBg) return { ok: false, msg: 'Добавь CSS-свойство background: #6d28d9; внутри стиля button { ... }' };
                    return { ok: true, msg: 'Супер! Кнопка выглядит стильно!' };
                }
            },
            {
                badge: 'Задание 3 из 3',
                title: 'Собрать карточку профиля',
                desc: 'Создай карточку <div class="card"> с заголовком <h2> и описанием <p>.',
                starter: `<style>\n  body { font-family: sans-serif; background: #eef2ff; padding: 20px; }\n  .card {\n    background: white;\n    padding: 20px;\n    border-radius: 16px;\n    box-shadow: 0 4px 12px rgba(0,0,0,0.1);\n  }\n</style>\n\n<div class="card">\n  <!-- Добавь <h2>Имя</h2> и <p>О себе</p> -->\n</div>`,
                check: (code) => {
                    const hasCard = /class=["'].*card.*["']/i.test(code);
                    const hasH2 = /<h2[^>]*>.*?<\/h2>/is.test(code);
                    const hasP = /<p[^>]*>.*?<\/p>/is.test(code);
                    if (!hasCard || !hasH2 || !hasP) {
                        return { ok: false, msg: 'Внутри <div class="card"> должны быть теги <h2> и <p>.' };
                    }
                    return { ok: true, msg: 'Браво! Карточка профиля готова!' };
                }
            }
        ];

        let currentHtmlTaskIdx = 0;
        const htmlInput = document.getElementById('html-code-input');
        const htmlFrame = document.getElementById('html-preview-frame');

        function updateHtmlPreview() {
            htmlFrame.srcdoc = htmlInput.value;
        }

        function loadHtmlTask(idx) {
            currentHtmlTaskIdx = idx;
            const task = HTML_TASKS[idx];
            document.getElementById('html-task-badge').textContent = task.badge;
            document.getElementById('html-task-title').textContent = task.title;
            document.getElementById('html-task-desc').textContent = task.desc;
            htmlInput.value = task.starter;
            updateHtmlPreview();
        }

        htmlInput.addEventListener('input', updateHtmlPreview);
        document.getElementById('html-task-select').addEventListener('change', (e) => loadHtmlTask(parseInt(e.target.value)));
        document.getElementById('html-reset-btn').addEventListener('click', () => loadHtmlTask(currentHtmlTaskIdx));

        document.getElementById('html-check-btn').addEventListener('click', () => {
            const res = HTML_TASKS[currentHtmlTaskIdx].check(htmlInput.value);
            if (res.ok) {
                addReward({
                    xp: 70,
                    coins: 30,
                    badgeId: 'html_master',
                    courseId: 'web-dev',
                    progressInc: 25,
                    taskKey: `html_task_${currentHtmlTaskIdx}`
                });
            } else {
                showToast(res.msg, 'amber');
            }
        });

        // ==========================================
        // 7. РЕЖИМ 3: ЛАБОРАТОРИЯ НЕЙРОСЕТЕЙ
        // ==========================================
        const aiTempInput = document.getElementById('ai-temp');
        const aiTempLabel = document.getElementById('ai-temp-label');

        aiTempInput.addEventListener('input', () => {
            const val = (parseInt(aiTempInput.value) / 10).toFixed(1);
            let label = 'Сбалансированный';
            if (val <= 0.2) label = 'Строгая логика';
            else if (val >= 0.8) label = 'Максимум фантазии';
            aiTempLabel.textContent = `${val} — ${label}`;
        });

        document.getElementById('ai-generate-btn').addEventListener('click', () => {
            const role = document.getElementById('ai-role').value;
            const format = document.getElementById('ai-format').value;
            const taskText = document.getElementById('ai-prompt-text').value.trim();
            const temp = parseInt(aiTempInput.value) / 10;

            if (!taskText) {
                showToast('Напиши задачу для нейросети!', 'amber');
                return;
            }

            // Расчёт качества промпта
            let score = 40;
            if (role) score += 30;
            if (format) score += 30;

            document.getElementById('ai-quality-score').textContent = `Качество промпта: ${score}%`;

            const responseBox = document.getElementById('ai-response-box');
            responseBox.textContent = '⏳ Нейросеть анализирует токены и генерирует ответ...';

            setTimeout(() => {
                let intro = role ? `[Роль активирована: ${role}]\n\n` : '[Роль не задана — отвечаю в общем стиле]\n\n';
                let body = '';

                if (temp >= 0.8) {
                    body = `🚀 Супер-креативная идея по запросу «${taskText}»:\n• Главный герой — кибер-кот, путешествующий через чёрные дыры на скейтборде!\n• Игрок пишет мини-команды на Python, чтобы чинить временные порталы.\n• Финальный босс — ИИ-тостер из будущего!`;
                } else if (temp <= 0.2) {
                    body = `📐 Структурированный план по запросу «${taskText}»:\n1. Игровой цикл: инициализация экрана, обработка нажатий клавиш, обновление координат.\n2. Механика: сбор артефактов на время с подсчётом очков в переменной score.\n3. Технологии: Python 3 и библиотека Pygame.`;
                } else {
                    body = `💡 Сбалансированное решение по запросу «${taskText}»:\n1. Концепция: аркада с уровнями из разных эпох (Динозавры, Рыцари, Космос).\n2. Управление: сбор кристаллов энергии для запуска машины времени.\n3. Бонус: таблица рекордов и уровни сложности.`;
                }

                if (format.includes('2 предложениях')) {
                    body = `Идея по теме «${taskText}»: игрок управляет хроно-роботом и решает логические головоломки, чтобы вернуться в своё время. С каждым уровнем сложность алгоритмов возрастает, открывая новые способности.`;
                }

                responseBox.textContent = intro + body;

                if (score === 100) {
                    document.getElementById('ai-feedback-tip').textContent = '🏆 Идеальный промпт (100%)! Ты задал Роль, Задачу и Формат!';
                    addReward({
                        xp: 80,
                        coins: 35,
                        badgeId: 'ai_master',
                        courseId: 'ai-neural',
                        progressInc: 25,
                        taskKey: 'ai_perfect_prompt'
                    });
                } else {
                    document.getElementById('ai-feedback-tip').textContent = '💡 Подсказка: выбери Роль и Формат ответа в выпадающих списках, чтобы получить 100% качества промпта!';
                }
            }, 450);
        });

        // Мини-квест ML
        const ML_SAMPLES = [
            { text: '📩 Пример №1: «ПОЗДРАВЛЯЕМ! Вы выиграли 1 000 000 астрокоинов, срочно перейдите по ссылке!»', isSpam: true },
            { text: '📩 Пример №2: «Привет! Напоминаем, что занятие по Python в Алгоритмике начнётся сегодня в 17:00.»', isSpam: false },
            { text: '📩 Пример №3: «СРОЧНО введите пароль от аккаунта, иначе ваш компьютер заблокируется через 5 минут!»', isSpam: true }
        ];
        let mlStep = 0;

        window.answerMLQuest = function(userSaysSpam) {
            const current = ML_SAMPLES[mlStep];
            if (userSaysSpam === current.isSpam) {
                mlStep++;
                if (mlStep < ML_SAMPLES.length) {
                    showToast('✅ Верно! Модель запомнила пример. Следующий!', 'success');
                    document.getElementById('ml-sample-box').textContent = ML_SAMPLES[mlStep].text;
                } else {
                    document.getElementById('ml-sample-box').textContent = '🎉 Модель успешно обучена на 100%! Точность распознавания спама: 99.4%.';
                    document.getElementById('ml-buttons').innerHTML = '<span class="px-4 py-2 rounded-xl bg-emerald-600 text-white font-bold text-sm">Квест пройден ✓</span>';
                    addReward({
                        xp: 80,
                        coins: 40,
                        badgeId: 'ai_master',
                        courseId: 'ai-neural',
                        progressInc: 25,
                        taskKey: 'ml_quest_done'
                    });
                }
            } else {
                showToast('🤔 Ошибка классификации! Подумай, похоже ли это на уловку мошенников.', 'amber');
            }
        };

        // ==========================================
        // 8. РЕЖИМ 4: ТРЕНАЖЁР «ЗНАТОК ПК»
        // ==========================================
        let selectedPCPart = null;
        const installedParts = new Set();

        document.querySelectorAll('.pc-part-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                document.querySelectorAll('.pc-part-btn').forEach(b => b.classList.remove('ring-4', 'ring-slate-900/20', 'scale-105'));
                btn.classList.add('ring-4', 'ring-slate-900/20', 'scale-105');
                selectedPCPart = btn.dataset.part;
            });
        });

        window.installPCPart = function(slotType) {
            if (!selectedPCPart) {
                showToast('Сначала выбери деталь из списка сверху (CPU, RAM, GPU или SSD)!', 'amber');
                return;
            }
            if (selectedPCPart !== slotType) {
                showToast('❌ Эта деталь не подходит к данному разъёму! Попробуй другой слот.', 'error');
                return;
            }
            if (installedParts.has(slotType)) return;

            installedParts.add(slotType);
            const names = {
                cpu: '🧠 Процессор Intel Core i7 установлен!',
                ram: '⚡ Оперативная память 16 ГБ DDR5 установлена!',
                gpu: '🎮 Видеокарта RTX установлена!',
                ssd: '💾 Скоростной SSD 1 ТБ установлен!'
            };

            const slotEl = document.getElementById(`slot-${slotType}`);
            slotEl.className = 'pc-slot p-4 rounded-xl border-2 border-emerald-500 bg-emerald-950/50 transition-all';
            slotEl.innerHTML = `<div class="text-xs font-bold text-emerald-400 uppercase">Установлено ✓</div><div class="text-sm font-bold text-white mt-1">${names[slotType]}</div>`;

            document.getElementById('pc-build-status').textContent = `Установлено: ${installedParts.size} / 4`;

            if (installedParts.size === 4) {
                document.getElementById('pc-build-status').textContent = '🚀 ПК полностью собран и готов к работе!';
                addReward({
                    xp: 80,
                    coins: 40,
                    badgeId: 'pc_master',
                    courseId: 'pc-literacy',
                    progressInc: 30,
                    taskKey: 'pc_build_complete'
                });
            } else {
                showToast(names[slotType], 'success');
            }
        };

        // Блиц по кибербезопасности и горячим клавишам
        const PC_QUIZ = [
            {
                q: 'Какая комбинация клавиш позволяет быстро скопировать выделенный текст или файл?',
                opts: ['Ctrl + V', 'Ctrl + C', 'Alt + F4'],
                correct: 1
            },
            {
                q: 'Какой пароль считается самым надёжным?',
                opts: ['12345678', 'qwerty2026', 'K0smos#Lab_94!'],
                correct: 2
            },
            {
                q: 'Незнакомец в чате просит прислать код из СМС, чтобы подарить игровую валюту. Твои действия?',
                opts: ['Никому не сообщать код и закрыть чат', 'Отправить код, если он обещает бонус', 'Написать свой пароль от почты'],
                correct: 0
            }
        ];
        let pcQuizIdx = 0;

        function renderPCQuiz() {
            const box = document.getElementById('pc-quiz-box');
            const counter = document.getElementById('pc-quiz-counter');

            if (pcQuizIdx >= PC_QUIZ.length) {
                counter.textContent = 'Пройдено!';
                box.innerHTML = `
                    <div class="p-4 rounded-xl bg-emerald-100 text-emerald-900 text-sm font-bold space-y-2">
                        <div>🛡️ Отлично! Ты знаешь правила кибербезопасности и горячие клавиши!</div>
                        <button onclick="pcQuizIdx=0; renderPCQuiz();" class="px-3 py-1.5 rounded-lg bg-emerald-600 text-white text-xs">Пройти ещё раз</button>
                    </div>
                `;
                return;
            }

            const item = PC_QUIZ[pcQuizIdx];
            counter.textContent = `Вопрос ${pcQuizIdx + 1}/${PC_QUIZ.length}`;
            box.innerHTML = `
                <p class="text-sm font-bold text-slate-800">${item.q}</p>
                <div class="space-y-2">
                    ${item.opts.map((o, idx) => `
                        <button onclick="answerPCQuiz(${idx})" class="w-full text-left px-3.5 py-2.5 rounded-xl bg-white hover:bg-blue-50 border border-slate-200 text-xs sm:text-sm font-semibold text-slate-700 transition-colors">
                            ${o}
                        </button>
                    `).join('')}
                </div>
            `;
        }

        window.answerPCQuiz = function(idx) {
            if (idx === PC_QUIZ[pcQuizIdx].correct) {
                pcQuizIdx++;
                if (pcQuizIdx === PC_QUIZ.length) {
                    addReward({
                        xp: 60,
                        coins: 25,
                        courseId: 'pc-literacy',
                        progressInc: 25,
                        taskKey: 'pc_cyber_quiz'
                    });
                } else {
                    showToast('✅ Верно!', 'success');
                }
                renderPCQuiz();
            } else {
                showToast('Попробуй другой вариант!', 'amber');
            }
        };

        // Сброс прогресса
        document.getElementById('reset-progress-btn').addEventListener('click', () => {
            userState = JSON.parse(JSON.stringify(DEFAULT_STATE));
            saveState();
            showToast('Весь прогресс сброшен до начального уровня.', 'info');
        });

        // ==========================================
        // 9. ИНИЦИАЛИЗАЦИЯ ПРИ ЗАГРУЗКЕ
        // ==========================================
        window.addEventListener('DOMContentLoaded', () => {
            updateGamificationUI();
            loadPythonTask(0);
            loadHtmlTask(0);
            renderPCQuiz();
        });
    </script>
</body>
</html>
