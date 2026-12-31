<!DOCTYPE html>
<html lang="en" class="dark">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>RoyalTiers - Minecraft PvP Tier List</title>
  <!-- Load Tailwind CSS via CDN -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          colors: {
            bgMain: '#0b0e14',
            bgCard: '#121721',
            bgCardHover: '#171e2b',
            borderSubtle: '#1f2937'
          },
          fontFamily: {
            sans: ['Inter', 'system-ui', '-apple-system', 'BlinkMacSystemFont', 'Segoe UI', 'Roboto', 'sans-serif']
          }
        }
      }
    };
  </script>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap');

    body {
      background-color: #0b0e14;
      color: #e2e8f0;
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
    }

    /* Custom Scrollbar for horizontal tabs and modals */
    ::-webkit-scrollbar {
      height: 6px;
      width: 6px;
    }
    ::-webkit-scrollbar-track {
      background: #0b0e14;
    }
    ::-webkit-scrollbar-thumb {
      background: #1f2937;
      border-radius: 9999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #334155;
    }

    /* Stylized RoyalTiers logo text */
    .logo-gradient {
      background: linear-gradient(180deg, #fde047 0%, #f59e0b 55%, #ea580c 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      filter: drop-shadow(0 2px 6px rgba(245, 158, 11, 0.25));
    }

    /* Rank Badge Gradients */
    .rank-1 {
      background: linear-gradient(135deg, #facc15 0%, #d97706 100%);
      color: #0b0e14;
      box-shadow: 0 0 18px rgba(250, 204, 21, 0.25);
    }
    .rank-2 {
      background: linear-gradient(135deg, #f1f5f9 0%, #94a3b8 100%);
      color: #0b0e14;
    }
    .rank-3 {
      background: linear-gradient(135deg, #fdba74 0%, #b45309 100%);
      color: #0b0e14;
    }
    .rank-other {
      background: #171e2b;
      color: #94a3b8;
      border: 1px solid #1f2937;
    }

    /* Animations */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(6px) scale(0.98); }
      to { opacity: 1; transform: translateY(0) scale(1); }
    }
    .animate-fade-in {
      animation: fadeIn 0.2s ease-out forwards;
    }

    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      20%, 60% { transform: translateX(-6px); }
      40%, 80% { transform: translateX(6px); }
    }
    .animate-shake {
      animation: shake 0.35s ease-in-out;
    }
  </style>
</head>
<body class="min-h-screen flex flex-col selection:bg-amber-500/30 selection:text-amber-200">

  <!-- Toast Notification Container -->
  <div id="toastContainer" class="fixed bottom-5 right-5 z-[100] flex flex-col gap-2 pointer-events-none"></div>

  <!-- Top Navigation Bar -->
  <header class="sticky top-0 z-40 bg-[#0b0e14]/90 backdrop-blur-md border-b border-borderSubtle">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-4">
      
      <!-- Left: Logo -->
      <a href="#rankings" onclick="switchTab('overall'); return false;" class="flex items-center gap-2 shrink-0 group">
        <span class="text-xl sm:text-2xl font-black tracking-tight logo-gradient uppercase">ROYALTIERS</span>
      </a>

      <!-- Center: Navigation Links -->
      <nav class="hidden md:flex items-center gap-1 lg:gap-2">
        <button onclick="switchTab('overall')" class="px-3 py-2 rounded-lg text-sm font-medium text-slate-400 hover:text-white hover:bg-bgCard transition cursor-pointer">
          Home
        </button>
        <button onclick="switchTab('overall')" class="px-3 py-2 rounded-lg text-sm font-semibold text-white bg-bgCard border border-borderSubtle flex items-center gap-1.5 cursor-pointer">
          <svg class="w-4 h-4 text-amber-400" viewBox="0 0 24 24" fill="currentColor">
            <path d="M19 5h-2V3H7v2H5c-1.1 0-2 .9-2 2v1c0 2.55 1.92 4.63 4.39 4.94A5.01 5.01 0 0011 15.9V19H7v2h10v-2h-4v-3.1a5.01 5.01 0 003.61-2.96C19.08 12.63 21 10.55 21 8V7c0-1.1-.9-2-2-2zM5 8V7h2v3.82C5.84 10.4 5 9.3 5 8zm14 0c0 1.3-.84 2.4-2 2.82V7h2v1z"/>
          </svg>
          Rankings
        </button>

        <!-- Discords Dropdown -->
        <div class="relative" id="discordsDropdownWrapper">
          <button
            type="button"
            onclick="toggleDiscordsDropdown()"
            class="px-3 py-2 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-bgCard transition flex items-center gap-1.5 cursor-pointer"
          >
            <svg class="w-4 h-4 text-indigo-400" viewBox="0 0 24 24" fill="currentColor">
              <path d="M20.317 4.37a19.791 19.791 0 00-4.885-1.515.074.074 0 00-.079.037c-.21.375-.444.864-.608 1.25a18.27 18.27 0 00-5.487 0 12.64 12.64 0 00-.617-1.25.077.077 0 00-.079-.037A19.736 19.736 0 003.677 4.37a.07.07 0 00-.032.027C.533 9.046-.32 13.58.099 18.057a.082.082 0 00.031.057 19.9 19.9 0 005.993 3.03.078.078 0 00.084-.028c.462-.63.874-1.295 1.226-1.994.021-.041.001-.09-.041-.106a13.107 13.107 0 01-1.872-.892.077.077 0 01-.008-.128 10.2 10.2 0 00.372-.292.074.074 0 01.077-.01c3.928 1.793 8.18 1.793 12.062 0a.074.074 0 01.078.01c.12.098.246.198.373.292a.077.077 0 01-.006.127 12.299 12.299 0 01-1.873.892.077.077 0 00-.041.107c.36.698.772 1.362 1.225 1.993a.076.076 0 00.084.028 19.839 19.839 0 006.002-3.03.077.077 0 00.032-.054c.5-5.177-.838-9.674-3.549-13.66a.061.061 0 00-.031-.028z"/>
            </svg>
            Discords
            <svg class="w-3.5 h-3.5 text-slate-500" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7"/>
            </svg>
          </button>
          <div id="discordsMenu" class="hidden absolute left-0 mt-2 w-56 rounded-xl bg-bgCard border border-borderSubtle shadow-2xl py-1.5 z-50 animate-fade-in">
            <!-- Populated dynamically by JS -->
          </div>
        </div>

        <button onclick="openModal('infoModal')" class="px-3 py-2 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-bgCard transition cursor-pointer">
          API Docs
        </button>
      </nav>

      <!-- Right: Search + Settings Gear Button -->
      <div class="flex items-center gap-2.5 flex-1 md:flex-initial justify-end max-w-xs sm:max-w-sm">
        <div class="relative flex-1 sm:w-56">
          <svg class="w-4 h-4 text-slate-500 absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35M17 11A6 6 0 115 11a6 6 0 0112 0z"/>
          </svg>
          <input
            id="searchInput"
            type="text"
            placeholder="Search player..."
            oninput="renderLeaderboard()"
            onkeydown="handleSearchKeydown(event)"
            class="w-full bg-bgCard border border-borderSubtle rounded-xl pl-9 pr-8 py-2 text-sm text-white placeholder-slate-500 focus:outline-none focus:border-amber-500/60 transition"
          />
          <span class="absolute right-2.5 top-1/2 -translate-y-1/2 text-[11px] font-mono text-slate-500 bg-slate-800/80 border border-slate-700/70 rounded px-1.5 py-0.5 pointer-events-none">/</span>
        </div>

        <!-- Settings Gear Button (Opens Admin Login Mini-Modal) -->
        <button
          id="admin-settings-btn"
          type="button"
          onclick="openAdminLogin()"
          title="Admin Settings"
          aria-label="Admin Settings"
          class="inline-flex items-center justify-center w-9 h-9 rounded-xl bg-bgCard hover:bg-bgCardHover border border-borderSubtle hover:border-amber-500/50 text-slate-400 hover:text-amber-400 transition shrink-0 cursor-pointer"
        >
          <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="12" cy="12" r="3"></circle>
            <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"></path>
          </svg>
        </button>

        <!-- Active Admin Indicator (only visible while unlocked) -->
        <button
          id="adminBadge"
          type="button"
          onclick="openAdminPanel('players')"
          class="hidden items-center gap-1.5 px-2.5 py-1.5 rounded-xl bg-amber-500/15 border border-amber-500/40 text-amber-300 text-xs font-semibold hover:bg-amber-500/25 transition shrink-0 cursor-pointer"
        >
          <span class="w-2 h-2 rounded-full bg-amber-400 animate-pulse"></span>
          Admin
        </button>
      </div>
    </div>
  </header>

  <!-- Main Content -->
  <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 py-6 space-y-5">

    <!-- Gamemode Tabs -->
    <div class="overflow-x-auto pb-1">
      <div id="gamemodeTabs" class="flex items-center gap-2 min-w-max">
        <!-- Populated dynamically by JS -->
      </div>
    </div>

    <!-- Action Bar above table: ONLY Information button aligned right -->
    <div class="flex items-center justify-end">
      <button
        type="button"
        onclick="openModal('infoModal')"
        class="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-bgCard hover:bg-bgCardHover border border-borderSubtle text-sm font-medium text-slate-200 transition cursor-pointer"
      >
        <svg class="w-4 h-4 text-sky-400" viewBox="0 0 24 24" fill="currentColor">
          <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-6h2v6zm0-8h-2V7h2v2z"/>
        </svg>
        Information
      </button>
    </div>

    <!-- Leaderboard Table Card -->
    <section class="bg-bgCard border border-borderSubtle rounded-2xl overflow-hidden shadow-xl">
      <!-- Table Column Headers -->
      <div class="hidden md:grid grid-cols-12 gap-4 px-5 py-3 border-b border-borderSubtle text-[11px] font-bold uppercase tracking-wider text-slate-500 bg-[#0e131c]">
        <div class="col-span-1">#</div>
        <div class="col-span-4">Player</div>
        <div class="col-span-1 text-center">Region</div>
        <div class="col-span-6">Tiers</div>
      </div>

      <!-- Rows Container -->
      <div id="leaderboardRows" class="divide-y divide-borderSubtle/70">
        <!-- Populated dynamically by JS -->
      </div>

      <!-- Empty State -->
      <div id="emptyState" class="hidden py-14 px-6 text-center space-y-2">
        <p class="text-slate-300 font-semibold">No players found</p>
        <p class="text-xs text-slate-500">Try adjusting your search query or switching gamemode tabs.</p>
      </div>
    </section>
  </main>

  <!-- Clean Footer (No /admin hints) -->
  <footer class="border-t border-borderSubtle py-5 mt-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 flex flex-col sm:flex-row items-center justify-between gap-2 text-xs text-slate-500">
      <span>&copy; 2026 RoyalTiers. All rights reserved.</span>
      <span>Minecraft PvP Tier Rankings</span>
    </div>
  </footer>

  <!-- ==================== MODALS ==================== -->

  <!-- 1. Player Profile Mini-Modal -->
  <div id="profileModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/75 backdrop-blur-sm p-4">
    <div class="bg-bgCard border border-borderSubtle rounded-2xl w-full max-w-md shadow-2xl overflow-hidden animate-fade-in">
      <div class="flex items-center justify-between px-5 py-4 border-b border-borderSubtle bg-[#0e131c]">
        <h3 class="text-base font-bold text-white">Player Profile</h3>
        <button onclick="closeModal('profileModal')" class="text-slate-400 hover:text-white p-1 rounded-lg hover:bg-slate-800 cursor-pointer">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
        </button>
      </div>
      <div id="profileContent" class="p-5 space-y-4">
        <!-- Populated dynamically -->
      </div>
    </div>
  </div>

  <!-- 2. Information Modal -->
  <div id="infoModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/75 backdrop-blur-sm p-4">
    <div class="bg-bgCard border border-borderSubtle rounded-2xl w-full max-w-md shadow-2xl overflow-hidden animate-fade-in">
      <div class="flex items-center justify-between px-5 py-4 border-b border-borderSubtle bg-[#0e131c]">
        <h3 class="text-base font-bold text-white">RoyalTiers Information</h3>
        <button onclick="closeModal('infoModal')" class="text-slate-400 hover:text-white p-1 rounded-lg hover:bg-slate-800 cursor-pointer">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
        </button>
      </div>
      <div class="p-5 space-y-4 text-sm text-slate-300">
        <p class="text-slate-400 leading-relaxed">
          Players earn points based on their achieved tiers across each gamemode. Higher tiers grant more points toward the Overall leaderboard.
        </p>
        <div class="bg-[#0e131c] border border-borderSubtle rounded-xl p-3.5 space-y-2 text-xs">
          <div class="font-bold uppercase tracking-wider text-slate-400 mb-1">Tier Point System</div>
          <div class="grid grid-cols-2 gap-1.5">
            <span><strong class="text-amber-400">HT1:</strong> 60 pts</span>
            <span><strong class="text-amber-200">LT1:</strong> 45 pts</span>
            <span><strong class="text-sky-400">HT2:</strong> 30 pts</span>
            <span><strong class="text-sky-200">LT2:</strong> 20 pts</span>
            <span><strong class="text-emerald-400">HT3:</strong> 10 pts</span>
            <span><strong class="text-emerald-200">LT3:</strong> 6 pts</span>
            <span><strong class="text-purple-400">HT4:</strong> 4 pts</span>
            <span><strong class="text-purple-200">LT4:</strong> 3 pts</span>
            <span><strong class="text-slate-300">HT5:</strong> 2 pts</span>
            <span><strong class="text-slate-400">LT5:</strong> 1 pt</span>
          </div>
        </div>
        <div class="bg-[#0e131c] border border-borderSubtle rounded-xl p-3.5 space-y-1.5 text-xs">
          <div class="font-bold uppercase tracking-wider text-slate-400 mb-1">Combat Titles</div>
          <div><strong class="text-rose-400">Combat Grandmaster:</strong> 350+ pts</div>
          <div><strong class="text-amber-400">Combat Master:</strong> 250 – 349 pts</div>
          <div><strong class="text-fuchsia-400">Combat Ace:</strong> 100 – 249 pts</div>
          <div><strong class="text-cyan-400">Combat Specialist:</strong> 50 – 99 pts</div>
          <div><strong class="text-slate-300">Combat Cadet:</strong> 0 – 49 pts</div>
        </div>
      </div>
    </div>
  </div>

  <!-- 3. Admin Login Mini-Modal (#adminLoginModal) -->
  <div id="adminLoginModal" class="fixed inset-0 z-[60] hidden items-center justify-center bg-black/75 backdrop-blur-sm p-4">
    <div id="adminLoginCard" class="bg-bgCard border border-borderSubtle rounded-2xl w-full max-w-sm shadow-2xl overflow-hidden animate-fade-in">
      <div class="flex items-center justify-between px-5 py-4 border-b border-borderSubtle bg-[#0e131c]">
        <div class="flex items-center gap-2">
          <svg class="w-4 h-4 text-amber-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
          </svg>
          <h2 class="text-base font-bold text-white">Admin Access</h2>
        </div>
        <button onclick="closeModal('adminLoginModal')" class="text-slate-400 hover:text-white p-1 rounded-lg hover:bg-slate-800 cursor-pointer">
          <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
        </button>
      </div>
      <form onsubmit="submitAdminLogin(event)" class="p-5 space-y-4">
        <div class="space-y-1.5">
          <label for="adminPasswordInput" class="block text-xs font-semibold uppercase tracking-wider text-slate-400">Password</label>
          <div class="relative">
            <input
              id="adminPasswordInput"
              type="password"
              required
              placeholder="Enter admin password..."
              class="w-full bg-[#0e131c] border border-borderSubtle rounded-xl pl-3.5 pr-10 py-2.5 text-sm text-white placeholder-slate-500 focus:outline-none focus:border-amber-500 transition"
            />
            <button
              type="button"
              onclick="toggleAdminPasswordVisibility()"
              class="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 text-slate-400 hover:text-white transition cursor-pointer"
              aria-label="Show or hide password"
            >
              <svg id="adminEyeIcon" class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
              </svg>
            </button>
          </div>
          <p id="adminLoginError" class="hidden text-xs font-medium text-rose-400 pt-1">Incorrect password. Please try again.</p>
        </div>
        <div class="flex items-center gap-2">
          <button
            type="button"
            onclick="closeModal('adminLoginModal')"
            class="flex-1 py-2.5 rounded-xl bg-slate-800 hover:bg-slate-700 text-slate-200 font-semibold text-sm transition cursor-pointer"
          >
            Cancel
          </button>
          <button
            type="submit"
            class="flex-1 py-2.5 rounded-xl bg-amber-500 hover:bg-amber-400 text-slate-950 font-bold text-sm shadow-lg shadow-amber-500/20 transition cursor-pointer"
          >
            Unlock Admin Panel
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- 4. Admin Panel Mini-Modal (#adminPanelModal) -->
  <div id="adminPanelModal" class="fixed inset-0 z-[55] hidden items-center justify-center bg-black/75 backdrop-blur-sm p-4">
    <div class="bg-bgCard border border-borderSubtle rounded-2xl w-full max-w-2xl max-h-[88vh] flex flex-col shadow-2xl overflow-hidden animate-fade-in">
      <!-- Header -->
      <div class="flex items-center justify-between px-5 py-4 border-b border-borderSubtle bg-[#0e131c]">
        <div class="flex items-center gap-2.5">
          <span class="w-2.5 h-2.5 rounded-full bg-amber-400 animate-pulse"></span>
          <h2 class="text-base font-bold text-white">RoyalTiers Admin Panel</h2>
        </div>
        <div class="flex items-center gap-2">
          <button onclick="lockAdminMode()" class="flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-rose-500/15 hover:bg-rose-500/25 border border-rose-500/30 text-rose-300 text-xs font-semibold transition cursor-pointer">
            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/></svg>
            Lock / Logout
          </button>
          <button onclick="closeModal('adminPanelModal')" class="text-slate-400 hover:text-white p-1 rounded-lg hover:bg-slate-800 cursor-pointer">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
          </button>
        </div>
      </div>

      <!-- Admin Tabs -->
      <div class="flex items-center gap-1 px-5 py-2.5 border-b border-borderSubtle bg-[#0e131c]/60 overflow-x-auto">
        <button onclick="switchAdminTab('players')" id="adminTabBtn-players" class="px-3.5 py-1.5 rounded-lg text-xs font-semibold transition cursor-pointer">Players</button>
        <button onclick="switchAdminTab('gamemodes')" id="adminTabBtn-gamemodes" class="px-3.5 py-1.5 rounded-lg text-xs font-semibold transition cursor-pointer">Gamemodes</button>
        <button onclick="switchAdminTab('discords')" id="adminTabBtn-discords" class="px-3.5 py-1.5 rounded-lg text-xs font-semibold transition cursor-pointer">Discords</button>
        <button onclick="switchAdminTab('data')" id="adminTabBtn-data" class="px-3.5 py-1.5 rounded-lg text-xs font-semibold transition cursor-pointer">Data &amp; Security</button>
      </div>

      <!-- Tab Bodies -->
      <div class="flex-1 overflow-y-auto p-5 space-y-5">

        <!-- TAB: Players -->
        <div id="adminTab-players" class="space-y-4">
          <div class="flex items-center justify-between">
            <h3 class="text-sm font-bold text-white">Manage Players &amp; Tiers</h3>
            <button onclick="openPlayerEditor()" class="px-3.5 py-1.5 rounded-lg bg-amber-500 hover:bg-amber-400 text-slate-950 font-bold text-xs transition cursor-pointer">
              + Add Player
            </button>
          </div>
          <div id="adminPlayersList" class="space-y-2">
            <!-- Populated dynamically -->
          </div>
        </div>

        <!-- TAB: Gamemodes -->
        <div id="adminTab-gamemodes" class="hidden space-y-4">
          <form onsubmit="addGamemode(event)" class="bg-[#0e131c] border border-borderSubtle rounded-xl p-4 space-y-3">
            <div class="text-xs font-bold uppercase tracking-wider text-slate-400">Add New Gamemode</div>
            <div class="flex flex-col sm:flex-row gap-2.5">
              <input id="newGmName" type="text" required placeholder="e.g. Crystal, Mace, Axe..." class="flex-1 bg-bgCard border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white placeholder-slate-500 focus:outline-none focus:border-amber-500" />
              <select id="newGmIcon" class="bg-bgCard border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white focus:outline-none focus:border-amber-500">
                <option value="sword">Sword Icon</option>
                <option value="uhc">Heart Icon</option>
                <option value="og_vanilla">Golden Apple Icon</option>
                <option value="vanilla">End Crystal Icon</option>
                <option value="spearmace">SpearMace Icon</option>
                <option value="smp_cart">Minecart Icon</option>
                <option value="iron_pot">Iron Pot Icon</option>
                <option value="smp_spear">SMP Spear Icon</option>
              </select>
              <button type="submit" class="px-4 py-2 rounded-lg bg-amber-500 hover:bg-amber-400 text-slate-950 font-bold text-xs transition cursor-pointer whitespace-nowrap">Add</button>
            </div>
          </form>
          <div id="adminGamemodesList" class="space-y-2">
            <!-- Populated dynamically -->
          </div>
        </div>

        <!-- TAB: Discords -->
        <div id="adminTab-discords" class="hidden space-y-4">
          <form onsubmit="addDiscordLink(event)" class="bg-[#0e131c] border border-borderSubtle rounded-xl p-4 space-y-3">
            <div class="text-xs font-bold uppercase tracking-wider text-slate-400">Add Discord Server Link</div>
            <div class="flex flex-col sm:flex-row gap-2.5">
              <input id="newDiscordName" type="text" required placeholder="Server Name (e.g. Main Discord)" class="flex-1 bg-bgCard border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white placeholder-slate-500 focus:outline-none focus:border-amber-500" />
              <input id="newDiscordUrl" type="url" required placeholder="https://discord.gg/..." class="flex-1 bg-bgCard border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white placeholder-slate-500 focus:outline-none focus:border-amber-500" />
              <button type="submit" class="px-4 py-2 rounded-lg bg-indigo-500 hover:bg-indigo-400 text-white font-bold text-xs transition cursor-pointer whitespace-nowrap">Add Link</button>
            </div>
          </form>
          <div id="adminDiscordsList" class="space-y-2">
            <!-- Populated dynamically -->
          </div>
        </div>

        <!-- TAB: Data & Security -->
        <div id="adminTab-data" class="hidden space-y-4">
          <form onsubmit="changeAdminPassword(event)" class="bg-[#0e131c] border border-borderSubtle rounded-xl p-4 space-y-3">
            <div class="text-xs font-bold uppercase tracking-wider text-slate-400">Change Admin Password</div>
            <div class="flex flex-col sm:flex-row gap-2.5">
              <input id="newAdminPasswordInput" type="password" required minlength="4" placeholder="Enter new admin password..." class="flex-1 bg-bgCard border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white placeholder-slate-500 focus:outline-none focus:border-amber-500" />
              <button type="submit" class="px-4 py-2 rounded-lg bg-amber-500 hover:bg-amber-400 text-slate-950 font-bold text-xs transition cursor-pointer whitespace-nowrap">Update Password</button>
            </div>
          </form>

          <div class="bg-[#0e131c] border border-borderSubtle rounded-xl p-4 space-y-3">
            <div class="text-xs font-bold uppercase tracking-wider text-slate-400">Backup &amp; Restore Data</div>
            <div class="flex flex-wrap gap-2.5">
              <button onclick="exportData()" class="px-4 py-2 rounded-lg bg-sky-500/20 hover:bg-sky-500/30 border border-sky-500/40 text-sky-300 text-xs font-semibold transition cursor-pointer">Export JSON</button>
              <label class="px-4 py-2 rounded-lg bg-emerald-500/20 hover:bg-emerald-500/30 border border-emerald-500/40 text-emerald-300 text-xs font-semibold transition cursor-pointer">
                Import JSON
                <input type="file" accept=".json" onchange="importData(event)" class="hidden" />
              </label>
              <button onclick="resetToDefaults()" class="px-4 py-2 rounded-lg bg-rose-500/20 hover:bg-rose-500/30 border border-rose-500/40 text-rose-300 text-xs font-semibold transition cursor-pointer">Reset to Default</button>
            </div>
          </div>
        </div>

      </div>
    </div>
  </div>

  <!-- 5. Add / Edit Player Modal -->
  <div id="playerModal" class="fixed inset-0 z-[65] hidden items-center justify-center bg-black/75 backdrop-blur-sm p-4">
    <div class="bg-bgCard border border-borderSubtle rounded-2xl w-full max-w-lg max-h-[88vh] flex flex-col shadow-2xl overflow-hidden animate-fade-in">
      <div class="flex items-center justify-between px-5 py-4 border-b border-borderSubtle bg-[#0e131c]">
        <h3 id="playerModalTitle" class="text-base font-bold text-white">Add Player</h3>
        <button onclick="closeModal('playerModal')" class="text-slate-400 hover:text-white p-1 rounded-lg hover:bg-slate-800 cursor-pointer">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
        </button>
      </div>
      <form onsubmit="savePlayerForm(event)" class="flex-1 overflow-y-auto p-5 space-y-4">
        <input type="hidden" id="editPlayerId" />
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
          <div class="sm:col-span-2 space-y-1">
            <label class="text-xs font-semibold uppercase tracking-wider text-slate-400">Minecraft Username</label>
            <input id="playerNameInput" type="text" required placeholder="e.g. ItzRealMe" class="w-full bg-[#0e131c] border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white focus:outline-none focus:border-amber-500" />
          </div>
          <div class="space-y-1">
            <label class="text-xs font-semibold uppercase tracking-wider text-slate-400">Region</label>
            <select id="playerRegionInput" class="w-full bg-[#0e131c] border border-borderSubtle rounded-lg px-3 py-2 text-sm text-white focus:outline-none focus:border-amber-500">
              <option value="NA">NA</option>
              <option value="EU">EU</option>
              <option value="AS">AS</option>
              <option value="SA">SA</option>
              <option value="OC">OC</option>
              <option value="AF">AF</option>
            </select>
          </div>
        </div>
        <div class="space-y-2">
          <div class="text-xs font-semibold uppercase tracking-wider text-slate-400">Assign Tiers</div>
          <div id="playerTiersInputs" class="grid grid-cols-2 sm:grid-cols-3 gap-2.5">
            <!-- Populated dynamically -->
          </div>
        </div>
        <div class="flex items-center justify-end gap-2 pt-3 border-t border-borderSubtle">
          <button type="button" onclick="closeModal('playerModal')" class="px-4 py-2 rounded-lg bg-slate-800 hover:bg-slate-700 text-slate-200 text-xs font-semibold cursor-pointer">Cancel</button>
          <button type="submit" class="px-4 py-2 rounded-lg bg-amber-500 hover:bg-amber-400 text-slate-950 text-xs font-bold cursor-pointer">Save Player</button>
        </div>
      </form>
    </div>
  </div>

  <!-- ==================== JAVASCRIPT ==================== -->
  <script>
    // ---------- INLINE SVG ICONS FOR GAMEMODES ----------
    const GAMEMODE_ICONS = {
      overall: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="#facc15"><path d="M19 5h-2V3H7v2H5c-1.1 0-2 .9-2 2v1c0 2.55 1.92 4.63 4.39 4.94A5.01 5.01 0 0011 15.9V19H7v2h10v-2h-4v-3.1a5.01 5.01 0 003.61-2.96C19.08 12.63 21 10.55 21 8V7c0-1.1-.9-2-2-2z"/></svg>`,
      uhc: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><path d="M12 21.2c-.4 0-.8-.15-1.1-.43C6.1 16.4 2.5 13.05 2.5 8.95 2.5 5.95 4.85 3.6 7.8 3.6c1.65 0 3.25.75 4.2 1.98.95-1.23 2.55-1.98 4.2-1.98 2.95 0 5.3 2.35 5.3 5.35 0 4.1-3.6 7.45-8.4 11.82-.3.28-.7.43-1.1.43z" fill="#dc3c3c"/><path d="M8.3 9.2c1.1 2.2 2.4 3.4 3.7 3.9 1.3-.5 2.6-1.7 3.7-3.9" stroke="#7f1d1d" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"/></svg>`,
      og_vanilla: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><path d="M12.3 5.6c.4-1.6 1.7-2.8 3.4-3.1.2 1.6-.6 3.1-2 3.8" stroke="#65a30d" stroke-width="2.2" stroke-linecap="round"/><path d="M12 6.2V3.8" stroke="#78350f" stroke-width="2.1" stroke-linecap="round"/><path d="M12 7.1c-1.5-1.1-3.6-1.3-5.4-.3-2.1 1.2-3 4.1-2.3 7.5.6 2.8 2.1 5.6 4.2 6.7 1.1.6 2.1.4 3.5.4s2.4.2 3.5-.4c2.1-1.1 3.6-3.9 4.2-6.7.7-3.4-.2-6.3-2.3-7.5-1.8-1-3.9-.8-5.4.3z" fill="#fbcb4c"/><path d="M7.3 9.1c-.9 1.3-1.1 3.1-.7 5" stroke="#fde68a" stroke-width="1.5" stroke-linecap="round" opacity="0.75"/></svg>`,
      sword: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><path d="M14.9 6.2L19.6 3l.9.9-3.2 4.7-5.8 5.8-2.4-2.4 5.8-5.8z" fill="#67c5e8"/><path d="M19.6 3l.9.9-2.1 2.7-1.5-1.5L19.6 3z" fill="#bae6fd"/><path d="M7.2 11.4l5.4 5.4-1.4 1.4-5.4-5.4 1.4-1.4z" fill="#2b8ac4"/><path d="M7.7 14.9l1.4 1.4-3.7 3.7-2.2.7.7-2.2 3.8-3.6z" fill="#38bdf8"/></svg>`,
      spearmace: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><path d="M5.2 18.8L16.3 7.7" stroke="#b9a8f5" stroke-width="2.7" stroke-linecap="round"/><path d="M14.3 6.3l4.9-2.4 1.1 1.1-2.4 4.9-3.2.4-.8-3.2z" fill="#6e6499"/><path d="M16.1 6.1l3.1-1.5-1.5 3.1-1.9.2-.3-1.9z" fill="#c4b5fd"/><path d="M4.6 19.4l2.1-2.1" stroke="#8b7ad1" stroke-width="2.5" stroke-linecap="round"/></svg>`,
      vanilla: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><polygon points="12,2.4 20.3,7.2 20.3,16.8 12,21.6 3.7,16.8 3.7,7.2" stroke="#f1f5f9" stroke-width="2.3" stroke-linejoin="round" fill="#181c26"/><polygon points="12,6.4 16.8,9.2 16.8,14.8 12,17.6 7.2,14.8 7.2,9.2" fill="#c084fc"/><polygon points="12,6.4 16.8,9.2 12,12 7.2,9.2" fill="#e9d5ff" opacity="0.75"/><path d="M12 2.4v4M20.3 7.2l-3.5 2M20.3 16.8l-3.5-2M12 21.6v-4M3.7 16.8l3.5-2M3.7 7.2l3.5 2" stroke="#e2e8f0" stroke-width="1.3" opacity="0.85"/></svg>`,
      smp_cart: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><polygon points="12,3.5 19.8,8 12,12.5 4.2,8" fill="#52565e"/><polygon points="4.2,8 12,12.5 12,15.4 4.2,10.9" fill="#3a3e45"/><polygon points="19.8,8 12,12.5 12,15.4 19.8,10.9" fill="#6b707a"/><polygon points="4.2,11.3 12,15.8 12,20.8 4.2,16.3" fill="#9ca3af"/><polygon points="19.8,11.3 12,15.8 12,20.8 19.8,16.3" fill="#6b7280"/><polygon points="12,9.8 17.4,12.9 12,16 6.6,12.9" fill="#d1d5db" opacity="0.35"/></svg>`,
      iron_pot: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><path d="M8.5 4h7l1.2 2.6 3.1 1.4-1.5 3.6-1.8-.8V20H7.3v-10.8l-1.8.8-1.5-3.6 3.1-1.4L8.5 4z" fill="#e5e7eb" stroke="#9ca3af" stroke-width="1.1" stroke-linejoin="round"/><path d="M12 10.6c1.4 0 2.5 1.1 2.5 2.5 0 1.9-2.5 3.9-2.5 3.9s-2.5-2-2.5-3.9c0-1.4 1.1-2.5 2.5-2.5z" fill="#d14b6a"/><circle cx="12" cy="8.4" r="1.1" fill="#4b5563"/></svg>`,
      smp_spear: `<svg class="w-4 h-4" viewBox="0 0 24 24" fill="none"><path d="M4.5 19.5L15.9 8.1" stroke="#3b82f6" stroke-width="2.9" stroke-linecap="round"/><path d="M13.9 6.6l5.6-2.7 1.2 1.2-2.7 5.6-3.5.4-.6-3.5z" fill="#0284c7"/><path d="M15.8 6.4l3.7-1.8-1.8 3.7-2.2.2-.3-2.1z" fill="#38bdf8"/><path d="M4 20l2.3-2.3" stroke="#1d4ed8" stroke-width="2.7" stroke-linecap="round"/></svg>`
    };
    // ---------- TIER POINTS & STYLES ----------
    const TIER_ORDER = ['HT1', 'LT1', 'HT2', 'LT2', 'HT3', 'LT3', 'HT4', 'LT4', 'HT5', 'LT5'];
    const TIER_POINTS = { HT1: 60, LT1: 45, HT2: 30, LT2: 20, HT3: 10, LT3: 6, HT4: 4, LT4: 3, HT5: 2, LT5: 1 };
    const TIER_COLORS = {
      HT1: 'bg-amber-500/20 text-amber-300 border-amber-500/40',
      LT1: 'bg-amber-400/15 text-amber-200 border-amber-400/30',
      HT2: 'bg-sky-500/20 text-sky-300 border-sky-500/40',
      LT2: 'bg-sky-400/15 text-sky-200 border-sky-400/30',
      HT3: 'bg-emerald-500/20 text-emerald-300 border-emerald-500/40',
      LT3: 'bg-emerald-400/15 text-emerald-200 border-emerald-400/30',
      HT4: 'bg-purple-500/20 text-purple-300 border-purple-500/40',
      LT4: 'bg-purple-400/15 text-purple-200 border-purple-400/30',
      HT5: 'bg-slate-600/30 text-slate-200 border-slate-500/40',
      LT5: 'bg-slate-700/30 text-slate-400 border-slate-600/40'
    };
    const REGION_COLORS = {
      NA: 'bg-rose-500/20 text-rose-300 border-rose-500/30',
      EU: 'bg-emerald-500/20 text-emerald-300 border-emerald-500/30',
      AS: 'bg-sky-500/20 text-sky-300 border-sky-500/30',
      SA: 'bg-amber-500/20 text-amber-300 border-amber-500/30',
      OC: 'bg-indigo-500/20 text-indigo-300 border-indigo-500/30',
      AF: 'bg-orange-500/20 text-orange-300 border-orange-500/30'
    };

    // ---------- DEFAULT DATA ----------
    const DEFAULT_GAMEMODES = [
      { id: 'uhc', name: 'UHC', icon: 'uhc' },
      { id: 'og_vanilla', name: 'OG Vanilla', icon: 'og_vanilla' },
      { id: 'sword', name: 'Sword', icon: 'sword' },
      { id: 'spearmace', name: 'SpearMace', icon: 'spearmace' },
      { id: 'vanilla', name: 'Vanilla', icon: 'vanilla' },
      { id: 'smp_cart', name: 'SMP Cart', icon: 'smp_cart' },
      { id: 'iron_pot', name: 'Iron Pot', icon: 'iron_pot' },
      { id: 'smp_spear', name: 'SMP Spear', icon: 'smp_spear' }
    ];

    const DEFAULT_PLAYERS = [
      { id: 'p1', name: 'ItzRealMe', region: 'NA', tiers: { uhc: 'LT2', og_vanilla: 'HT1', sword: 'HT3', spearmace: 'LT2', vanilla: 'HT1', smp_cart: 'HT1', iron_pot: 'HT1', smp_spear: 'LT2' } },
      { id: 'p2', name: 'coldified', region: 'EU', tiers: { uhc: 'HT1', og_vanilla: 'LT1', sword: 'LT1', spearmace: 'LT1', vanilla: 'LT3', smp_cart: 'HT1', iron_pot: 'LT2', smp_spear: 'LT1' } },
      { id: 'p3', name: 'Swight', region: 'NA', tiers: { uhc: 'HT1', og_vanilla: 'HT2', sword: 'LT2', spearmace: 'LT2', vanilla: 'LT2', smp_cart: 'HT1', iron_pot: 'LT2', smp_spear: 'HT1' } },
      { id: 'p4', name: 'janekv', region: 'EU', tiers: { uhc: 'LT2', og_vanilla: 'HT1', sword: 'HT2', spearmace: 'LT3', vanilla: 'HT4', smp_cart: 'HT1', iron_pot: 'HT1', smp_spear: 'LT2' } },
      { id: 'p5', name: 'Kylaz', region: 'NA', tiers: { uhc: 'LT3', og_vanilla: 'HT1', sword: 'HT1', spearmace: 'LT3', vanilla: 'LT3', smp_cart: 'LT2', iron_pot: 'HT1', smp_spear: 'LT2' } },
      { id: 'p6', name: 'BlvckWlf', region: 'EU', tiers: { uhc: 'HT1', og_vanilla: 'HT2', sword: 'HT3', spearmace: 'LT3', vanilla: 'LT3', smp_cart: 'HT1', iron_pot: 'HT2', smp_spear: 'LT2' } }
    ];

    const DEFAULT_DISCORDS = [
      { id: 'd1', name: 'RoyalTiers Main', url: 'https://discord.gg/royaltiers' },
      { id: 'd2', name: 'RoyalTiers Testing', url: 'https://discord.gg/royaltiers-test' }
    ];

    // ---------- STATE (with LocalStorage persistence) ----------
    let gamemodes = JSON.parse(localStorage.getItem('royaltiers_gamemodes')) || JSON.parse(JSON.stringify(DEFAULT_GAMEMODES));
    let players = JSON.parse(localStorage.getItem('royaltiers_players')) || JSON.parse(JSON.stringify(DEFAULT_PLAYERS));
    let discords = JSON.parse(localStorage.getItem('royaltiers_discords')) || JSON.parse(JSON.stringify(DEFAULT_DISCORDS));
    let adminPassword = localStorage.getItem('royaltiers_admin_password') || 'royal123';
    let activeTab = 'overall';
    let adminMode = false;
    let secretKeyBuffer = '';

    function saveState() {
      localStorage.setItem('royaltiers_gamemodes', JSON.stringify(gamemodes));
      localStorage.setItem('royaltiers_players', JSON.stringify(players));
      localStorage.setItem('royaltiers_discords', JSON.stringify(discords));
      localStorage.setItem('royaltiers_admin_password', adminPassword);
    }

    // ---------- CALCULATIONS ----------
    function getPlayerPoints(player) {
      return gamemodes.reduce((sum, gm) => {
        const t = player.tiers?.[gm.id];
        return sum + (TIER_POINTS[t] || 0);
      }, 0);
    }

    function getCombatTitle(pts) {
      if (pts >= 350) return { label: 'Combat Grandmaster', color: 'text-rose-400' };
      if (pts >= 250) return { label: 'Combat Master', color: 'text-amber-400' };
      if (pts >= 100) return { label: 'Combat Ace', color: 'text-fuchsia-400' };
      if (pts >= 50) return { label: 'Combat Specialist', color: 'text-cyan-400' };
      return { label: 'Combat Cadet', color: 'text-slate-400' };
    }

    // ---------- RENDERING ----------
    function renderDiscords() {
      const menu = document.getElementById('discordsMenu');
      if (!discords.length) {
        menu.innerHTML = `<div class="px-3 py-2 text-xs text-slate-500">No Discord links added</div>`;
        return;
      }
      menu.innerHTML = discords.map(d => `
        <a href="${escapeAttr(d.url)}" target="_blank" rel="noopener noreferrer" class="flex items-center justify-between px-3.5 py-2 text-sm text-slate-200 hover:bg-bgCardHover hover:text-white transition">
          <span>${escapeHtml(d.name)}</span>
          <svg class="w-3.5 h-3.5 text-slate-500" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14"/></svg>
        </a>
      `).join('');
    }

    function toggleDiscordsDropdown() {
      document.getElementById('discordsMenu').classList.toggle('hidden');
    }

    document.addEventListener('click', (e) => {
      const wrap = document.getElementById('discordsDropdownWrapper');
      if (wrap && !wrap.contains(e.target)) {
        document.getElementById('discordsMenu').classList.add('hidden');
      }
    });

    function renderTabs() {
      const container = document.getElementById('gamemodeTabs');
      const allTabs = [{ id: 'overall', name: 'Overall', icon: 'overall' }, ...gamemodes];
      container.innerHTML = allTabs.map(tab => {
        const isActive = activeTab === tab.id;
        return `
          <button
            type="button"
            onclick="switchTab('${escapeAttr(tab.id)}')"
            class="flex flex-col items-center justify-center min-w-[82px] px-3.5 py-2.5 rounded-t-xl border-b-2 transition cursor-pointer ${
              isActive
                ? 'bg-bgCard border-amber-400 text-white shadow-sm'
                : 'bg-[#0e131c]/70 border-transparent text-slate-400 hover:text-slate-200 hover:bg-bgCard/60'
            }"
          >
            <span class="mb-1">${GAMEMODE_ICONS[tab.icon] || GAMEMODE_ICONS.sword}</span>
            <span class="text-xs font-semibold whitespace-nowrap">${escapeHtml(tab.name)}</span>
          </button>
        `;
      }).join('');
    }

    function switchTab(tabId) {
      activeTab = tabId;
      renderTabs();
      renderLeaderboard();
    }

    function renderLeaderboard() {
      const query = document.getElementById('searchInput').value.trim().toLowerCase();
      const rowsEl = document.getElementById('leaderboardRows');
      const emptyEl = document.getElementById('emptyState');

      let filtered = players.filter(p => p.name.toLowerCase().includes(query));

      if (activeTab === 'overall') {
        filtered.sort((a, b) => getPlayerPoints(b) - getPlayerPoints(a));
      } else {
        filtered = filtered.filter(p => p.tiers?.[activeTab]);
        filtered.sort((a, b) => {
          const idxA = TIER_ORDER.indexOf(a.tiers[activeTab]);
          const idxB = TIER_ORDER.indexOf(b.tiers[activeTab]);
          return (idxA === -1 ? 99 : idxA) - (idxB === -1 ? 99 : idxB);
        });
      }

      if (!filtered.length) {
        rowsEl.innerHTML = '';
        emptyEl.classList.remove('hidden');
        return;
      }
      emptyEl.classList.add('hidden');

      rowsEl.innerHTML = filtered.map((p, index) => {
        const rank = index + 1;
        const pts = getPlayerPoints(p);
        const title = getCombatTitle(pts);
        const rankClass = rank === 1 ? 'rank-1' : rank === 2 ? 'rank-2' : rank === 3 ? 'rank-3' : 'rank-other';
        const regionStyle = REGION_COLORS[p.region] || 'bg-slate-700/30 text-slate-300 border-slate-600/40';
        const avatarUrl = `https://mc-heads.net/avatar/${encodeURIComponent(p.name)}/48`;
        const fallbackUrl = `https://placehold.co/48x48/1f2937/94a3b8?text=${encodeURIComponent(p.name.charAt(0).toUpperCase())}`;

        const tierPills = (activeTab === 'overall' ? gamemodes : gamemodes.filter(g => g.id === activeTab)).map(gm => {
          const t = p.tiers?.[gm.id];
          if (!t) {
            return `
              <div class="flex flex-col items-center gap-1 opacity-30" title="${escapeAttr(gm.name)}: Unranked">
                <div class="w-7 h-7 rounded-full border border-dashed border-slate-600 flex items-center justify-center">
                  <span class="w-1.5 h-1.5 rounded-full bg-slate-600"></span>
                </div>
                <span class="text-[10px] font-bold px-1.5 py-0.5 rounded bg-slate-800 text-slate-500">-</span>
              </div>
            `;
          }
          const tStyle = TIER_COLORS[t] || 'bg-slate-700 text-white border-slate-600';
          return `
            <div class="flex flex-col items-center gap-1" title="${escapeAttr(gm.name)}: ${t}">
              <div class="w-7 h-7 rounded-full bg-[#0e131c] border border-borderSubtle flex items-center justify-center">
                ${GAMEMODE_ICONS[gm.icon] || GAMEMODE_ICONS.sword}
              </div>
              <span class="text-[10px] font-bold px-1.5 py-0.5 rounded border ${tStyle}">${t}</span>
            </div>
          `;
        }).join('');

        return `
          <div
            onclick="openPlayerProfile('${escapeAttr(p.id)}')"
            class="grid grid-cols-1 md:grid-cols-12 gap-3 md:gap-4 px-4 sm:px-5 py-3.5 items-center hover:bg-bgCardHover transition cursor-pointer"
          >
            <!-- Rank & Player -->
            <div class="md:col-span-5 flex items-center gap-3">
              <div class="w-11 h-10 rounded-lg font-black text-base flex items-center justify-center shrink-0 ${rankClass}">
                ${rank}.
              </div>
              <img
                src="${avatarUrl}"
                onerror="this.onerror=null;this.src='${fallbackUrl}';"
                alt="${escapeAttr(p.name)}"
                class="w-10 h-10 rounded-lg border border-borderSubtle bg-[#0e131c] shrink-0"
              />
              <div class="min-w-0">
                <div class="text-sm sm:text-base font-bold text-white truncate">${escapeHtml(p.name)}</div>
                <div class="text-xs flex items-center gap-1.5">
                  <span class="font-semibold ${title.color}">${title.label}</span>
                  <span class="text-slate-500">(${pts} points)</span>
                </div>
              </div>
            </div>

            <!-- Region -->
            <div class="md:col-span-1 flex md:justify-center">
              <span class="text-[11px] font-bold px-2.5 py-1 rounded-md border ${regionStyle}">${escapeHtml(p.region)}</span>
            </div>

            <!-- Tiers -->
            <div class="md:col-span-6 flex items-center gap-2 overflow-x-auto pb-1 md:pb-0">
              ${tierPills}
            </div>
          </div>
        `;
      }).join('');
    }

    function openPlayerProfile(playerId) {
      const p = players.find(item => item.id === playerId);
      if (!p) return;
      const pts = getPlayerPoints(p);
      const title = getCombatTitle(pts);
      const avatarUrl = `https://mc-heads.net/avatar/${encodeURIComponent(p.name)}/64`;
      const fallbackUrl = `https://placehold.co/64x64/1f2937/94a3b8?text=${encodeURIComponent(p.name.charAt(0).toUpperCase())}`;

      document.getElementById('profileContent').innerHTML = `
        <div class="flex items-center gap-4">
          <img src="${avatarUrl}" onerror="this.onerror=null;this.src='${fallbackUrl}';" class="w-16 h-16 rounded-xl border border-borderSubtle bg-[#0e131c]" />
          <div>
            <h4 class="text-xl font-black text-white">${escapeHtml(p.name)}</h4>
            <p class="text-sm font-semibold ${title.color}">${title.label}</p>
            <div class="flex items-center gap-2 mt-1 text-xs text-slate-400">
              <span>${pts} total points</span>
              <span>&bull;</span>
              <span>Region: <strong class="text-white">${escapeHtml(p.region)}</strong></span>
            </div>
          </div>
        </div>
        <div class="grid grid-cols-2 sm:grid-cols-4 gap-2 pt-2">
          ${gamemodes.map(gm => {
            const t = p.tiers?.[gm.id];
            const style = t ? (TIER_COLORS[t] || 'bg-slate-700 text-white border-slate-600') : 'bg-[#0e131c] text-slate-500 border-borderSubtle';
            return `
              <div class="bg-[#0e131c] border border-borderSubtle rounded-xl p-2.5 flex flex-col items-center gap-1.5">
                ${GAMEMODE_ICONS[gm.icon] || GAMEMODE_ICONS.sword}
                <span class="text-[11px] font-medium text-slate-300 truncate max-w-full">${escapeHtml(gm.name)}</span>
                <span class="text-[11px] font-bold px-2 py-0.5 rounded border ${style}">${t || '-'}</span>
              </div>
            `;
          }).join('')}
        </div>
      `;
      openModal('profileModal');
    }

    // ---------- ADMIN LOGIN & PANEL ----------
    function openAdminLogin() {
      if (adminMode) {
        openAdminPanel('players');
        return;
      }
      const input = document.getElementById('adminPasswordInput');
      const errorEl = document.getElementById('adminLoginError');
      input.value = '';
      input.type = 'password';
      errorEl.classList.add('hidden');
      openModal('adminLoginModal');
      setTimeout(() => input.focus(), 100);
    }

    function toggleAdminPasswordVisibility() {
      const input = document.getElementById('adminPasswordInput');
      const icon = document.getElementById('adminEyeIcon');
      if (input.type === 'password') {
        input.type = 'text';
        icon.innerHTML = `<path stroke-linecap="round" stroke-linejoin="round" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21"/>`;
      } else {
        input.type = 'password';
        icon.innerHTML = `<path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>`;
      }
    }

    function submitAdminLogin(e) {
      e.preventDefault();
      const input = document.getElementById('adminPasswordInput');
      const errorEl = document.getElementById('adminLoginError');
      const card = document.getElementById('adminLoginCard');

      if (input.value === adminPassword) {
        errorEl.classList.add('hidden');
        closeModal('adminLoginModal');
        adminMode = true;
        const badge = document.getElementById('adminBadge');
        badge.classList.remove('hidden');
        badge.classList.add('flex');
        openAdminPanel('players');
        showToast('Admin Panel unlocked', 'success');
      } else {
        errorEl.classList.remove('hidden');
        card.classList.remove('animate-shake');
        void card.offsetWidth;
        card.classList.add('animate-shake');
        input.select();
      }
    }

    function lockAdminMode() {
      adminMode = false;
      const badge = document.getElementById('adminBadge');
      badge.classList.add('hidden');
      badge.classList.remove('flex');
      closeModal('adminPanelModal');
      showToast('Admin Panel locked', 'info');
    }

    function openAdminPanel(tab = 'players') {
      switchAdminTab(tab);
      renderAdminLists();
      openModal('adminPanelModal');
    }

    function switchAdminTab(tab) {
      ['players', 'gamemodes', 'discords', 'data'].forEach(t => {
        document.getElementById(`adminTab-${t}`).classList.toggle('hidden', t !== tab);
        const btn = document.getElementById(`adminTabBtn-${t}`);
        if (t === tab) {
          btn.className = 'px-3.5 py-1.5 rounded-lg text-xs font-bold bg-amber-500 text-slate-950 transition cursor-pointer';
        } else {
          btn.className = 'px-3.5 py-1.5 rounded-lg text-xs font-semibold text-slate-400 hover:text-white hover:bg-slate-800 transition cursor-pointer';
        }
      });
    }

    function renderAdminLists() {
      // Players
      document.getElementById('adminPlayersList').innerHTML = players.map(p => `
        <div class="flex items-center justify-between gap-3 bg-[#0e131c] border border-borderSubtle rounded-xl px-3.5 py-2.5">
          <div class="flex items-center gap-3 min-w-0">
            <img src="https://mc-heads.net/avatar/${encodeURIComponent(p.name)}/32" onerror="this.onerror=null;this.src='https://placehold.co/32x32/1f2937/94a3b8?text=${encodeURIComponent(p.name.charAt(0))}';" class="w-8 h-8 rounded-lg border border-borderSubtle" />
            <div class="min-w-0">
              <div class="text-sm font-bold text-white truncate">${escapeHtml(p.name)}</div>
              <div class="text-[11px] text-slate-400">${escapeHtml(p.region)} &bull; ${getPlayerPoints(p)} pts</div>
            </div>
          </div>
          <div class="flex items-center gap-1.5 shrink-0">
            <button onclick="openPlayerEditor('${escapeAttr(p.id)}')" class="px-2.5 py-1 rounded-lg bg-slate-800 hover:bg-slate-700 text-xs font-semibold text-sky-300 cursor-pointer">Edit</button>
            <button onclick="deletePlayer('${escapeAttr(p.id)}')" class="px-2.5 py-1 rounded-lg bg-rose-500/15 hover:bg-rose-500/25 text-xs font-semibold text-rose-300 cursor-pointer">Delete</button>
          </div>
        </div>
      `).join('');

      // Gamemodes
      document.getElementById('adminGamemodesList').innerHTML = gamemodes.map(gm => `
        <div class="flex items-center justify-between gap-3 bg-[#0e131c] border border-borderSubtle rounded-xl px-3.5 py-2.5">
          <div class="flex items-center gap-2.5 flex-1 min-w-0">
            <span>${GAMEMODE_ICONS[gm.icon] || GAMEMODE_ICONS.sword}</span>
            <input type="text" value="${escapeAttr(gm.name)}" onchange="renameGamemode('${escapeAttr(gm.id)}', this.value)" class="flex-1 bg-transparent border border-transparent focus:border-amber-500 rounded px-2 py-1 text-sm font-semibold text-white focus:outline-none" />
          </div>
          <button onclick="deleteGamemode('${escapeAttr(gm.id)}')" class="px-2.5 py-1 rounded-lg bg-rose-500/15 hover:bg-rose-500/25 text-xs font-semibold text-rose-300 cursor-pointer">Delete</button>
        </div>
      `).join('');

      // Discords
      document.getElementById('adminDiscordsList').innerHTML = discords.map(d => `
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2 bg-[#0e131c] border border-borderSubtle rounded-xl px-3.5 py-2.5">
          <div class="min-w-0">
            <div class="text-sm font-bold text-white truncate">${escapeHtml(d.name)}</div>
            <div class="text-xs text-indigo-400 truncate">${escapeHtml(d.url)}</div>
          </div>
          <button onclick="deleteDiscordLink('${escapeAttr(d.id)}')" class="px-2.5 py-1 rounded-lg bg-rose-500/15 hover:bg-rose-500/25 text-xs font-semibold text-rose-300 cursor-pointer self-start sm:self-center">Delete</button>
        </div>
      `).join('');
    }

    // ---------- ADMIN CRUD ACTIONS ----------
    function openPlayerEditor(playerId = null) {
      const p = playerId ? players.find(x => x.id === playerId) : null;
      document.getElementById('playerModalTitle').textContent = p ? `Edit ${p.name}` : 'Add Player';
      document.getElementById('editPlayerId').value = p ? p.id : '';
      document.getElementById('playerNameInput').value = p ? p.name : '';
      document.getElementById('playerRegionInput').value = p ? p.region : 'NA';

      document.getElementById('playerTiersInputs').innerHTML = gamemodes.map(gm => {
        const val = p?.tiers?.[gm.id] || '';
        return `
          <div class="bg-[#0e131c] border border-borderSubtle rounded-lg p-2 space-y-1">
            <div class="flex items-center gap-1.5 text-xs font-medium text-slate-300 truncate">
              ${GAMEMODE_ICONS[gm.icon] || GAMEMODE_ICONS.sword}
              <span class="truncate">${escapeHtml(gm.name)}</span>
            </div>
            <select data-gm-id="${escapeAttr(gm.id)}" class="w-full bg-bgCard border border-borderSubtle rounded px-2 py-1 text-xs text-white focus:outline-none focus:border-amber-500">
              <option value="">None</option>
              ${TIER_ORDER.map(t => `<option value="${t}" ${val === t ? 'selected' : ''}>${t}</option>`).join('')}
            </select>
          </div>
        `;
      }).join('');

      openModal('playerModal');
    }

    function savePlayerForm(e) {
      e.preventDefault();
      const id = document.getElementById('editPlayerId').value;
      const name = document.getElementById('playerNameInput').value.trim();
      const region = document.getElementById('playerRegionInput').value;
      if (!name) return;

      const tiers = {};
      document.querySelectorAll('#playerTiersInputs select').forEach(sel => {
        if (sel.value) tiers[sel.dataset.gmId] = sel.value;
      });

      if (id) {
        const idx = players.findIndex(p => p.id === id);
        if (idx !== -1) players[idx] = { ...players[idx], name, region, tiers };
        showToast(`Updated ${name}`, 'success');
      } else {
        players.push({ id: 'p_' + Date.now(), name, region, tiers });
        showToast(`Added ${name}`, 'success');
      }

      saveState();
      renderLeaderboard();
      renderAdminLists();
      closeModal('playerModal');
    }

    function deletePlayer(id) {
      players = players.filter(p => p.id !== id);
      saveState();
      renderLeaderboard();
      renderAdminLists();
      showToast('Player removed', 'info');
    }

    function addGamemode(e) {
      e.preventDefault();
      const name = document.getElementById('newGmName').value.trim();
      const icon = document.getElementById('newGmIcon').value;
      if (!name) return;
      const id = name.toLowerCase().replace(/[^a-z0-9]+/g, '_') + '_' + Date.now().toString().slice(-3);
      gamemodes.push({ id, name, icon });
      document.getElementById('newGmName').value = '';
      saveState();
      renderTabs();
      renderLeaderboard();
      renderAdminLists();
      showToast(`Added gamemode "${name}"`, 'success');
    }

    function renameGamemode(id, newName) {
      const gm = gamemodes.find(g => g.id === id);
      if (!gm || !newName.trim()) return;
      gm.name = newName.trim();
      saveState();
      renderTabs();
      renderLeaderboard();
      showToast('Gamemode renamed', 'success');
    }

    function deleteGamemode(id) {
      gamemodes = gamemodes.filter(g => g.id !== id);
      if (activeTab === id) activeTab = 'overall';
      saveState();
      renderTabs();
      renderLeaderboard();
      renderAdminLists();
      showToast('Gamemode deleted', 'info');
    }

    function addDiscordLink(e) {
      e.preventDefault();
      const name = document.getElementById('newDiscordName').value.trim();
      const url = document.getElementById('newDiscordUrl').value.trim();
      if (!name || !url) return;
      discords.push({ id: 'd_' + Date.now(), name, url });
      document.getElementById('newDiscordName').value = '';
      document.getElementById('newDiscordUrl').value = '';
      saveState();
      renderDiscords();
      renderAdminLists();
      showToast('Discord link added', 'success');
    }

    function deleteDiscordLink(id) {
      discords = discords.filter(d => d.id !== id);
      saveState();
      renderDiscords();
      renderAdminLists();
      showToast('Discord link removed', 'info');
    }

    function changeAdminPassword(e) {
      e.preventDefault();
      const input = document.getElementById('newAdminPasswordInput');
      const nextPass = input.value.trim();
      if (nextPass.length < 4) {
        showToast('Password must be at least 4 characters.', 'error');
        return;
      }
      adminPassword = nextPass;
      saveState();
      input.value = '';
      showToast('Admin password updated!', 'success');
    }

    function exportData() {
      const data = JSON.stringify({ gamemodes, players, discords }, null, 2);
      const blob = new Blob([data], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = 'royaltiers-backup.json';
      a.click();
      URL.revokeObjectURL(url);
      showToast('Exported JSON backup', 'success');
    }

    function importData(e) {
      const file = e.target.files[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        try {
          const parsed = JSON.parse(reader.result);
          if (Array.isArray(parsed.gamemodes)) gamemodes = parsed.gamemodes;
          if (Array.isArray(parsed.players)) players = parsed.players;
          if (Array.isArray(parsed.discords)) discords = parsed.discords;
          saveState();
          renderDiscords();
          renderTabs();
          renderLeaderboard();
          renderAdminLists();
          showToast('Data imported successfully!', 'success');
        } catch (err) {
          showToast('Invalid JSON file.', 'error');
        }
      };
      reader.readAsText(file);
    }

    function resetToDefaults() {
      gamemodes = JSON.parse(JSON.stringify(DEFAULT_GAMEMODES));
      players = JSON.parse(JSON.stringify(DEFAULT_PLAYERS));
      discords = JSON.parse(JSON.stringify(DEFAULT_DISCORDS));
      activeTab = 'overall';
      saveState();
      renderDiscords();
      renderTabs();
      renderLeaderboard();
      renderAdminLists();
      showToast('Reset to default data', 'info');
    }

    // ---------- HELPERS & SHORTCUTS ----------
    function handleSearchKeydown(e) {
      if (e.key === 'Enter' && e.target.value.trim().toLowerCase() === '/admin') {
        e.preventDefault();
        e.target.value = '';
        renderLeaderboard();
        openAdminLogin();
      }
    }

    function openModal(id) {
      const m = document.getElementById(id);
      m.classList.remove('hidden');
      m.classList.add('flex');
    }

    function closeModal(id) {
      const m = document.getElementById(id);
      m.classList.add('hidden');
      m.classList.remove('flex');
    }

    ['profileModal', 'infoModal', 'adminLoginModal', 'adminPanelModal', 'playerModal'].forEach(id => {
      document.getElementById(id).addEventListener('click', (e) => {
        if (e.target.id === id) closeModal(id);
      });
    });

    function showToast(msg, type = 'info') {
      const colors = {
        success: 'border-emerald-500/40 bg-emerald-950/90 text-emerald-200',
        error: 'border-rose-500/40 bg-rose-950/90 text-rose-200',
        info: 'border-sky-500/40 bg-slate-900/95 text-slate-200'
      };
      const el = document.createElement('div');
      el.className = `pointer-events-auto px-4 py-2.5 rounded-xl border text-xs font-semibold shadow-xl animate-fade-in ${colors[type] || colors.info}`;
      el.textContent = msg;
      document.getElementById('toastContainer').appendChild(el);
      setTimeout(() => el.remove(), 2600);
    }

    function escapeHtml(str) {
      return String(str).replace(/[&<>"']/g, m => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[m]));
    }

    function escapeAttr(str) {
      return escapeHtml(str);
    }

    document.addEventListener('keydown', (e) => {
      const tag = document.activeElement?.tagName;
      const inInput = tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT';

      if (!inInput && e.key.length === 1) {
        secretKeyBuffer = (secretKeyBuffer + e.key.toLowerCase()).slice(-10);
        if (secretKeyBuffer.endsWith('/admin')) {
          secretKeyBuffer = '';
          openAdminLogin();
          return;
        }
      }

      if (e.key === '/' && !inInput) {
        e.preventDefault();
        document.getElementById('searchInput').focus();
      }
      if (e.key === 'Escape') {
        ['profileModal', 'infoModal', 'adminLoginModal', 'adminPanelModal', 'playerModal'].forEach(closeModal);
      }
    });

    // ---------- INIT ----------
    window.addEventListener('DOMContentLoaded', () => {
      renderDiscords();
      renderTabs();
      renderLeaderboard();

      const params = new URLSearchParams(window.location.search);
      if (window.location.hash === '#/admin' || params.get('admin') === '1') {
        openAdminLogin();
      }
    });
  </script>
</body>
</html>
