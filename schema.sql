<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TORY מעלה אדומים | מערכת חכמה לניהול ואופטימיזציית תורים</title>

    <!-- Google Tag Manager -->
    <script async src="https://www.googletagmanager.com/gtm.js?id=GTM-TSPCFZ8K"></script>
    <script>
        window.dataLayer = window.dataLayer || [];
        function gtag(){ dataLayer.push(arguments); }
        gtag('js', new Date());
        window.dataLayer.push({ 'gtm.start': new Date().getTime(), event: 'gtm.js' });
    </script>
    <!-- End Google Tag Manager -->

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: { sans: ['Heebo', 'sans-serif'] },
                    colors: {
                        brand: {
                            rose: '#E11D48',
                            roseDark: '#BE123C',
                            roseLight: '#FFE4E6',
                            gold: '#D97706',
                            goldLight: '#FEF3C7',
                            ink: '#1E293B',
                            cream: '#FFFDFB'
                        }
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-brand-cream text-brand-ink font-sans antialiased min-h-screen flex flex-col">

    <!-- Header -->
    <header class="sticky top-0 z-40 bg-white/95 backdrop-blur-md border-b border-rose-100 shadow-sm">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex flex-col md:flex-row md:items-center md:justify-between py-3 gap-3">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-2xl bg-gradient-to-br from-brand-rose to-pink-600 text-white flex items-center justify-center font-extrabold text-xl shadow-md">T</div>
                    <div>
                        <h1 class="text-lg sm:text-xl font-extrabold tracking-tight text-gray-900">TORY <span class="text-brand-rose">מעלה אדומים</span></h1>
                        <p class="text-[11px] text-gray-500 font-medium">מערכת חכמה לניהול, דירוג ואופטימיזציית תורים</p>
                    </div>
                </div>
                <div class="flex items-center gap-1.5 bg-gray-100 p-1 rounded-2xl overflow-x-auto">
                    <button id="nav-customer" onclick="switchView('customer')" class="px-4 py-2 rounded-xl text-xs sm:text-sm font-bold bg-brand-rose text-white shadow-sm">👩 תצוגת לקוחה</button>
                    <button id="nav-provider" onclick="switchView('provider')" class="px-4 py-2 rounded-xl text-xs sm:text-sm font-bold text-gray-600 hover:bg-gray-200/70">💅 תצוגת בעלת עסק</button>
                    <button id="nav-admin" onclick="switchView('admin')" class="px-4 py-2 rounded-xl text-xs sm:text-sm font-bold text-gray-600 hover:bg-gray-200/70">📊 ניהול ו-Analytics</button>
                </div>
                <div class="flex items-center gap-2">
                    <button onclick="openOnboardingModal('customer')" id="currentUserPill" class="px-3 py-2 rounded-xl bg-gray-100 hover:bg-gray-200 text-gray-800 text-xs font-bold">👤 כניסה / הרשמה</button>
                    <button onclick="openMyBookingsModal()" class="flex items-center gap-2 px-4 py-2 rounded-xl bg-brand-roseLight hover:bg-rose-200/70 text-brand-roseDark text-sm font-bold">
                        <span>🗓️ התורים שלי</span>
                        <span id="myBookingsBadge" class="hidden px-2 py-0.5 text-xs rounded-full bg-brand-rose text-white font-extrabold">0</span>
                    </button>
                </div>
            </div>
        </div>
    </header>

    <!-- Onboarding Modal -->
    <div id="onboarding-modal" class="hidden fixed inset-0 z-50 bg-black/60 backdrop-blur-sm flex items-center justify-center p-4">
        <div class="bg-white rounded-3xl max-w-xl w-full p-6 shadow-2xl border border-rose-100 max-h-[90vh] overflow-y-auto">
            <div class="flex items-center justify-between mb-4">
                <h2 class="text-xl font-extrabold text-gray-900">הצטרפות / כניסה ל-TORY</h2>
                <button onclick="closeOnboardingModal()" class="p-2 rounded-xl hover:bg-gray-100 font-bold">✕</button>
            </div>
            <div class="flex gap-2 bg-gray-100 p-1 rounded-2xl mb-4">
                <button id="tab-reg-cust" onclick="switchRegTab('customer')" class="flex-1 py-2 rounded-xl text-xs font-bold bg-white shadow-sm text-brand-rose">👩 לקוחה</button>
                <button id="tab-reg-biz" onclick="switchRegTab('business')" class="flex-1 py-2 rounded-xl text-xs font-bold text-gray-600">💅 בעלת עסק חדש</button>
            </div>

            <form id="form-reg-cust" onsubmit="submitCustomerRegistration(event)" class="space-y-3">
                <input type="text" id="reg-cust-name" required placeholder="שם מלא" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm">
                <input type="tel" id="reg-cust-phone" required placeholder="טלפון נייד (05X-XXXXXXX)" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm">
                <select id="reg-cust-neighborhood" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm font-medium"></select>
                <input type="text" id="reg-cust-street" list="maale-adumim-streets-list" required placeholder="רחוב במעלה אדומים" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm">
                <button type="submit" class="w-full py-3 rounded-2xl bg-brand-rose text-white font-extrabold text-sm">כניסה כלקוחה ←</button>
            </form>

            <form id="form-reg-biz" onsubmit="submitBusinessRegistration(event)" class="hidden space-y-3">
                <input type="text" id="reg-biz-name" required placeholder="שם העסק (לדוגמה: סטודיו שירה - ציפורניים)" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm">
                <select id="reg-biz-category" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm font-medium"></select>
                <div class="grid grid-cols-2 gap-2">
                    <select id="reg-biz-neighborhood" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-3 py-2.5 text-sm font-medium"></select>
                    <input type="text" id="reg-biz-street" list="maale-adumim-streets-list" required placeholder="רחוב" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-3 py-2.5 text-sm">
                </div>
                <input type="text" id="reg-biz-house" required placeholder="מספר בית (מוסתר עד לאישור התור)" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-4 py-2.5 text-sm">
                <div class="grid grid-cols-2 gap-2">
                    <input type="text" id="reg-biz-service" required placeholder="שם טיפול עיקרי" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-3 py-2.5 text-sm">
                    <input type="number" id="reg-biz-price" required min="20" placeholder="מחיר (₪)" class="w-full rounded-xl border border-gray-300 bg-gray-50 px-3 py-2.5 text-sm">
                </div>
                <button type="submit" class="w-full py-3 rounded-2xl bg-gray-900 text-white font-extrabold text-sm">רישום עסק למערכת ←</button>
            </form>
        </div>
    </div>

    <!-- Booking Slot Selection Modal -->
    <div id="booking-modal" class="hidden fixed inset-0 z-50 bg-black/60 backdrop-blur-sm flex items-center justify-center p-4">
        <div class="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-rose-100 max-h-[90vh] overflow-y-auto">
            <div class="flex items-center justify-between mb-3">
                <div>
                    <h3 id="modal-biz-name" class="text-lg font-extrabold text-gray-900"></h3>
                    <p id="modal-biz-meta" class="text-xs text-gray-500"></p>
                </div>
                <button onclick="closeBookingModal()" class="p-2 rounded-xl hover:bg-gray-100 font-bold">✕</button>
            </div>
            <div class="space-y-3">
                <label class="block text-xs font-bold text-gray-700">בחרי טיפול:</label>
                <select id="modal-service-select" onchange="renderModalSlots()" class="w-full rounded-xl border bg-gray-50 px-3 py-2 text-sm font-medium"></select>
                <label class="block text-xs font-bold text-gray-700">חלונות זמן מדורגים לפי אלגוריתם צמצום חורים (100/70/20):</label>
                <div id="modal-slots-grid" class="grid grid-cols-2 gap-2"></div>
                <p class="text-[11px] text-amber-700 bg-amber-50 p-2.5 rounded-xl border border-amber-200">
                    🔒 מטעמי פרטיות, מספר הבית המדויק ייחשף רק לאחר שבעלת העסק תאשר את התור.
                </p>
            </div>
        </div>
    </div>

    <!-- My Bookings Modal -->
    <div id="my-bookings-modal" class="hidden fixed inset-0 z-50 bg-black/60 backdrop-blur-sm flex items-center justify-center p-4">
        <div class="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-rose-100 max-h-[85vh] overflow-y-auto">
            <div class="flex items-center justify-between mb-4">
                <h3 class="text-lg font-extrabold">🗓️ התורים שלי</h3>
                <button onclick="closeMyBookingsModal()" class="p-2 rounded-xl hover:bg-gray-100 font-bold">✕</button>
            </div>
            <div id="my-bookings-list" class="space-y-3"></div>
        </div>
    </div>

    <datalist id="maale-adumim-streets-list"></datalist>

    <!-- Main Content -->
    <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-6">
        <section id="view-customer" class="space-y-6">
            <div class="bg-white rounded-3xl p-5 border border-gray-200 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3 shadow-sm">
                <select id="filter-category" onchange="onCategoryFilterChange()" class="rounded-xl border bg-gray-50 px-3 py-2.5 text-sm font-medium"></select>
                <select id="filter-service" onchange="applyFilters()" class="rounded-xl border bg-gray-50 px-3 py-2.5 text-sm font-medium"></select>
                <select id="filter-neighborhood" onchange="applyFilters()" class="rounded-xl border bg-gray-50 px-3 py-2.5 text-sm font-medium"></select>
                <input type="date" id="filter-date" onchange="applyFilters()" class="rounded-xl border bg-gray-50 px-3 py-2 text-sm font-bold">
            </div>
            <div class="flex items-center justify-between">
                <h3 class="text-lg font-extrabold text-gray-900">נמצאו <span id="resultsCount" class="text-brand-rose">0</span> עסקים מומלצים</h3>
                <span class="text-xs text-gray-500">מדורג לפי מרחק, דירוג ואלגוריתם אופטימיזציה</span>
            </div>
            <div id="businessListContainer" class="grid grid-cols-1 lg:grid-cols-2 gap-6"></div>
        </section>

        <section id="view-provider" class="hidden space-y-6">
            <div class="bg-white rounded-3xl p-6 border border-gray-200 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <h2 class="text-xl font-extrabold">דשבורד בעלת עסק</h2>
                <div class="flex flex-wrap items-center gap-2">
                    <select id="provider-business-select" onchange="renderProviderDashboard()" class="rounded-xl border bg-gray-50 px-3 py-2 text-sm font-bold"></select>
                    <input type="date" id="provider-date-select" onchange="renderProviderDashboard()" class="rounded-xl border bg-gray-50 px-3 py-2 text-xs font-bold">
                </div>
            </div>
            <div id="provider-kpis" class="grid grid-cols-2 lg:grid-cols-4 gap-4"></div>

            <div class="bg-white rounded-3xl p-6 border border-amber-200">
                <h3 class="text-lg font-extrabold mb-3 text-amber-800">⏳ תורים ממתינים לאישור שלך</h3>
                <div id="provider-pending-list" class="space-y-2.5"></div>
            </div>

            <div class="bg-white rounded-3xl p-6 border border-gray-200">
                <h3 class="text-lg font-extrabold mb-3">⛔ חסימת שעה ידנית ביומן</h3>
                <form onsubmit="handleBlockSlot(event)" class="grid grid-cols-1 sm:grid-cols-4 gap-2">
                    <input type="text" id="block-reason" placeholder="סיבה / תור פרטי" class="rounded-xl border bg-gray-50 px-3 py-2 text-xs">
                    <input type="time" id="block-start-time" value="13:00" class="rounded-xl border bg-gray-50 px-3 py-2 text-sm">
                    <select id="block-duration" class="rounded-xl border bg-gray-50 px-3 py-2 text-sm">
                        <option value="30">30 דק'</option>
                        <option value="60" selected>60 דק'</option>
                        <option value="90">90 דק'</option>
                    </select>
                    <button type="submit" class="rounded-xl bg-gray-900 text-white text-sm font-bold py-2">חסמי שעה</button>
                </form>
                <div id="provider-timeline" class="mt-4 space-y-2.5"></div>
            </div>

            <div class="bg-white rounded-3xl p-6 border border-gray-200">
                <div class="flex items-center justify-between mb-3">
                    <h3 class="text-lg font-extrabold">💬 צ'אט מלקוחות</h3>
                    <span id="provider-chat-badge" class="text-xs font-bold text-brand-rose">0 הודעות</span>
                </div>
                <div id="provider-chat-panel" class="space-y-2"></div>
            </div>
        </section>

        <section id="view-admin" class="hidden space-y-6">
            <div id="admin-kpis" class="grid grid-cols-2 lg:grid-cols-4 gap-4"></div>
            <div class="bg-white rounded-3xl p-6 border border-gray-200">
                <h3 class="text-lg font-extrabold mb-3">📡 Google Tag Manager (GTM-TSPCFZ8K) – יומן אירועים</h3>
                <div id="ga-events-feed" class="divide-y divide-gray-100"></div>
            </div>
        </section>
    </main>

    <footer class="bg-white border-t py-4 mt-12 text-xs text-gray-500">
        <div class="max-w-7xl mx-auto px-4 flex flex-wrap items-center justify-between gap-2">
            <span>TORY מעלה אדומים • מיכל עזרן והודיה סיני</span>
            <button onclick="resetDemoData()" class="px-3 py-1.5 rounded-xl bg-gray-100 hover:bg-gray-200 font-bold">🔄 איפוס נתוני דמו</button>
        </div>
    </footer>

    <script>
        function escapeHtml(str) {
            return String(str ?? '')
                .replace(/&/g, '&amp;')
                .replace(/</g, '&lt;')
                .replace(/>/g, '&gt;')
                .replace(/"/g, '&quot;')
                .replace(/'/g, '&#39;');
        }

        const OFFICIAL_SERVICE_CATALOG = {
            "ציפורניים": ["לק ג'ל ידיים", "מניקור", "מילוי בג'ל", "בניה בידיים בג'ל", "הסרת לק ג'ל", "פדיקור רפואי", "לק ג'ל רגליים"],
            "גבות + שפם": ["גבות", "שפם", "גבות + שפם", "הרמת גבות", "הרמת ריסים", "הלחמת ריסים קלאסי", "הלחמת ריסים ווליום"],
            "שיזוף": ["מכונת שיזוף", "שיזוף בהתזה"],
            "הסרת שיער": ["שעווה - אזור אחד", "שעווה - כל הגוף", "לייזר: 4 אזורים", "לייזר: כל הגוף", "אפילציה"],
            "שיער": ["תספורת לאישה", "תספורת לגבר", "פן / עיצוב שיער", "צבע / גוונים", "החלקה אורגנית"]
        };

        const MAALE_ADUMIM_STREETS = {
            "נופי הסלע (07)": ["דרך קדם", "הרכס", "הצור", "הבזלת"],
            "צמח השדה (06)": ["צמח השדה", "האורן", "הדקל", "השקמה"],
            "מגדים (03)": ["פרי מגדים", "עת הזמיר", "קול התור"],
            "אבני החושן": ["אודם", "ברקת", "ספיר"],
            "כיכר יהלום": ["כיכר יהלום", "דרך הר הבית"],
            "מצפה נבו": ["מצפה נבו", "האלון", "דרך ימית"],
            "הנחלים": ["הנחלים", "נחל אוג", "נחל פרת"],
            "כלי שיר": ["כלי שיר", "הנבל", "הכינור"],
            "משואה": ["מדליקי המשואות", "הר סרטבה"],
            "המיצדים": ["המיצדים", "הרודיון"],
            "גבעת המייסדים": ["גבעת המייסדים", "נוף קדומים"]
        };

        const ALL_NEIGHBORHOODS = Object.keys(MAALE_ADUMIM_STREETS);
        const ALL_STREETS = [...new Set(Object.values(MAALE_ADUMIM_STREETS).flat())];

        function getOffsetDateStr(daysOffset = 0) {
            const d = new Date();
            d.setDate(d.getDate() + daysOffset);
            return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
        }
        const TODAY_DATE = getOffsetDateStr(0);

        const INITIAL_DATA = {
            currentUser: null,
            businesses: [
                {
                    id: "biz_1",
                    name: "סטודיו נועה - עיצוב ציפורניים",
                    category: "ציפורניים",
                    neighborhood: "נופי הסלע (07)",
                    street: "דרך קדם",
                    houseNumber: "14",
                    rating: 4.9,
                    openSlots: { [TODAY_DATE]: [540, 600, 660, 780, 840, 960] },
                    services: [
                        { id: "s1", name: "לק ג'ל ידיים", duration: 60, price: 120 },
                        { id: "s2", name: "מילוי בג'ל", duration: 90, price: 170 },
                        { id: "s3", name: "פדיקור רפואי", duration: 60, price: 180 }
                    ]
                },
                {
                    id: "biz_2",
                    name: "קליניקת מאיה - גבות וריסים",
                    category: "גבות + שפם",
                    neighborhood: "מצפה נבו",
                    street: "האלון",
                    houseNumber: "8",
                    rating: 4.8,
                    openSlots: { [TODAY_DATE]: [540, 600, 720, 840, 960] },
                    services: [
                        { id: "s4", name: "גבות + שפם", duration: 30, price: 90 },
                        { id: "s5", name: "הרמת ריסים", duration: 60, price: 220 }
                    ]
                },
                {
                    id: "biz_3",
                    name: "סלון ליאור - שיער והחלקות",
                    category: "שיער",
                    neighborhood: "צמח השדה (06)",
                    street: "האורן",
                    houseNumber: "21",
                    rating: 4.95,
                    openSlots: { [TODAY_DATE]: [600, 720, 900] },
                    services: [
                        { id: "s6", name: "תספורת לאישה", duration: 60, price: 180 },
                        { id: "s7", name: "החלקה אורגנית", duration: 120, price: 750 }
                    ]
                }
            ],
            appointments: [
                {
                    id: "apt_demo_1",
                    businessId: "biz_1",
                    serviceName: "לק ג'ל ידיים",
                    date: TODAY_DATE,
                    startMin: 720,
                    duration: 60,
                    price: 120,
                    customerName: "תמר כהן",
                    status: "confirmed"
                }
            ],
            messages: [],
            analyticsEvents: [{ time: "10:00", event: "page_view", detail: "אתחול מערכת TORY מעלה אדומים" }]
        };

        const STORAGE_KEY = 'tory_maale_adumim_final_v2';
        let appState = JSON.parse(localStorage.getItem(STORAGE_KEY)) || structuredClone(INITIAL_DATA);
        let activeBookingBizId = null;

        function saveState() {
            localStorage.setItem(STORAGE_KEY, JSON.stringify(appState));
            updateBadges();
            updateUserPill();
        }

        function resetDemoData() {
            if (!confirm('לאפס את כל נתוני הדמו?')) return;
            localStorage.removeItem(STORAGE_KEY);
            appState = structuredClone(INITIAL_DATA);
            initUI();
        }

        function logGAEvent(event, detail) {
            const now = new Date();
            const time = `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}`;
            appState.analyticsEvents.unshift({ time, event, detail });
            if (appState.analyticsEvents.length > 40) appState.analyticsEvents.pop();
            window.dataLayer = window.dataLayer || [];
            window.dataLayer.push({ event, event_detail: detail });
        }

        function formatMinToTime(min) {
            return `${String(Math.floor(min / 60)).padStart(2, '0')}:${String(min % 60).padStart(2, '0')}`;
        }

        function scoreSlot(bizId, date, slotStartMin, duration) {
            const existing = appState.appointments.filter(a => a.businessId === bizId && a.date === date && (a.status === 'confirmed' || a.status === 'blocked' || a.status === 'pending'));
            if (!existing.length) return { score: 70, label: 'חלון פנוי ראשון', badgeClass: 'bg-sky-50 text-sky-700' };
            let minGap = Infinity;
            for (const a of existing) {
                const aEnd = a.startMin + a.duration;
                const sEnd = slotStartMin + duration;
                if (sEnd === a.startMin || slotStartMin === aEnd) {
                    return { score: 100, label: 'מומלץ • ללא חורים', badgeClass: 'bg-emerald-50 text-emerald-700 border-emerald-200' };
                }
                const gap = Math.min(Math.abs(a.startMin - sEnd), Math.abs(slotStartMin - aEnd));
                if (gap < minGap) minGap = gap;
            }
            if (minGap <= 60) return { score: 70, label: 'טוב • פער קטן', badgeClass: 'bg-amber-50 text-amber-700 border-amber-200' };
            return { score: 20, label: 'יוצר חור ביומן', badgeClass: 'bg-gray-100 text-gray-600' };
        }

        function switchView(view) {
            ['customer', 'provider', 'admin'].forEach(v => {
                document.getElementById(`view-${v}`).classList.toggle('hidden', v !== view);
                const btn = document.getElementById(`nav-${v}`);
                btn.className = v === view
                    ? 'px-4 py-2 rounded-xl text-xs sm:text-sm font-bold bg-brand-rose text-white shadow-sm'
                    : 'px-4 py-2 rounded-xl text-xs sm:text-sm font-bold text-gray-600 hover:bg-gray-200/70';
            });
            if (view === 'provider') renderProviderDashboard();
            if (view === 'admin') renderAdminDashboard();
        }

        function openOnboardingModal(tab = 'customer') {
            switchRegTab(tab);
            document.getElementById('onboarding-modal').classList.remove('hidden');
        }
        function closeOnboardingModal() {
            document.getElementById('onboarding-modal').classList.add('hidden');
        }
        function switchRegTab(tab) {
            const isCust = tab === 'customer';
            document.getElementById('form-reg-cust').classList.toggle('hidden', !isCust);
            document.getElementById('form-reg-biz').classList.toggle('hidden', isCust);
            document.getElementById('tab-reg-cust').className = isCust ? 'flex-1 py-2 rounded-xl text-xs font-bold bg-white shadow-sm text-brand-rose' : 'flex-1 py-2 rounded-xl text-xs font-bold text-gray-600';
            document.getElementById('tab-reg-biz').className = !isCust ? 'flex-1 py-2 rounded-xl text-xs font-bold bg-white shadow-sm text-brand-rose' : 'flex-1 py-2 rounded-xl text-xs font-bold text-gray-600';
        }

        function submitCustomerRegistration(e) {
            e.preventDefault();
            appState.currentUser = {
                name: document.getElementById('reg-cust-name').value.trim(),
                phone: document.getElementById('reg-cust-phone').value.trim(),
                neighborhood: document.getElementById('reg-cust-neighborhood').value,
                street: document.getElementById('reg-cust-street').value.trim()
            };
            logGAEvent('customer_registered', appState.currentUser.name);
            saveState();
            closeOnboardingModal();
            applyFilters();
        }

        function submitBusinessRegistration(e) {
            e.preventDefault();
            const newBiz = {
                id: 'biz_' + Date.now(),
                name: document.getElementById('reg-biz-name').value.trim(),
                category: document.getElementById('reg-biz-category').value,
                neighborhood: document.getElementById('reg-biz-neighborhood').value,
                street: document.getElementById('reg-biz-street').value.trim(),
                houseNumber: document.getElementById('reg-biz-house').value.trim(),
                rating: 5.0,
                openSlots: { [TODAY_DATE]: [540, 660, 780, 900, 1020] },
                services: [{
                    id: 'srv_' + Date.now(),
                    name: document.getElementById('reg-biz-service').value.trim(),
                    duration: 60,
                    price: parseInt(document.getElementById('reg-biz-price').value, 10) || 120
                }]
            };
            appState.businesses.push(newBiz);
            logGAEvent('business_registered', newBiz.name);
            saveState();
            refreshProviderBusinessSelect();
            closeOnboardingModal();
            applyFilters();
            alert(`העסק "${newBiz.name}" נרשם בהצלחה ומופיע עכשיו ברשימה!`);
        }

        function updateUserPill() {
            document.getElementById('currentUserPill').textContent = appState.currentUser ? `👩 ${appState.currentUser.name}` : '👤 כניסה / הרשמה';
        }

        function updateBadges() {
            const count = appState.appointments.filter(a => a.status === 'confirmed' || a.status === 'pending').length;
            const b = document.getElementById('myBookingsBadge');
            b.textContent = count;
            b.classList.toggle('hidden', count === 0);
        }

        function onCategoryFilterChange() {
            const cat = document.getElementById('filter-category').value;
            const srvSelect = document.getElementById('filter-service');
            const list = cat === 'all' ? Object.values(OFFICIAL_SERVICE_CATALOG).flat() : (OFFICIAL_SERVICE_CATALOG[cat] || []);
            srvSelect.innerHTML = '<option value="all">כל הטיפולים (' + list.length + ')</option>' + list.map(s => `<option value="${escapeHtml(s)}">${escapeHtml(s)}</option>`).join('');
            applyFilters();
        }

        function applyFilters() {
            const cat = document.getElementById('filter-category').value;
            const srv = document.getElementById('filter-service').value;
            const nb = document.getElementById('filter-neighborhood').value;
            const date = document.getElementById('filter-date').value || TODAY_DATE;

            const matches = appState.businesses.filter(b => {
                const catOk = cat === 'all' || b.category === cat;
                const srvOk = srv === 'all' || b.services.some(s => s.name === srv);
                const nbOk = nb === 'all' || b.neighborhood === nb;
                return catOk && srvOk && nbOk;
            });

            document.getElementById('resultsCount').textContent = matches.length;
            document.getElementById('businessListContainer').innerHTML = matches.map(b => {
                const slots = (b.openSlots?.[date] || []);
                return `
                    <div class="bg-white rounded-3xl p-6 border border-gray-200 shadow-sm space-y-3 hover:border-rose-200 transition">
                        <div class="flex items-start justify-between">
                            <div>
                                <span class="text-xs font-bold text-brand-rose bg-brand-roseLight px-2.5 py-0.5 rounded-lg">${escapeHtml(b.category)}</span>
                                <h4 class="text-lg font-extrabold mt-1">${escapeHtml(b.name)}</h4>
                                <p class="text-xs text-gray-500">📍 ${escapeHtml(b.neighborhood)}, רח' ${escapeHtml(b.street)} <span class="text-amber-700 font-medium">(מס' בית נחשף לאחר אישור)</span></p>
                            </div>
                            <span class="text-sm font-extrabold">⭐ ${b.rating}</span>
                        </div>
                        <div class="flex flex-wrap gap-1.5">
                            ${b.services.map(s => `<span class="text-[11px] bg-gray-100 px-2.5 py-1 rounded-lg font-medium">${escapeHtml(s.name)} • ${s.price}₪</span>`).join('')}
                        </div>
                        <div class="text-xs font-bold ${slots.length ? 'text-emerald-700' : 'text-gray-400'}">
                            ${slots.length ? `פנוי ב-${escapeHtml(date)}: ${slots.slice(0, 4).map(formatMinToTime).join(', ')}` : 'אין שעות פנויות בתאריך זה'}
                        </div>
                        <div class="flex gap-2 pt-2">
                            <button onclick="openBookingModal('${b.id}')" class="px-4 py-2 rounded-xl bg-brand-rose hover:bg-brand-roseDark text-white text-xs font-bold">בחירת שעה חכמה</button>
                            <button onclick="sendDemoChat('${b.id}')" class="px-4 py-2 rounded-xl bg-gray-100 hover:bg-gray-200 text-gray-800 text-xs font-bold">💬 הודעה לעסק</button>
                        </div>
                    </div>`;
            }).join('');
        }

        function openBookingModal(bizId) {
            activeBookingBizId = bizId;
            const biz = appState.businesses.find(b => b.id === bizId);
            if (!biz) return;
            document.getElementById('modal-biz-name').textContent = biz.name;
            document.getElementById('modal-biz-meta').textContent = `${biz.category} • ${biz.neighborhood}, רח' ${biz.street}`;
            document.getElementById('modal-service-select').innerHTML = biz.services.map(s => `<option value="${s.id}">${escapeHtml(s.name)} (${s.duration} דק' • ${s.price} ₪)</option>`).join('');
            renderModalSlots();
            document.getElementById('booking-modal').classList.remove('hidden');
        }
        function closeBookingModal() {
            document.getElementById('booking-modal').classList.add('hidden');
        }

        function renderModalSlots() {
            const biz = appState.businesses.find(b => b.id === activeBookingBizId);
            const date = document.getElementById('filter-date').value || TODAY_DATE;
            const srvId = document.getElementById('modal-service-select').value;
            const srv = biz.services.find(s => s.id === srvId) || biz.services[0];
            const slots = (biz.openSlots?.[date] || []).map(t => ({ time: t, ...scoreSlot(biz.id, date, t, srv.duration) })).sort((a, b) => b.score - a.score || a.time - b.time);

            document.getElementById('modal-slots-grid').innerHTML = slots.length
                ? slots.map(s => `
                    <button onclick="requestBooking('${biz.id}', '${srv.id}', '${date}', ${s.time})" class="p-3 rounded-2xl border text-right hover:border-brand-rose transition ${s.badgeClass}">
                        <div class="font-extrabold text-sm">${formatMinToTime(s.time)}</div>
                        <div class="text-[11px] font-bold">ציון ${s.score} • ${escapeHtml(s.label)}</div>
                    </button>`).join('')
                : '<p class="text-xs text-gray-500 col-span-2">אין שעות פנויות לתאריך זה.</p>';
        }

        function requestBooking(bizId, srvId, date, startMin) {
            const biz = appState.businesses.find(b => b.id === bizId);
            const srv = biz.services.find(s => s.id === srvId);
            if (!biz || !srv) return;
            biz.openSlots[date] = (biz.openSlots[date] || []).filter(t => t !== startMin);
            appState.appointments.push({
                id: 'apt_' + Date.now(),
                businessId: bizId,
                serviceName: srv.name,
                date,
                startMin,
                duration: srv.duration,
                price: srv.price,
                customerName: appState.currentUser?.name || 'לקוחה',
                status: 'pending'
            });
            logGAEvent('booking_requested', `${biz.name} - ${formatMinToTime(startMin)}`);
            saveState();
            closeBookingModal();
            applyFilters();
            alert(`בקשת התור ל-${formatMinToTime(startMin)} נשלחה! עברי ל"תצוגת בעלת עסק" כדי לאשר אותה.`);
        }

        function sendDemoChat(bizId) {
            const text = prompt('מה תרצי לשאול את העסק?');
            if (!text) return;
            appState.messages.push({
                id: 'msg_' + Date.now(),
                businessId: bizId,
                customerName: appState.currentUser?.name || 'לקוחה',
                text
            });
            logGAEvent('chat_message_sent', bizId);
            saveState();
            alert('ההודעה נשלחה ותופיע ב"תצוגת בעלת עסק".');
        }

        function openMyBookingsModal() {
            const list = appState.appointments.filter(a => a.status === 'confirmed' || a.status === 'pending');
            document.getElementById('my-bookings-list').innerHTML = list.length
                ? list.map(a => {
                    const biz = appState.businesses.find(b => b.id === a.businessId);
                    const address = a.status === 'confirmed'
                        ? `📍 ${escapeHtml(biz?.neighborhood)}, רח' ${escapeHtml(biz?.street)} ${escapeHtml(biz?.houseNumber)}`
                        : `📍 ${escapeHtml(biz?.neighborhood)}, רח' ${escapeHtml(biz?.street)} (מס' בית מוסתר עד לאישור)`;
                    return `
                        <div class="p-3.5 rounded-2xl border ${a.status === 'confirmed' ? 'border-emerald-200 bg-emerald-50/40' : 'border-amber-200 bg-amber-50/40'} text-xs space-y-1">
                            <div class="flex justify-between font-extrabold">
                                <span>${escapeHtml(biz?.name)}</span>
                                <span class="${a.status === 'confirmed' ? 'text-emerald-700' : 'text-amber-700'}">${a.status === 'confirmed' ? '✅ מאושר' : '⏳ ממתין לאישור'}</span>
                            </div>
                            <div>${escapeHtml(a.date)} בשעה ${formatMinToTime(a.startMin)} • ${escapeHtml(a.serviceName)} (${a.price}₪)</div>
                            <div class="font-medium">${address}</div>
                        </div>`;
                }).join('')
                : '<p class="text-xs text-gray-500">אין לך תורים פעילים כרגע.</p>';
            document.getElementById('my-bookings-modal').classList.remove('hidden');
        }
        function closeMyBookingsModal() {
            document.getElementById('my-bookings-modal').classList.add('hidden');
        }

        function refreshProviderBusinessSelect() {
            document.getElementById('provider-business-select').innerHTML = appState.businesses.map(b => `<option value="${b.id}">${escapeHtml(b.name)}</option>`).join('');
        }

        function renderProviderDashboard() {
            const bizId = document.getElementById('provider-business-select').value;
            const selectedDate = document.getElementById('provider-date-select').value || TODAY_DATE;
            const biz = appState.businesses.find(b => b.id === bizId);
            if (!biz) return;

            const dayApts = appState.appointments.filter(a => a.businessId === bizId && a.date === selectedDate);
            const confirmed = dayApts.filter(a => a.status === 'confirmed');
            const pending = appState.appointments.filter(a => a.businessId === bizId && a.status === 'pending');
            const revenue = confirmed.reduce((s, a) => s + a.price, 0);

            document.getElementById('provider-kpis').innerHTML = `
                <div class="bg-white p-4 rounded-2xl border"><div class="text-xs text-gray-500">תורים מאושרים</div><div class="text-2xl font-extrabold">${confirmed.length}</div></div>
                <div class="bg-white p-4 rounded-2xl border"><div class="text-xs text-gray-500">הכנסה יומית</div><div class="text-2xl font-extrabold text-emerald-600">${revenue} ₪</div></div>
                <div class="bg-white p-4 rounded-2xl border"><div class="text-xs text-gray-500">עמלת פלטפורמה (5%)</div><div class="text-2xl font-extrabold text-amber-600">${(revenue * 0.05).toFixed(1)} ₪</div></div>
                <div class="bg-white p-4 rounded-2xl border"><div class="text-xs text-gray-500">שעות פתוחות</div><div class="text-2xl font-extrabold text-brand-rose">${(biz.openSlots?.[selectedDate] || []).length}</div></div>
            `;

            document.getElementById('provider-pending-list').innerHTML = pending.length
                ? pending.map(a => `
                    <div class="p-3 rounded-xl border border-amber-200 bg-amber-50 flex flex-wrap items-center justify-between gap-2 text-xs">
                        <span><strong>${escapeHtml(a.date)} ${formatMinToTime(a.startMin)}</strong> • ${escapeHtml(a.serviceName)} (${escapeHtml(a.customerName)})</span>
                        <div class="flex gap-1.5">
                            <button onclick="updateAppointmentStatus('${a.id}', 'confirmed')" class="px-3 py-1.5 rounded-lg bg-emerald-600 text-white font-bold">✅ אשר</button>
                            <button onclick="updateAppointmentStatus('${a.id}', 'rejected')" class="px-3 py-1.5 rounded-lg bg-rose-600 text-white font-bold">✕ דחה</button>
                        </div>
                    </div>`).join('')
                : '<p class="text-xs text-gray-500">אין בקשות ממתינות לאישור.</p>';

            document.getElementById('provider-timeline').innerHTML = dayApts.map(a => `
                <div class="p-3 rounded-xl border bg-gray-50 flex justify-between text-xs">
                    <span><strong>${formatMinToTime(a.startMin)}</strong> • ${escapeHtml(a.serviceName)} (${escapeHtml(a.customerName)})</span>
                    <span class="font-bold">${escapeHtml(a.status)}</span>
                </div>
            `).join('') || '<p class="text-xs text-gray-500">אין רשומות ליום זה.</p>';

            const msgs = appState.messages.filter(m => m.businessId === bizId);
            document.getElementById('provider-chat-badge').textContent = `${msgs.length} הודעות`;
            document.getElementById('provider-chat-panel').innerHTML = msgs.map(m => `
                <div class="p-2.5 rounded-xl bg-rose-50 text-xs"><strong>${escapeHtml(m.customerName)}:</strong> ${escapeHtml(m.text)}</div>
            `).join('') || '<p class="text-xs text-gray-500">אין הודעות.</p>';
        }

        function updateAppointmentStatus(aptId, status) {
            const apt = appState.appointments.find(a => a.id === aptId);
            if (!apt) return;
            apt.status = status;
            if (status === 'rejected') {
                const biz = appState.businesses.find(b => b.id === apt.businessId);
                if (biz) {
                    biz.openSlots[apt.date] = biz.openSlots[apt.date] || [];
                    if (!biz.openSlots[apt.date].includes(apt.startMin)) {
                        biz.openSlots[apt.date].push(apt.startMin);
                        biz.openSlots[apt.date].sort((a, b) => a - b);
                    }
                }
            }
            logGAEvent(`booking_${status}`, apt.serviceName);
            saveState();
            renderProviderDashboard();
            applyFilters();
        }

        function handleBlockSlot(e) {
            e.preventDefault();
            const bizId = document.getElementById('provider-business-select').value;
            const selectedDate = document.getElementById('provider-date-select').value || TODAY_DATE;
            const reason = document.getElementById('block-reason').value.trim() || 'חסימת יומן';
            const [h, m] = document.getElementById('block-start-time').value.split(':').map(Number);
            const startMin = h * 60 + m;
            const duration = parseInt(document.getElementById('block-duration').value, 10);

            const biz = appState.businesses.find(b => b.id === bizId);
            if (biz?.openSlots?.[selectedDate]) {
                biz.openSlots[selectedDate] = biz.openSlots[selectedDate].filter(t => t < startMin || t >= startMin + duration);
            }

            appState.appointments.push({
                id: 'blk_' + Date.now(),
                businessId: bizId,
                serviceName: reason,
                date: selectedDate,
                startMin,
                duration,
                price: 0,
                customerName: 'חסימת עסק',
                status: 'blocked'
            });
            logGAEvent('slot_blocked', `${formatMinToTime(startMin)} (${reason})`);
            saveState();
            renderProviderDashboard();
            applyFilters();
        }

        function renderAdminDashboard() {
            const confirmed = appState.appointments.filter(a => a.status === 'confirmed');
            const gmv = confirmed.reduce((s, a) => s + a.price, 0);
            document.getElementById('admin-kpis').innerHTML = `
                <div class="bg-white p-5 rounded-2xl border"><div class="text-xs text-gray-500">עסקים רשומים</div><div class="text-2xl font-extrabold">${appState.businesses.length}</div></div>
                <div class="bg-white p-5 rounded-2xl border"><div class="text-xs text-gray-500">תורים מאושרים</div><div class="text-2xl font-extrabold">${confirmed.length}</div></div>
                <div class="bg-white p-5 rounded-2xl border"><div class="text-xs text-gray-500">מחזור עסקאות</div><div class="text-2xl font-extrabold text-emerald-600">${gmv} ₪</div></div>
                <div class="bg-white p-5 rounded-2xl border"><div class="text-xs text-gray-500">עמלת 5%</div><div class="text-2xl font-extrabold text-amber-600">${(gmv * 0.05).toFixed(2)} ₪</div></div>
            `;
            document.getElementById('ga-events-feed').innerHTML = appState.analyticsEvents.map(ev => `
                <div class="py-2 text-xs flex justify-between">
                    <span><strong>${escapeHtml(ev.event)}</strong> – ${escapeHtml(ev.detail)}</span>
                    <span class="text-gray-400">${escapeHtml(ev.time)}</span>
                </div>
            `).join('');
        }

        function initUI() {
            const cats = Object.keys(OFFICIAL_SERVICE_CATALOG);
            document.getElementById('filter-category').innerHTML = '<option value="all">כל הקטגוריות (' + cats.length + ')</option>' + cats.map(c => `<option value="${escapeHtml(c)}">${escapeHtml(c)}</option>`).join('');
            document.getElementById('reg-biz-category').innerHTML = cats.map(c => `<option value="${escapeHtml(c)}">${escapeHtml(c)}</option>`).join('');
            document.getElementById('maale-adumim-streets-list').innerHTML = ALL_STREETS.map(s => `<option value="${escapeHtml(s)}">`).join('');
            const nbHtml = '<option value="all">כל השכונות (11)</option>' + ALL_NEIGHBORHOODS.map(n => `<option value="${escapeHtml(n)}">${escapeHtml(n)}</option>`).join('');
            document.getElementById('filter-neighborhood').innerHTML = nbHtml;
            document.getElementById('reg-cust-neighborhood').innerHTML = ALL_NEIGHBORHOODS.map(n => `<option value="${escapeHtml(n)}">${escapeHtml(n)}</option>`).join('');
            document.getElementById('reg-biz-neighborhood').innerHTML = ALL_NEIGHBORHOODS.map(n => `<option value="${escapeHtml(n)}">${escapeHtml(n)}</option>`).join('');
            document.getElementById('filter-date').value = TODAY_DATE;
            document.getElementById('provider-date-select').value = TODAY_DATE;
            refreshProviderBusinessSelect();
            onCategoryFilterChange();
            updateUserPill();
            updateBadges();
        }

        window.onload = initUI;
    </script>
</body>
</html>