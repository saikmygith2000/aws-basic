<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Luminary — Learn Smarter. Build Your Future.</title>
<link rel="preconnect" href="https://fonts.googleapis.com" />
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;1,9..40,300&display=swap" rel="stylesheet" />

<style>
/* ===========================
   ROOT VARIABLES
=========================== */
:root {
  --bg-deep: #030712;
  --bg-surface: #0a0f1e;
  --bg-card: rgba(255,255,255,0.035);
  --bg-card-hover: rgba(255,255,255,0.065);
  --border: rgba(255,255,255,0.08);
  --border-glow: rgba(99,179,237,0.3);

  --accent-blue: #60a5fa;
  --accent-cyan: #22d3ee;
  --accent-violet: #a78bfa;
  --accent-pink: #f472b6;
  --accent-green: #34d399;
  --accent-orange: #fb923c;

  --gradient-primary: linear-gradient(135deg, #60a5fa, #a78bfa);
  --gradient-aurora: linear-gradient(135deg, #1e3a5f 0%, #0f172a 40%, #1a0a2e 70%, #0f172a 100%);

  --text-primary: #f0f6ff;
  --text-secondary: #94a3b8;
  --text-muted: #475569;

  --font-display: 'Syne', sans-serif;
  --font-body: 'DM Sans', sans-serif;

  --radius-sm: 8px;
  --radius-md: 16px;
  --radius-lg: 24px;
  --radius-xl: 32px;

  --shadow-glow-blue: 0 0 40px rgba(96,165,250,0.25);
  --shadow-glow-violet: 0 0 40px rgba(167,139,250,0.25);
  --shadow-card: 0 8px 40px rgba(0,0,0,0.4);

  --transition: all 0.35s cubic-bezier(0.25, 0.46, 0.45, 0.94);
  --transition-fast: all 0.18s ease;
}

/* ===========================
   RESET & BASE
=========================== */
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
html { scroll-behavior: smooth; overflow-x: hidden; }
body {
  font-family: var(--font-body);
  background: var(--bg-deep);
  color: var(--text-primary);
  line-height: 1.6;
  overflow-x: hidden;
}
img { max-width: 100%; display: block; }
a { text-decoration: none; color: inherit; }
ul { list-style: none; }
button { cursor: pointer; border: none; font-family: var(--font-body); }

/* ===========================
   PAGE LOADER
=========================== */
#page-loader {
  position: fixed; inset: 0; z-index: 9999;
  background: var(--bg-deep);
  display: flex; align-items: center; justify-content: center;
  transition: opacity 0.7s ease, visibility 0.7s ease;
}
#page-loader.hidden { opacity: 0; visibility: hidden; pointer-events: none; }
.loader-inner {
  display: flex; flex-direction: column; align-items: center; gap: 20px;
}
.loader-logo {
  font-family: var(--font-display);
  font-size: 2rem; font-weight: 800;
  background: var(--gradient-primary);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
  animation: pulse-logo 1.2s ease-in-out infinite;
}
.loader-bar-track {
  width: 200px; height: 2px;
  background: rgba(255,255,255,0.08);
  border-radius: 99px; overflow: hidden;
}
.loader-bar {
  height: 100%;
  background: var(--gradient-primary);
  border-radius: 99px;
  animation: loader-fill 1.4s ease forwards;
}
@keyframes loader-fill {
  from { width: 0; }
  to { width: 100%; }
}
@keyframes pulse-logo {
  0%,100% { opacity: 1; }
  50% { opacity: 0.6; }
}

/* ===========================
   MOUSE GLOW
=========================== */
#mouse-glow {
  position: fixed;
  width: 500px; height: 500px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(96,165,250,0.07) 0%, transparent 70%);
  pointer-events: none;
  transform: translate(-50%, -50%);
  z-index: 1;
  transition: opacity 0.3s ease;
}

/* ===========================
   SCROLLBAR
=========================== */
::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: var(--bg-deep); }
::-webkit-scrollbar-thumb { background: rgba(96,165,250,0.3); border-radius: 3px; }

/* ===========================
   UTILITY
=========================== */
.container { max-width: 1200px; margin: 0 auto; padding: 0 24px; }
.section-tag {
  display: inline-flex; align-items: center; gap: 8px;
  background: rgba(96,165,250,0.1);
  border: 1px solid rgba(96,165,250,0.2);
  border-radius: 99px;
  padding: 6px 16px;
  font-size: 0.75rem;
  font-weight: 600;
  letter-spacing: 0.1em;
  text-transform: uppercase;
  color: var(--accent-blue);
  margin-bottom: 20px;
}
.section-tag::before {
  content: '';
  width: 6px; height: 6px;
  background: var(--accent-blue);
  border-radius: 50%;
  animation: blink 1.5s ease-in-out infinite;
}
@keyframes blink { 0%,100%{opacity:1} 50%{opacity:0.3} }

.section-title {
  font-family: var(--font-display);
  font-size: clamp(2rem, 4vw, 3.2rem);
  font-weight: 800;
  line-height: 1.1;
  letter-spacing: -0.02em;
  margin-bottom: 16px;
}
.section-subtitle {
  font-size: clamp(1rem, 1.5vw, 1.125rem);
  color: var(--text-secondary);
  max-width: 560px;
  line-height: 1.7;
}
.gradient-text {
  background: var(--gradient-primary);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
}
.text-center { text-align: center; }
.text-center .section-subtitle { margin: 0 auto; }

/* Buttons */
.btn {
  display: inline-flex; align-items: center; gap: 10px;
  padding: 14px 28px;
  border-radius: 12px;
  font-family: var(--font-body);
  font-size: 0.95rem;
  font-weight: 500;
  transition: var(--transition);
  position: relative;
  overflow: hidden;
  white-space: nowrap;
}
.btn::before {
  content: '';
  position: absolute; inset: 0;
  background: rgba(255,255,255,0.1);
  opacity: 0;
  transition: var(--transition);
}
.btn:hover::before { opacity: 1; }

.btn-primary {
  background: linear-gradient(135deg, #3b82f6, #8b5cf6);
  color: #fff;
  box-shadow: 0 0 30px rgba(99,102,241,0.4), 0 4px 20px rgba(0,0,0,0.3);
}
.btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 0 50px rgba(99,102,241,0.6), 0 8px 30px rgba(0,0,0,0.4);
}
.btn-ghost {
  background: var(--bg-card);
  border: 1px solid var(--border);
  color: var(--text-primary);
  backdrop-filter: blur(12px);
}
.btn-ghost:hover {
  border-color: rgba(96,165,250,0.4);
  transform: translateY(-2px);
}
.btn-outline {
  background: transparent;
  border: 1px solid var(--border);
  color: var(--text-secondary);
  padding: 10px 22px;
  font-size: 0.875rem;
}
.btn-outline:hover {
  border-color: var(--accent-blue);
  color: var(--accent-blue);
}

/* Glass card */
.glass {
  background: var(--bg-card);
  border: 1px solid var(--border);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border-radius: var(--radius-lg);
}

/* Reveal animation */
.reveal {
  opacity: 0;
  transform: translateY(40px);
  transition: opacity 0.7s ease, transform 0.7s ease;
}
.reveal.visible {
  opacity: 1;
  transform: translateY(0);
}
.reveal-delay-1 { transition-delay: 0.1s; }
.reveal-delay-2 { transition-delay: 0.2s; }
.reveal-delay-3 { transition-delay: 0.3s; }
.reveal-delay-4 { transition-delay: 0.4s; }
.reveal-delay-5 { transition-delay: 0.5s; }

/* ===========================
   NAVBAR
=========================== */
#navbar {
  position: fixed; top: 0; left: 0; right: 0; z-index: 1000;
  padding: 20px 0;
  transition: var(--transition);
}
#navbar.scrolled {
  background: rgba(3,7,18,0.8);
  backdrop-filter: blur(20px);
  -webkit-backdrop-filter: blur(20px);
  border-bottom: 1px solid var(--border);
  padding: 14px 0;
}
.nav-inner {
  display: flex; align-items: center; justify-content: space-between;
}
.nav-logo {
  font-family: var(--font-display);
  font-size: 1.4rem;
  font-weight: 800;
  background: var(--gradient-primary);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
  animation: logo-shimmer 4s linear infinite;
  background-size: 200%;
}
@keyframes logo-shimmer {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}
.nav-links {
  display: flex; align-items: center; gap: 8px;
}
.nav-links a {
  padding: 8px 16px;
  font-size: 0.9rem;
  font-weight: 500;
  color: var(--text-secondary);
  border-radius: 8px;
  transition: var(--transition-fast);
}
.nav-links a:hover, .nav-links a.active {
  color: var(--text-primary);
  background: rgba(255,255,255,0.06);
}
.nav-actions { display: flex; align-items: center; gap: 12px; }
.nav-login {
  font-size: 0.9rem;
  font-weight: 500;
  color: var(--text-secondary);
  padding: 8px 16px;
  border-radius: 8px;
  transition: var(--transition-fast);
}
.nav-login:hover { color: var(--text-primary); }

/* Mobile menu button */
.hamburger {
  display: none;
  flex-direction: column;
  gap: 5px;
  background: none;
  padding: 8px;
  border-radius: 8px;
  transition: var(--transition-fast);
}
.hamburger span {
  display: block;
  width: 22px; height: 2px;
  background: var(--text-primary);
  border-radius: 2px;
  transition: var(--transition);
}
.hamburger.open span:nth-child(1) { transform: translateY(7px) rotate(45deg); }
.hamburger.open span:nth-child(2) { opacity: 0; transform: scaleX(0); }
.hamburger.open span:nth-child(3) { transform: translateY(-7px) rotate(-45deg); }

/* Mobile nav */
.mobile-nav {
  position: fixed; top: 0; right: -100%; bottom: 0;
  width: min(320px, 90vw);
  background: rgba(10,15,30,0.97);
  backdrop-filter: blur(24px);
  border-left: 1px solid var(--border);
  z-index: 999;
  padding: 100px 32px 40px;
  display: flex; flex-direction: column; gap: 8px;
  transition: right 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);
}
.mobile-nav.open { right: 0; }
.mobile-nav a {
  padding: 14px 16px;
  font-size: 1rem;
  font-weight: 500;
  color: var(--text-secondary);
  border-radius: 10px;
  transition: var(--transition-fast);
  border: 1px solid transparent;
}
.mobile-nav a:hover {
  color: var(--text-primary);
  background: var(--bg-card);
  border-color: var(--border);
}
.mobile-nav-overlay {
  position: fixed; inset: 0;
  background: rgba(0,0,0,0.6);
  z-index: 998;
  display: none;
}
.mobile-nav-overlay.open { display: block; }

/* ===========================
   HERO
=========================== */
#hero {
  min-height: 100vh;
  display: flex; align-items: center;
  padding: 120px 0 80px;
  position: relative;
  overflow: hidden;
}

/* Animated aurora background */
.aurora-bg {
  position: absolute; inset: 0; z-index: 0;
  overflow: hidden;
}
.aurora-blob {
  position: absolute;
  border-radius: 50%;
  filter: blur(80px);
  opacity: 0.5;
  animation: float-blob 10s ease-in-out infinite;
}
.aurora-blob:nth-child(1) {
  width: 600px; height: 600px;
  background: radial-gradient(circle, rgba(59,130,246,0.4), transparent);
  top: -200px; left: -100px;
  animation-duration: 12s;
}
.aurora-blob:nth-child(2) {
  width: 500px; height: 500px;
  background: radial-gradient(circle, rgba(139,92,246,0.4), transparent);
  top: 100px; right: -150px;
  animation-duration: 9s; animation-delay: -3s;
}
.aurora-blob:nth-child(3) {
  width: 400px; height: 400px;
  background: radial-gradient(circle, rgba(34,211,238,0.25), transparent);
  bottom: -100px; left: 30%;
  animation-duration: 14s; animation-delay: -6s;
}
@keyframes float-blob {
  0%,100% { transform: translate(0, 0) scale(1); }
  33% { transform: translate(30px, -40px) scale(1.05); }
  66% { transform: translate(-20px, 20px) scale(0.95); }
}

/* Grid overlay */
.grid-overlay {
  position: absolute; inset: 0;
  background-image:
    linear-gradient(rgba(255,255,255,0.025) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255,255,255,0.025) 1px, transparent 1px);
  background-size: 60px 60px;
  mask-image: radial-gradient(ellipse at center, rgba(0,0,0,0.5) 0%, transparent 70%);
  z-index: 0;
}

.hero-inner {
  position: relative; z-index: 2;
  display: grid;
  grid-template-columns: 1fr 1fr;
  align-items: center;
  gap: 60px;
}
.hero-badge {
  display: inline-flex; align-items: center; gap: 10px;
  background: rgba(96,165,250,0.08);
  border: 1px solid rgba(96,165,250,0.2);
  border-radius: 99px;
  padding: 8px 16px;
  font-size: 0.8rem; font-weight: 500;
  color: var(--accent-blue);
  margin-bottom: 24px;
  width: fit-content;
}
.hero-badge-dot {
  width: 8px; height: 8px;
  border-radius: 50%;
  background: var(--accent-cyan);
  animation: blink 2s ease-in-out infinite;
  box-shadow: 0 0 8px var(--accent-cyan);
}

.hero-headline {
  font-family: var(--font-display);
  font-size: clamp(2.8rem, 5.5vw, 5rem);
  font-weight: 800;
  line-height: 1.05;
  letter-spacing: -0.03em;
  margin-bottom: 24px;
}
.hero-headline em {
  font-style: normal;
  background: linear-gradient(135deg, #60a5fa 0%, #c084fc 50%, #f472b6 100%);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
}

.hero-sub {
  font-size: clamp(1rem, 1.5vw, 1.2rem);
  color: var(--text-secondary);
  line-height: 1.7;
  margin-bottom: 40px;
  max-width: 520px;
}

.hero-ctas {
  display: flex; align-items: center; gap: 16px;
  flex-wrap: wrap;
  margin-bottom: 56px;
}

.btn-play {
  display: inline-flex; align-items: center; gap: 10px;
  color: var(--text-secondary);
  font-size: 0.95rem; font-weight: 500;
  padding: 14px 24px;
  border-radius: 12px;
  transition: var(--transition);
}
.btn-play:hover { color: var(--text-primary); }
.play-icon {
  width: 42px; height: 42px;
  border-radius: 50%;
  background: rgba(255,255,255,0.08);
  border: 1px solid var(--border);
  display: flex; align-items: center; justify-content: center;
  transition: var(--transition);
  flex-shrink: 0;
}
.btn-play:hover .play-icon {
  background: rgba(96,165,250,0.15);
  border-color: rgba(96,165,250,0.3);
  box-shadow: 0 0 20px rgba(96,165,250,0.2);
}
.play-icon svg { width: 14px; height: 14px; fill: var(--text-primary); margin-left: 2px; }

/* Trusted logos */
.trusted-section { margin-bottom: 0; }
.trusted-label {
  font-size: 0.75rem;
  font-weight: 600;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--text-muted);
  margin-bottom: 16px;
}
.trusted-logos {
  display: flex; align-items: center; gap: 32px;
  flex-wrap: wrap;
}
.trusted-logo {
  font-family: var(--font-display);
  font-size: 0.85rem;
  font-weight: 700;
  color: var(--text-muted);
  letter-spacing: 0.05em;
  transition: var(--transition-fast);
}
.trusted-logo:hover { color: var(--text-secondary); }

/* Hero visual */
.hero-visual {
  position: relative;
  animation: float-hero 6s ease-in-out infinite;
}
@keyframes float-hero {
  0%,100% { transform: translateY(0); }
  50% { transform: translateY(-16px); }
}

.dashboard-mockup {
  background: rgba(15,23,42,0.9);
  border: 1px solid rgba(255,255,255,0.1);
  border-radius: 20px;
  padding: 20px;
  box-shadow: 0 40px 120px rgba(0,0,0,0.6), 0 0 0 1px rgba(255,255,255,0.05), var(--shadow-glow-blue);
  backdrop-filter: blur(12px);
}
.mockup-header {
  display: flex; align-items: center; gap: 10px;
  margin-bottom: 16px;
  padding-bottom: 16px;
  border-bottom: 1px solid var(--border);
}
.mockup-dots { display: flex; gap: 6px; }
.mockup-dots span {
  width: 10px; height: 10px; border-radius: 50%;
}
.mockup-dots span:nth-child(1) { background: #ff5f57; }
.mockup-dots span:nth-child(2) { background: #ffbd2e; }
.mockup-dots span:nth-child(3) { background: #28c840; }
.mockup-title {
  font-size: 0.75rem;
  color: var(--text-muted);
  margin-left: auto;
}

.mockup-body { display: flex; flex-direction: column; gap: 14px; }
.mockup-stats-row { display: grid; grid-template-columns: repeat(3,1fr); gap: 12px; }
.mockup-stat {
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 14px;
}
.mockup-stat-val {
  font-family: var(--font-display);
  font-size: 1.4rem;
  font-weight: 800;
  background: var(--gradient-primary);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
}
.mockup-stat-lbl {
  font-size: 0.7rem;
  color: var(--text-muted);
  margin-top: 2px;
}

.mockup-progress-section { }
.mockup-prog-title {
  font-size: 0.75rem;
  color: var(--text-secondary);
  margin-bottom: 12px;
  font-weight: 600;
}
.mockup-prog-item { margin-bottom: 12px; }
.mockup-prog-label {
  display: flex; justify-content: space-between;
  font-size: 0.72rem; color: var(--text-muted);
  margin-bottom: 6px;
}
.mockup-prog-bar {
  height: 4px;
  background: rgba(255,255,255,0.06);
  border-radius: 99px;
  overflow: hidden;
}
.mockup-prog-fill {
  height: 100%;
  border-radius: 99px;
  animation: prog-fill 2s ease forwards;
  animation-delay: 1.5s;
  width: 0%;
}
@keyframes prog-fill {
  to { width: var(--target-width, 70%); }
}
.mockup-prog-fill.blue { background: linear-gradient(90deg, #3b82f6, #60a5fa); }
.mockup-prog-fill.violet { background: linear-gradient(90deg, #8b5cf6, #c084fc); }
.mockup-prog-fill.cyan { background: linear-gradient(90deg, #06b6d4, #22d3ee); }

.mockup-courses-row {
  display: grid; grid-template-columns: repeat(2, 1fr); gap: 10px;
}
.mockup-course-card {
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  border-radius: 10px;
  padding: 12px;
  display: flex; flex-direction: column; gap: 8px;
}
.mockup-course-thumb {
  height: 50px; border-radius: 6px;
  display: flex; align-items: center; justify-content: center;
  font-size: 1.2rem;
}
.thumb-blue { background: linear-gradient(135deg, rgba(59,130,246,0.3), rgba(139,92,246,0.2)); }
.thumb-violet { background: linear-gradient(135deg, rgba(139,92,246,0.3), rgba(244,114,182,0.2)); }
.mockup-course-name { font-size: 0.7rem; color: var(--text-secondary); font-weight: 500; }
.mockup-course-prog {
  height: 3px; background: rgba(255,255,255,0.06); border-radius: 99px; overflow: hidden;
}
.mockup-course-prog div {
  height: 100%; border-radius: 99px;
  background: var(--gradient-primary);
}

/* Floating badges on mockup */
.hero-badge-float {
  position: absolute;
  background: rgba(10,15,30,0.9);
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 10px 14px;
  font-size: 0.75rem;
  color: var(--text-secondary);
  backdrop-filter: blur(12px);
  display: flex; align-items: center; gap: 8px;
  white-space: nowrap;
  animation: float-badge 5s ease-in-out infinite;
}
.hero-badge-float-1 {
  top: -20px; right: -30px;
  animation-delay: 0s;
}
.hero-badge-float-2 {
  bottom: 40px; left: -50px;
  animation-delay: -2s;
}
@keyframes float-badge {
  0%,100% { transform: translateY(0) rotate(-1deg); }
  50% { transform: translateY(-8px) rotate(1deg); }
}
.badge-icon { font-size: 1.1rem; }
.badge-text-bold { font-weight: 700; color: var(--text-primary); }

/* ===========================
   STATS COUNTER
=========================== */
#stats {
  padding: 60px 0;
  border-top: 1px solid var(--border);
  border-bottom: 1px solid var(--border);
  position: relative;
  z-index: 2;
}
.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 40px;
  text-align: center;
}
.stat-item {}
.stat-number {
  font-family: var(--font-display);
  font-size: clamp(2.2rem, 4vw, 3.2rem);
  font-weight: 800;
  background: var(--gradient-primary);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
  line-height: 1;
  margin-bottom: 8px;
}
.stat-label {
  font-size: 0.875rem;
  color: var(--text-muted);
  font-weight: 500;
}

/* ===========================
   FEATURES
=========================== */
#features {
  padding: 120px 0;
  position: relative;
}
.features-header {
  text-align: center;
  margin-bottom: 80px;
}
.features-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
}
.feature-card {
  background: var(--bg-card);
  border: 1px solid var(--border);
  border-radius: var(--radius-lg);
  padding: 32px 28px;
  position: relative;
  overflow: hidden;
  cursor: default;
  transition: var(--transition);
}
.feature-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at var(--mouse-x, 50%) var(--mouse-y, 50%), rgba(96,165,250,0.08) 0%, transparent 60%);
  opacity: 0;
  transition: opacity 0.3s ease;
}
.feature-card:hover::before { opacity: 1; }
.feature-card:hover {
  border-color: rgba(96,165,250,0.2);
  transform: translateY(-4px);
  box-shadow: var(--shadow-card), 0 0 40px rgba(96,165,250,0.08);
}

/* Special wide card */
.feature-card.wide { grid-column: span 2; }

.feature-icon-wrap {
  width: 52px; height: 52px;
  border-radius: 14px;
  display: flex; align-items: center; justify-content: center;
  font-size: 1.5rem;
  margin-bottom: 20px;
  transition: var(--transition);
  position: relative;
}
.feature-card:hover .feature-icon-wrap { transform: scale(1.1) rotate(5deg); }

.icon-blue { background: rgba(59,130,246,0.15); border: 1px solid rgba(59,130,246,0.2); }
.icon-violet { background: rgba(139,92,246,0.15); border: 1px solid rgba(139,92,246,0.2); }
.icon-cyan { background: rgba(34,211,238,0.15); border: 1px solid rgba(34,211,238,0.2); }
.icon-pink { background: rgba(244,114,182,0.15); border: 1px solid rgba(244,114,182,0.2); }
.icon-green { background: rgba(52,211,153,0.15); border: 1px solid rgba(52,211,153,0.2); }
.icon-orange { background: rgba(251,146,60,0.15); border: 1px solid rgba(251,146,60,0.2); }

.feature-title {
  font-family: var(--font-display);
  font-size: 1.05rem;
  font-weight: 700;
  margin-bottom: 10px;
}
.feature-desc {
  font-size: 0.875rem;
  color: var(--text-secondary);
  line-height: 1.65;
}

.feature-card-glow {
  position: absolute;
  bottom: -20px; right: -20px;
  width: 100px; height: 100px;
  border-radius: 50%;
  opacity: 0;
  filter: blur(20px);
  transition: opacity 0.4s ease;
}
.feature-card:hover .feature-card-glow { opacity: 1; }
.glow-blue { background: rgba(59,130,246,0.3); }
.glow-violet { background: rgba(139,92,246,0.3); }
.glow-cyan { background: rgba(34,211,238,0.3); }

/* ===========================
   COURSES
=========================== */
#courses {
  padding: 120px 0;
  background: linear-gradient(180deg, transparent, rgba(15,23,42,0.5), transparent);
}
.courses-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 40px;
  margin-bottom: 48px;
  flex-wrap: wrap;
}
.filter-row {
  display: flex; gap: 10px;
  flex-wrap: wrap;
  margin-bottom: 48px;
}
.filter-btn {
  padding: 8px 18px;
  border-radius: 99px;
  font-size: 0.85rem;
  font-weight: 500;
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  color: var(--text-secondary);
  transition: var(--transition-fast);
}
.filter-btn.active, .filter-btn:hover {
  background: rgba(96,165,250,0.1);
  border-color: rgba(96,165,250,0.3);
  color: var(--accent-blue);
}

.courses-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 24px;
}
.course-card {
  background: rgba(10,15,30,0.8);
  border: 1px solid var(--border);
  border-radius: var(--radius-lg);
  overflow: hidden;
  transition: var(--transition);
  position: relative;
}
.course-card:hover {
  transform: translateY(-6px);
  border-color: rgba(96,165,250,0.2);
  box-shadow: 0 30px 80px rgba(0,0,0,0.5), 0 0 30px rgba(96,165,250,0.08);
}
.course-thumb {
  height: 180px;
  display: flex; align-items: center; justify-content: center;
  font-size: 3rem;
  position: relative;
  overflow: hidden;
}
.course-thumb-overlay {
  position: absolute; inset: 0;
  background: rgba(0,0,0,0.2);
}
.course-badge {
  position: absolute;
  top: 14px; left: 14px;
  padding: 4px 10px;
  border-radius: 99px;
  font-size: 0.7rem; font-weight: 700;
  letter-spacing: 0.05em;
  text-transform: uppercase;
}
.badge-hot { background: rgba(251,146,60,0.2); border: 1px solid rgba(251,146,60,0.3); color: var(--accent-orange); }
.badge-new { background: rgba(52,211,153,0.2); border: 1px solid rgba(52,211,153,0.3); color: var(--accent-green); }
.badge-pop { background: rgba(139,92,246,0.2); border: 1px solid rgba(139,92,246,0.3); color: var(--accent-violet); }

.thumb-ai { background: linear-gradient(135deg, #1e3a5f, #0f172a, #1a0a2e); }
.thumb-web { background: linear-gradient(135deg, #0a2a1f, #0f172a, #0a1a2a); }
.thumb-data { background: linear-gradient(135deg, #1a0a2e, #0f172a, #1e3a5f); }
.thumb-design { background: linear-gradient(135deg, #2a0a1f, #0f172a, #1a0a2e); }
.thumb-cloud { background: linear-gradient(135deg, #0a1a3a, #0f172a, #0a2a1f); }
.thumb-mobile { background: linear-gradient(135deg, #1a2a0a, #0f172a, #0a1a3a); }

.course-body { padding: 20px 22px; }
.course-category {
  font-size: 0.7rem;
  font-weight: 700;
  letter-spacing: 0.1em;
  text-transform: uppercase;
  color: var(--accent-blue);
  margin-bottom: 10px;
}
.course-title {
  font-family: var(--font-display);
  font-size: 1rem;
  font-weight: 700;
  line-height: 1.4;
  margin-bottom: 12px;
  color: var(--text-primary);
}
.course-meta {
  display: flex; align-items: center; gap: 14px;
  font-size: 0.78rem;
  color: var(--text-muted);
  margin-bottom: 14px;
}
.course-meta-item { display: flex; align-items: center; gap: 5px; }

.course-instructor {
  display: flex; align-items: center; gap: 10px;
  padding-top: 14px;
  border-top: 1px solid var(--border);
}
.instructor-avatar {
  width: 32px; height: 32px;
  border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  font-size: 0.7rem; font-weight: 700;
  flex-shrink: 0;
}
.av-blue { background: linear-gradient(135deg, #3b82f6, #8b5cf6); color: #fff; }
.av-green { background: linear-gradient(135deg, #10b981, #06b6d4); color: #fff; }
.av-pink { background: linear-gradient(135deg, #ec4899, #8b5cf6); color: #fff; }
.av-orange { background: linear-gradient(135deg, #f59e0b, #ef4444); color: #fff; }

.instructor-name {
  font-size: 0.78rem;
  font-weight: 600;
  color: var(--text-secondary);
}
.instructor-role {
  font-size: 0.7rem;
  color: var(--text-muted);
}
.course-price {
  margin-left: auto;
  font-family: var(--font-display);
  font-size: 1.05rem;
  font-weight: 800;
  color: var(--text-primary);
}
.course-price.free { color: var(--accent-green); }

.stars { color: #f59e0b; font-size: 0.85rem; }

/* ===========================
   WHY CHOOSE US
=========================== */
#why {
  padding: 120px 0;
  overflow: hidden;
}
.why-inner {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 80px;
  align-items: center;
}
.why-visual {
  position: relative;
  animation: float-hero 7s ease-in-out infinite;
}
.why-mockup {
  background: rgba(10,15,30,0.9);
  border: 1px solid var(--border);
  border-radius: var(--radius-xl);
  padding: 32px;
  box-shadow: var(--shadow-card), var(--shadow-glow-violet);
}
.why-mockup-header {
  display: flex; align-items: center; gap: 12px;
  margin-bottom: 28px;
}
.wm-avatar {
  width: 42px; height: 42px;
  border-radius: 50%;
  background: var(--gradient-primary);
  display: flex; align-items: center; justify-content: center;
  font-weight: 700; font-size: 0.9rem;
}
.wm-name { font-weight: 600; font-size: 0.9rem; }
.wm-sub { font-size: 0.75rem; color: var(--text-muted); }
.wm-badge {
  margin-left: auto;
  padding: 4px 10px;
  background: rgba(52,211,153,0.1);
  border: 1px solid rgba(52,211,153,0.2);
  border-radius: 99px;
  font-size: 0.7rem; color: var(--accent-green); font-weight: 600;
}

.why-prog-items { display: flex; flex-direction: column; gap: 18px; margin-bottom: 28px; }
.why-prog-item {}
.why-prog-header {
  display: flex; justify-content: space-between;
  font-size: 0.8rem; margin-bottom: 8px;
  color: var(--text-secondary);
}
.why-prog-bar {
  height: 6px;
  background: rgba(255,255,255,0.05);
  border-radius: 99px;
  overflow: hidden;
}
.why-prog-fill {
  height: 100%;
  border-radius: 99px;
  width: 0%;
  transition: width 2s ease;
}

.why-achievements {
  display: grid; grid-template-columns: repeat(3,1fr); gap: 12px;
}
.why-achieve {
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 14px 12px;
  text-align: center;
}
.why-achieve-icon { font-size: 1.4rem; margin-bottom: 6px; }
.why-achieve-text { font-size: 0.7rem; color: var(--text-muted); }

.why-content {}
.why-features { display: flex; flex-direction: column; gap: 24px; margin-top: 40px; }
.why-feature {
  display: flex; gap: 16px; align-items: flex-start;
}
.why-feature-icon {
  width: 42px; height: 42px;
  border-radius: 12px;
  background: rgba(96,165,250,0.1);
  border: 1px solid rgba(96,165,250,0.15);
  display: flex; align-items: center; justify-content: center;
  font-size: 1.1rem;
  flex-shrink: 0;
  margin-top: 2px;
}
.why-feature-title {
  font-family: var(--font-display);
  font-size: 0.95rem;
  font-weight: 700;
  margin-bottom: 4px;
}
.why-feature-desc { font-size: 0.85rem; color: var(--text-secondary); line-height: 1.6; }

/* ===========================
   TESTIMONIALS
=========================== */
#testimonials {
  padding: 120px 0;
  overflow: hidden;
}
.testi-header { text-align: center; margin-bottom: 64px; }

.testi-carousel {
  position: relative;
  overflow: hidden;
}
.testi-track {
  display: flex;
  gap: 24px;
  transition: transform 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94);
}
.testi-card {
  background: rgba(15,23,42,0.7);
  border: 1px solid var(--border);
  border-radius: var(--radius-lg);
  padding: 36px 32px;
  min-width: 360px;
  flex-shrink: 0;
  position: relative;
  overflow: hidden;
  transition: border-color 0.3s ease;
}
.testi-card.active { border-color: rgba(96,165,250,0.25); }
.testi-card::before {
  content: '"';
  position: absolute;
  top: 20px; right: 28px;
  font-size: 5rem;
  font-family: Georgia, serif;
  color: rgba(96,165,250,0.1);
  line-height: 1;
}
.testi-stars { margin-bottom: 16px; }
.testi-text {
  font-size: 0.95rem;
  color: var(--text-secondary);
  line-height: 1.75;
  margin-bottom: 24px;
}
.testi-author { display: flex; align-items: center; gap: 14px; }
.testi-avatar {
  width: 42px; height: 42px;
  border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  font-weight: 800; font-size: 0.85rem;
  flex-shrink: 0;
  border: 2px solid rgba(96,165,250,0.2);
}
.testi-name { font-weight: 700; font-size: 0.9rem; }
.testi-role { font-size: 0.78rem; color: var(--text-muted); margin-top: 2px; }
.testi-company {
  margin-left: auto;
  font-size: 0.72rem;
  color: var(--text-muted);
  font-family: var(--font-display);
  font-weight: 700;
}

.testi-controls {
  display: flex; align-items: center; justify-content: center;
  gap: 20px; margin-top: 48px;
}
.testi-dot {
  width: 8px; height: 8px;
  border-radius: 99px;
  background: var(--text-muted);
  cursor: pointer;
  transition: var(--transition);
}
.testi-dot.active {
  width: 28px;
  background: var(--gradient-primary);
}
.testi-btn {
  width: 44px; height: 44px;
  border-radius: 50%;
  background: var(--bg-card);
  border: 1px solid var(--border);
  color: var(--text-secondary);
  display: flex; align-items: center; justify-content: center;
  font-size: 1.1rem;
  transition: var(--transition-fast);
}
.testi-btn:hover {
  border-color: rgba(96,165,250,0.3);
  color: var(--accent-blue);
}

/* ===========================
   PRICING
=========================== */
#pricing {
  padding: 120px 0;
  position: relative;
}
.pricing-glow {
  position: absolute;
  top: 50%; left: 50%;
  transform: translate(-50%, -50%);
  width: 800px; height: 400px;
  background: radial-gradient(ellipse, rgba(99,102,241,0.08) 0%, transparent 70%);
  pointer-events: none;
}
.pricing-header { text-align: center; margin-bottom: 48px; }
.pricing-toggle {
  display: inline-flex;
  align-items: center;
  gap: 16px;
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  border-radius: 99px;
  padding: 6px;
  margin-bottom: 64px;
}
.toggle-option {
  padding: 8px 20px;
  border-radius: 99px;
  font-size: 0.875rem;
  font-weight: 500;
  color: var(--text-muted);
  cursor: pointer;
  transition: var(--transition-fast);
}
.toggle-option.active {
  background: var(--gradient-primary);
  color: #fff;
}
.toggle-badge {
  background: rgba(52,211,153,0.15);
  border: 1px solid rgba(52,211,153,0.25);
  color: var(--accent-green);
  font-size: 0.7rem; font-weight: 700;
  padding: 3px 8px;
  border-radius: 99px;
}

.pricing-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 24px;
  align-items: start;
}
.pricing-card {
  background: rgba(10,15,30,0.8);
  border: 1px solid var(--border);
  border-radius: var(--radius-xl);
  padding: 36px 32px;
  position: relative;
  overflow: hidden;
  transition: var(--transition);
}
.pricing-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-card);
}
.pricing-card.popular {
  border-color: rgba(99,102,241,0.4);
  background: linear-gradient(180deg, rgba(99,102,241,0.06) 0%, rgba(10,15,30,0.9) 100%);
  box-shadow: 0 0 60px rgba(99,102,241,0.15), var(--shadow-card);
}
.popular-tag {
  position: absolute;
  top: 28px; right: 28px;
  background: var(--gradient-primary);
  color: #fff;
  font-size: 0.7rem; font-weight: 700;
  letter-spacing: 0.08em; text-transform: uppercase;
  padding: 4px 12px;
  border-radius: 99px;
}

.plan-name {
  font-family: var(--font-display);
  font-size: 1rem;
  font-weight: 700;
  color: var(--text-muted);
  text-transform: uppercase;
  letter-spacing: 0.1em;
  margin-bottom: 16px;
}
.plan-price {
  margin-bottom: 8px;
  display: flex; align-items: flex-end; gap: 4px;
}
.plan-price-num {
  font-family: var(--font-display);
  font-size: 3.2rem;
  font-weight: 800;
  line-height: 1;
  color: var(--text-primary);
}
.plan-price-currency {
  font-size: 1.2rem;
  color: var(--text-muted);
  margin-bottom: 6px;
}
.plan-price-period {
  font-size: 0.85rem;
  color: var(--text-muted);
  margin-bottom: 6px;
}
.plan-desc {
  font-size: 0.875rem;
  color: var(--text-secondary);
  line-height: 1.6;
  margin-bottom: 28px;
  padding-bottom: 28px;
  border-bottom: 1px solid var(--border);
}
.plan-features { display: flex; flex-direction: column; gap: 14px; margin-bottom: 32px; }
.plan-feature {
  display: flex; align-items: flex-start; gap: 12px;
  font-size: 0.875rem;
  color: var(--text-secondary);
}
.plan-feature-check {
  width: 20px; height: 20px;
  border-radius: 50%;
  background: rgba(52,211,153,0.15);
  border: 1px solid rgba(52,211,153,0.25);
  display: flex; align-items: center; justify-content: center;
  flex-shrink: 0;
  font-size: 0.65rem;
  color: var(--accent-green);
  margin-top: 1px;
}
.plan-feature-x {
  width: 20px; height: 20px;
  border-radius: 50%;
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  display: flex; align-items: center; justify-content: center;
  flex-shrink: 0;
  font-size: 0.65rem;
  color: var(--text-muted);
  margin-top: 1px;
}

.btn-plan {
  width: 100%;
  padding: 14px;
  border-radius: 12px;
  font-size: 0.95rem; font-weight: 600;
  text-align: center;
  transition: var(--transition);
}
.btn-plan-outline {
  background: transparent;
  border: 1px solid var(--border);
  color: var(--text-secondary);
}
.btn-plan-outline:hover {
  border-color: rgba(96,165,250,0.3);
  color: var(--text-primary);
}
.btn-plan-primary {
  background: linear-gradient(135deg, #4f46e5, #7c3aed);
  color: #fff;
  border: none;
  box-shadow: 0 0 30px rgba(99,102,241,0.3);
}
.btn-plan-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 0 50px rgba(99,102,241,0.5);
}

/* ===========================
   FAQ
=========================== */
#faq {
  padding: 120px 0;
}
.faq-header { text-align: center; margin-bottom: 64px; }
.faq-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
  max-width: 900px;
  margin: 0 auto;
}
.faq-item {
  background: rgba(10,15,30,0.8);
  border: 1px solid var(--border);
  border-radius: var(--radius-md);
  overflow: hidden;
  transition: border-color 0.3s ease;
}
.faq-item.open { border-color: rgba(96,165,250,0.25); }
.faq-question {
  padding: 20px 22px;
  display: flex; align-items: center; justify-content: space-between;
  gap: 16px;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  color: var(--text-primary);
  transition: var(--transition-fast);
  user-select: none;
}
.faq-question:hover { color: var(--accent-blue); }
.faq-icon {
  width: 26px; height: 26px;
  border-radius: 50%;
  border: 1px solid var(--border);
  display: flex; align-items: center; justify-content: center;
  font-size: 0.85rem;
  color: var(--text-muted);
  flex-shrink: 0;
  transition: var(--transition);
}
.faq-item.open .faq-icon {
  background: rgba(96,165,250,0.1);
  border-color: rgba(96,165,250,0.3);
  color: var(--accent-blue);
  transform: rotate(45deg);
}
.faq-answer {
  max-height: 0;
  overflow: hidden;
  transition: max-height 0.4s ease, padding 0.3s ease;
}
.faq-item.open .faq-answer { max-height: 300px; }
.faq-answer-inner {
  padding: 0 22px 20px;
  font-size: 0.875rem;
  color: var(--text-secondary);
  line-height: 1.7;
}

/* ===========================
   FINAL CTA
=========================== */
#cta {
  padding: 120px 0;
  position: relative;
  overflow: hidden;
}
.cta-bg {
  position: absolute; inset: 0;
  background: radial-gradient(ellipse at center, rgba(99,102,241,0.1) 0%, transparent 70%);
}
.cta-grid-overlay {
  position: absolute; inset: 0;
  background-image:
    linear-gradient(rgba(255,255,255,0.02) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255,255,255,0.02) 1px, transparent 1px);
  background-size: 50px 50px;
  mask-image: radial-gradient(ellipse at center, rgba(0,0,0,0.6) 0%, transparent 60%);
}
.cta-inner {
  position: relative; z-index: 2;
  text-align: center;
  max-width: 700px;
  margin: 0 auto;
}
.cta-title {
  font-family: var(--font-display);
  font-size: clamp(2.2rem, 4.5vw, 3.8rem);
  font-weight: 800;
  line-height: 1.1;
  letter-spacing: -0.02em;
  margin-bottom: 20px;
}
.cta-sub {
  font-size: 1.05rem;
  color: var(--text-secondary);
  line-height: 1.7;
  margin-bottom: 40px;
}
.cta-actions { display: flex; justify-content: center; gap: 16px; flex-wrap: wrap; }
.cta-guarantee {
  display: flex; align-items: center; justify-content: center;
  gap: 8px;
  margin-top: 24px;
  font-size: 0.8rem;
  color: var(--text-muted);
}

/* ===========================
   FOOTER
=========================== */
footer {
  border-top: 1px solid var(--border);
  padding: 80px 0 40px;
}
.footer-top {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
  gap: 48px;
  margin-bottom: 60px;
}
.footer-brand {}
.footer-logo {
  font-family: var(--font-display);
  font-size: 1.4rem;
  font-weight: 800;
  background: var(--gradient-primary);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 14px;
}
.footer-desc {
  font-size: 0.875rem;
  color: var(--text-muted);
  line-height: 1.7;
  margin-bottom: 24px;
  max-width: 280px;
}
.footer-newsletter {
  display: flex; gap: 8px;
}
.footer-newsletter input {
  flex: 1;
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  border-radius: 10px;
  padding: 10px 16px;
  font-size: 0.85rem;
  color: var(--text-primary);
  font-family: var(--font-body);
  transition: var(--transition-fast);
  outline: none;
}
.footer-newsletter input::placeholder { color: var(--text-muted); }
.footer-newsletter input:focus { border-color: rgba(96,165,250,0.3); }
.footer-newsletter button {
  background: var(--gradient-primary);
  color: #fff;
  padding: 10px 18px;
  border-radius: 10px;
  font-size: 0.85rem;
  font-weight: 600;
  transition: var(--transition-fast);
}
.footer-newsletter button:hover { opacity: 0.85; }

.footer-col-title {
  font-family: var(--font-display);
  font-size: 0.8rem;
  font-weight: 700;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--text-secondary);
  margin-bottom: 20px;
}
.footer-links { display: flex; flex-direction: column; gap: 12px; }
.footer-links a {
  font-size: 0.875rem;
  color: var(--text-muted);
  transition: var(--transition-fast);
}
.footer-links a:hover { color: var(--text-primary); }

.footer-bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 32px;
  border-top: 1px solid var(--border);
  flex-wrap: wrap;
  gap: 20px;
}
.footer-copy {
  font-size: 0.8rem;
  color: var(--text-muted);
}
.footer-social { display: flex; gap: 12px; }
.social-btn {
  width: 36px; height: 36px;
  border-radius: 8px;
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  display: flex; align-items: center; justify-content: center;
  font-size: 0.85rem;
  color: var(--text-muted);
  transition: var(--transition-fast);
}
.social-btn:hover {
  border-color: rgba(96,165,250,0.3);
  color: var(--accent-blue);
  background: rgba(96,165,250,0.06);
}
.footer-legal { display: flex; gap: 20px; }
.footer-legal a { font-size: 0.78rem; color: var(--text-muted); transition: var(--transition-fast); }
.footer-legal a:hover { color: var(--text-primary); }

/* ===========================
   RESPONSIVE
=========================== */
@media (max-width: 1024px) {
  .hero-inner { grid-template-columns: 1fr; text-align: center; }
  .hero-sub { margin: 0 auto 40px; }
  .hero-ctas { justify-content: center; }
  .trusted-section { display: flex; flex-direction: column; align-items: center; }
  .hero-visual { max-width: 550px; margin: 0 auto; }
  .hero-badge-float-1 { top: -10px; right: 0; }
  .hero-badge-float-2 { bottom: 20px; left: 0; }
  .features-grid { grid-template-columns: repeat(2, 1fr); }
  .feature-card.wide { grid-column: span 1; }
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
  .courses-grid { grid-template-columns: repeat(2, 1fr); }
  .why-inner { grid-template-columns: 1fr; }
  .pricing-grid { grid-template-columns: 1fr; max-width: 440px; margin: 0 auto; }
  .faq-grid { grid-template-columns: 1fr; }
  .footer-top { grid-template-columns: 1fr 1fr; }
}

@media (max-width: 768px) {
  .nav-links, .nav-actions { display: none; }
  .hamburger { display: flex; }
  .features-grid { grid-template-columns: 1fr; }
  .courses-grid { grid-template-columns: 1fr; }
  .stats-grid { grid-template-columns: repeat(2, 1fr); gap: 24px; }
  .footer-top { grid-template-columns: 1fr; }
  .footer-bottom { flex-direction: column; align-items: flex-start; }
  .why-achievements { grid-template-columns: repeat(3, 1fr); }
  .testi-card { min-width: 300px; }
  .mockup-courses-row { grid-template-columns: 1fr; }
}

@media (max-width: 480px) {
  .hero-headline { font-size: 2.4rem; }
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
  .pricing-toggle { flex-direction: column; padding: 8px; }
  .cta-title { font-size: 2rem; }
}
</style>
</head>
<body>

<!-- Page Loader -->
<div id="page-loader">
  <div class="loader-inner">
    <div class="loader-logo">Luminary</div>
    <div class="loader-bar-track">
      <div class="loader-bar"></div>
    </div>
  </div>
</div>

<!-- Mouse Glow -->
<div id="mouse-glow"></div>

<!-- Mobile Nav Overlay -->
<div class="mobile-nav-overlay" id="mobileOverlay"></div>

<!-- Mobile Nav -->
<nav class="mobile-nav" id="mobileNav">
  <a href="#features">Features</a>
  <a href="#courses">Courses</a>
  <a href="#why">Why Us</a>
  <a href="#testimonials">Reviews</a>
  <a href="#pricing">Pricing</a>
  <a href="#faq">FAQ</a>
  <div style="margin-top:20px; display:flex; flex-direction:column; gap:10px;">
    <a href="#" class="btn btn-ghost" style="justify-content:center;">Log In</a>
    <a href="#" class="btn btn-primary" style="justify-content:center;">Get Started Free</a>
  </div>
</nav>

<!-- NAVBAR -->
<nav id="navbar">
  <div class="container">
    <div class="nav-inner">
      <a href="#" class="nav-logo">⚡ Luminary</a>
      <ul class="nav-links">
        <li><a href="#features">Features</a></li>
        <li><a href="#courses">Courses</a></li>
        <li><a href="#why">Why Us</a></li>
        <li><a href="#testimonials">Reviews</a></li>
        <li><a href="#pricing">Pricing</a></li>
        <li><a href="#faq">FAQ</a></li>
      </ul>
      <div class="nav-actions">
        <a href="#" class="nav-login">Log In</a>
        <a href="#" class="btn btn-primary" style="padding:10px 22px; font-size:0.875rem;">Get Started</a>
      </div>
      <button class="hamburger" id="hamburger" aria-label="Menu">
        <span></span><span></span><span></span>
      </button>
    </div>
  </div>
</nav>

<!-- HERO SECTION -->
<section id="hero">
  <div class="aurora-bg">
    <div class="aurora-blob"></div>
    <div class="aurora-blob"></div>
    <div class="aurora-blob"></div>
  </div>
  <div class="grid-overlay"></div>
  <div class="container">
    <div class="hero-inner">
      <div class="hero-content">
        <div class="hero-badge reveal">
          <span class="hero-badge-dot"></span>
          🎓 Trusted by 100,000+ learners worldwide
        </div>
        <h1 class="hero-headline reveal reveal-delay-1">
          Learn Smarter.<br><em>Build Your Future.</em>
        </h1>
        <p class="hero-sub reveal reveal-delay-2">
          The world's most advanced AI-powered learning platform. Master in-demand skills with personalized paths, live mentorship, and industry-recognized certifications.
        </p>
        <div class="hero-ctas reveal reveal-delay-3">
          <a href="#courses" class="btn btn-primary">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="13 17 18 12 13 7"/><polyline points="6 17 11 12 6 7"/></svg>
            Start Learning Free
          </a>
          <a href="#" class="btn-play">
            <span class="play-icon">
              <svg viewBox="0 0 24 24"><polygon points="5 3 19 12 5 21 5 3"/></svg>
            </span>
            Watch Demo
          </a>
        </div>
        <div class="trusted-section reveal reveal-delay-4">
          <div class="trusted-label">Trusted by teams at</div>
          <div class="trusted-logos">
            <span class="trusted-logo">Google</span>
            <span class="trusted-logo">Microsoft</span>
            <span class="trusted-logo">Amazon</span>
            <span class="trusted-logo">Stripe</span>
            <span class="trusted-logo">Meta</span>
          </div>
        </div>
      </div>

      <!-- Dashboard Mockup -->
      <div class="hero-visual reveal reveal-delay-2">
        <div style="position:relative;">
          <div class="dashboard-mockup">
            <div class="mockup-header">
              <div class="mockup-dots">
                <span></span><span></span><span></span>
              </div>
              <div class="mockup-title">Luminary Dashboard</div>
            </div>
            <div class="mockup-body">
              <div class="mockup-stats-row">
                <div class="mockup-stat">
                  <div class="mockup-stat-val">87%</div>
                  <div class="mockup-stat-lbl">Completion</div>
                </div>
                <div class="mockup-stat">
                  <div class="mockup-stat-val">14</div>
                  <div class="mockup-stat-lbl">Courses</div>
                </div>
                <div class="mockup-stat">
                  <div class="mockup-stat-val">6</div>
                  <div class="mockup-stat-lbl">Certs</div>
                </div>
              </div>
              <div class="mockup-progress-section">
                <div class="mockup-prog-title">Learning Progress</div>
                <div class="mockup-prog-item">
                  <div class="mockup-prog-label"><span>Machine Learning</span><span>78%</span></div>
                  <div class="mockup-prog-bar"><div class="mockup-prog-fill blue" style="--target-width:78%"></div></div>
                </div>
                <div class="mockup-prog-item">
                  <div class="mockup-prog-label"><span>React Advanced</span><span>91%</span></div>
                  <div class="mockup-prog-bar"><div class="mockup-prog-fill violet" style="--target-width:91%"></div></div>
                </div>
                <div class="mockup-prog-item">
                  <div class="mockup-prog-label"><span>Cloud Architecture</span><span>55%</span></div>
                  <div class="mockup-prog-bar"><div class="mockup-prog-fill cyan" style="--target-width:55%"></div></div>
                </div>
              </div>
              <div class="mockup-courses-row">
                <div class="mockup-course-card">
                  <div class="mockup-course-thumb thumb-blue">🤖</div>
                  <div class="mockup-course-name">Deep Learning Fundamentals</div>
                  <div class="mockup-course-prog"><div style="width:60%"></div></div>
                </div>
                <div class="mockup-course-card">
                  <div class="mockup-course-thumb thumb-violet">⚛️</div>
                  <div class="mockup-course-name">Advanced React Patterns</div>
                  <div class="mockup-course-prog"><div style="width:85%"></div></div>
                </div>
              </div>
            </div>
          </div>

          <!-- Floating badges -->
          <div class="hero-badge-float hero-badge-float-1 glass">
            <span class="badge-icon">🏆</span>
            <div>
              <div class="badge-text-bold">Certificate Earned</div>
              <div style="font-size:0.68rem; color:var(--text-muted);">Full-Stack Developer</div>
            </div>
          </div>
          <div class="hero-badge-float hero-badge-float-2 glass">
            <span class="badge-icon">🔥</span>
            <div>
              <div class="badge-text-bold">42-day streak!</div>
              <div style="font-size:0.68rem; color:var(--text-muted);">Keep it up 💪</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- STATS SECTION -->
<section id="stats">
  <div class="container">
    <div class="stats-grid">
      <div class="stat-item reveal">
        <div class="stat-number" data-count="100000" data-suffix="K+">0</div>
        <div class="stat-label">Active Students</div>
      </div>
      <div class="stat-item reveal reveal-delay-1">
        <div class="stat-number" data-count="5000" data-suffix="+">0</div>
        <div class="stat-label">Expert-Led Courses</div>
      </div>
      <div class="stat-item reveal reveal-delay-2">
        <div class="stat-number" data-count="98" data-suffix="%">0</div>
        <div class="stat-label">Success Rate</div>
      </div>
      <div class="stat-item reveal reveal-delay-3">
        <div class="stat-number" data-count="200" data-suffix="+">0</div>
        <div class="stat-label">Industry Partners</div>
      </div>
    </div>
  </div>
</section>

<!-- FEATURES SECTION -->
<section id="features">
  <div class="container">
    <div class="features-header">
      <div class="section-tag">Platform Features</div>
      <h2 class="section-title">Everything you need to<br><span class="gradient-text">learn without limits</span></h2>
      <p class="section-subtitle" style="margin:0 auto;">Built for ambitious learners who want cutting-edge tools, real mentors, and a community that propels them forward.</p>
    </div>
    <div class="features-grid">

      <div class="feature-card wide reveal" data-glow="blue">
        <div class="feature-icon-wrap icon-blue">🤖</div>
        <div class="feature-title">AI-Powered Personalization</div>
        <div class="feature-desc">Our intelligent engine analyzes your learning style, pace, and goals to create a fully adaptive curriculum. Get recommendations that feel hand-curated, powered by GPT-class models trained on millions of learning outcomes.</div>
        <div class="feature-card-glow glow-blue"></div>
      </div>

      <div class="feature-card reveal reveal-delay-1" data-glow="violet">
        <div class="feature-icon-wrap icon-violet">📡</div>
        <div class="feature-title">Live Mentorship</div>
        <div class="feature-desc">Book 1-on-1 sessions with industry experts from top tech companies. Real feedback, real guidance, real careers.</div>
        <div class="feature-card-glow glow-violet"></div>
      </div>

      <div class="feature-card reveal reveal-delay-2" data-glow="cyan">
        <div class="feature-icon-wrap icon-cyan">🏅</div>
        <div class="feature-title">Smart Certifications</div>
        <div class="feature-desc">Earn verifiable blockchain credentials recognized by 200+ partner companies. Your achievements, forever verified.</div>
        <div class="feature-card-glow glow-cyan"></div>
      </div>

      <div class="feature-card reveal" data-glow="blue">
        <div class="feature-icon-wrap icon-pink">📊</div>
        <div class="feature-title">Deep Analytics</div>
        <div class="feature-desc">Track every minute of your growth with beautiful, actionable insights. Know exactly where to focus next.</div>
        <div class="feature-card-glow glow-violet"></div>
      </div>

      <div class="feature-card reveal reveal-delay-1" data-glow="violet">
        <div class="feature-icon-wrap icon-green">🌐</div>
        <div class="feature-title">Global Community</div>
        <div class="feature-desc">Join 100K+ learners in dedicated Discord channels, weekly study groups, and global hackathons.</div>
        <div class="feature-card-glow glow-blue"></div>
      </div>

      <div class="feature-card wide reveal reveal-delay-2">
        <div class="feature-icon-wrap icon-orange">📱</div>
        <div class="feature-title">Learn Anywhere, Any Device</div>
        <div class="feature-desc">Seamlessly switch between web, iOS, and Android. Download courses for offline study. Your progress syncs instantly across all devices so you never lose momentum — whether you're on the subway or in a coffee shop at 2AM.</div>
        <div class="feature-card-glow glow-cyan"></div>
      </div>

      <div class="feature-card reveal">
        <div class="feature-icon-wrap icon-blue">💼</div>
        <div class="feature-title">Career Tracker</div>
        <div class="feature-desc">Map skills to real job requirements and track your readiness for your dream role in real-time.</div>
        <div class="feature-card-glow glow-blue"></div>
      </div>

      <div class="feature-card reveal reveal-delay-1">
        <div class="feature-icon-wrap icon-violet">🎯</div>
        <div class="feature-title">Project-Based Learning</div>
        <div class="feature-desc">Build a portfolio of real projects. Every course ends with something you can show, not just a certificate.</div>
        <div class="feature-card-glow glow-violet"></div>
      </div>

    </div>
  </div>
</section>

<!-- COURSES SECTION -->
<section id="courses">
  <div class="container">
    <div class="courses-header">
      <div>
        <div class="section-tag">Course Library</div>
        <h2 class="section-title">Explore 5,000+<br><span class="gradient-text">premium courses</span></h2>
      </div>
      <a href="#" class="btn btn-ghost" style="align-self:flex-end;">Browse All Courses →</a>
    </div>
    <div class="filter-row reveal">
      <button class="filter-btn active">All</button>
      <button class="filter-btn">AI & Machine Learning</button>
      <button class="filter-btn">Web Development</button>
      <button class="filter-btn">Data Science</button>
      <button class="filter-btn">Design</button>
      <button class="filter-btn">Cloud & DevOps</button>
      <button class="filter-btn">Mobile</button>
    </div>
    <div class="courses-grid">

      <div class="course-card reveal">
        <div class="course-thumb thumb-ai">
          🤖
          <div class="course-thumb-overlay"></div>
          <div class="course-badge badge-hot">🔥 Hot</div>
        </div>
        <div class="course-body">
          <div class="course-category">AI & Machine Learning</div>
          <div class="course-title">Complete Machine Learning & Deep Learning Bootcamp 2025</div>
          <div class="course-meta">
            <div class="course-meta-item"><span>⭐</span><span class="stars">4.9</span></div>
            <div class="course-meta-item">⏱ 48h</div>
            <div class="course-meta-item">👥 32K students</div>
          </div>
          <div class="course-instructor">
            <div class="instructor-avatar av-blue">AK</div>
            <div>
              <div class="instructor-name">Dr. Arjun Kapoor</div>
              <div class="instructor-role">Senior ML Engineer, Google</div>
            </div>
            <div class="course-price">$89</div>
          </div>
        </div>
      </div>

      <div class="course-card reveal reveal-delay-1">
        <div class="course-thumb thumb-web">
          ⚛️
          <div class="course-thumb-overlay"></div>
          <div class="course-badge badge-new">✨ New</div>
        </div>
        <div class="course-body">
          <div class="course-category">Web Development</div>
          <div class="course-title">Full-Stack React & Node.js: Build Production Apps</div>
          <div class="course-meta">
            <div class="course-meta-item"><span>⭐</span><span class="stars">4.8</span></div>
            <div class="course-meta-item">⏱ 62h</div>
            <div class="course-meta-item">👥 28K students</div>
          </div>
          <div class="course-instructor">
            <div class="instructor-avatar av-green">SM</div>
            <div>
              <div class="instructor-name">Sarah Mitchell</div>
              <div class="instructor-role">Staff Engineer, Stripe</div>
            </div>
            <div class="course-price">$79</div>
          </div>
        </div>
      </div>

      <div class="course-card reveal reveal-delay-2">
        <div class="course-thumb thumb-data">
          📊
          <div class="course-thumb-overlay"></div>
          <div class="course-badge badge-pop">⚡ Popular</div>
        </div>
        <div class="course-body">
          <div class="course-category">Data Science</div>
          <div class="course-title">Python for Data Science & Analytics Masterclass</div>
          <div class="course-meta">
            <div class="course-meta-item"><span>⭐</span><span class="stars">4.9</span></div>
            <div class="course-meta-item">⏱ 38h</div>
            <div class="course-meta-item">👥 41K students</div>
          </div>
          <div class="course-instructor">
            <div class="instructor-avatar av-pink">LR</div>
            <div>
              <div class="instructor-name">Lucas Reyes</div>
              <div class="instructor-role">Data Lead, Netflix</div>
            </div>
            <div class="course-price">$69</div>
          </div>
        </div>
      </div>

      <div class="course-card reveal">
        <div class="course-thumb thumb-design">
          🎨
          <div class="course-thumb-overlay"></div>
          <div class="course-badge badge-new">✨ New</div>
        </div>
        <div class="course-body">
          <div class="course-category">UI/UX Design</div>
          <div class="course-title">Figma to Production: Advanced UX Design Systems</div>
          <div class="course-meta">
            <div class="course-meta-item"><span>⭐</span><span class="stars">4.8</span></div>
            <div class="course-meta-item">⏱ 29h</div>
            <div class="course-meta-item">👥 19K students</div>
          </div>
          <div class="course-instructor">
            <div class="instructor-avatar av-orange">NJ</div>
            <div>
              <div class="instructor-name">Nina Jensen</div>
              <div class="instructor-role">Design Director, Figma</div>
            </div>
            <div class="course-price free">Free</div>
          </div>
        </div>
      </div>

      <div class="course-card reveal reveal-delay-1">
        <div class="course-thumb thumb-cloud">
          ☁️
          <div class="course-thumb-overlay"></div>
          <div class="course-badge badge-hot">🔥 Hot</div>
        </div>
        <div class="course-body">
          <div class="course-category">Cloud & DevOps</div>
          <div class="course-title">AWS Solutions Architect: From Zero to Certified</div>
          <div class="course-meta">
            <div class="course-meta-item"><span>⭐</span><span class="stars">4.7</span></div>
            <div class="course-meta-item">⏱ 54h</div>
            <div class="course-meta-item">👥 25K students</div>
          </div>
          <div class="course-instructor">
            <div class="instructor-avatar av-blue">TK</div>
            <div>
              <div class="instructor-name">Tyler Kim</div>
              <div class="instructor-role">Cloud Architect, AWS</div>
            </div>
            <div class="course-price">$99</div>
          </div>
        </div>
      </div>

      <div class="course-card reveal reveal-delay-2">
        <div class="course-thumb thumb-mobile">
          📱
          <div class="course-thumb-overlay"></div>
          <div class="course-badge badge-pop">⚡ Popular</div>
        </div>
        <div class="course-body">
          <div class="course-category">Mobile Development</div>
          <div class="course-title">React Native & Expo: Build Cross-Platform Apps</div>
          <div class="course-meta">
            <div class="course-meta-item"><span>⭐</span><span class="stars">4.8</span></div>
            <div class="course-meta-item">⏱ 44h</div>
            <div class="course-meta-item">👥 17K students</div>
          </div>
          <div class="course-instructor">
            <div class="instructor-avatar av-green">PL</div>
            <div>
              <div class="instructor-name">Priya Lamba</div>
              <div class="instructor-role">iOS Engineer, Apple</div>
            </div>
            <div class="course-price">$85</div>
          </div>
        </div>
      </div>

    </div>
  </div>
</section>

<!-- WHY CHOOSE US -->
<section id="why">
  <div class="container">
    <div class="why-inner">
      <!-- Visual Left -->
      <div class="why-visual reveal">
        <div class="why-mockup">
          <div class="why-mockup-header">
            <div class="wm-avatar">JD</div>
            <div>
              <div class="wm-name">Jamie Davidson</div>
              <div class="wm-sub">Software Engineer Track</div>
            </div>
            <div class="wm-badge">● On Track</div>
          </div>
          <div class="why-prog-items">
            <div class="why-prog-item">
              <div class="why-prog-header">
                <span>Technical Skills</span><span style="color:var(--accent-blue)">92%</span>
              </div>
              <div class="why-prog-bar">
                <div class="why-prog-fill" style="background:linear-gradient(90deg,#3b82f6,#60a5fa)" data-width="92"></div>
              </div>
            </div>
            <div class="why-prog-item">
              <div class="why-prog-header">
                <span>Problem Solving</span><span style="color:var(--accent-violet)">84%</span>
              </div>
              <div class="why-prog-bar">
                <div class="why-prog-fill" style="background:linear-gradient(90deg,#8b5cf6,#c084fc)" data-width="84"></div>
              </div>
            </div>
            <div class="why-prog-item">
              <div class="why-prog-header">
                <span>System Design</span><span style="color:var(--accent-cyan)">76%</span>
              </div>
              <div class="why-prog-bar">
                <div class="why-prog-fill" style="background:linear-gradient(90deg,#06b6d4,#22d3ee)" data-width="76"></div>
              </div>
            </div>
            <div class="why-prog-item">
              <div class="why-prog-header">
                <span>Interview Readiness</span><span style="color:var(--accent-green)">88%</span>
              </div>
              <div class="why-prog-bar">
                <div class="why-prog-fill" style="background:linear-gradient(90deg,#10b981,#34d399)" data-width="88"></div>
              </div>
            </div>
          </div>
          <div class="why-achievements">
            <div class="why-achieve">
              <div class="why-achieve-icon">🏆</div>
              <div class="why-achieve-text">Top 5%<br>Performer</div>
            </div>
            <div class="why-achieve">
              <div class="why-achieve-icon">🔥</div>
              <div class="why-achieve-text">62-Day<br>Streak</div>
            </div>
            <div class="why-achieve">
              <div class="why-achieve-icon">💎</div>
              <div class="why-achieve-text">8 Certs<br>Earned</div>
            </div>
          </div>
        </div>
      </div>
      <!-- Content Right -->
      <div class="why-content reveal reveal-delay-2">
        <div class="section-tag">Why Luminary</div>
        <h2 class="section-title">Not just courses.<br><span class="gradient-text">A career transformation.</span></h2>
        <p class="section-subtitle">We measure our success by your outcomes — job offers, promotions, and the skills that actually matter in the real world.</p>
        <div class="why-features">
          <div class="why-feature">
            <div class="why-feature-icon">🎯</div>
            <div>
              <div class="why-feature-title">Outcome-Focused Curriculum</div>
              <div class="why-feature-desc">Every course is reverse-engineered from real job descriptions and built with input from hiring managers at top companies.</div>
            </div>
          </div>
          <div class="why-feature">
            <div class="why-feature-icon">⚡</div>
            <div>
              <div class="why-feature-title">Learn 3x Faster with AI</div>
              <div class="why-feature-desc">Adaptive quizzes, instant AI feedback, and spaced repetition science keep you in the flow state where real learning happens.</div>
            </div>
          </div>
          <div class="why-feature">
            <div class="why-feature-icon">🤝</div>
            <div>
              <div class="why-feature-title">Job Placement Support</div>
              <div class="why-feature-desc">Resume reviews, mock interviews, and direct referrals to our 200+ hiring partner companies upon graduation.</div>
            </div>
          </div>
          <div class="why-feature">
            <div class="why-feature-icon">♾️</div>
            <div>
              <div class="why-feature-title">Lifetime Access & Updates</div>
              <div class="why-feature-desc">Tech evolves fast. Your courses update automatically so your knowledge never goes stale. Pay once, learn forever.</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- TESTIMONIALS -->
<section id="testimonials">
  <div class="container">
    <div class="testi-header">
      <div class="section-tag">Student Reviews</div>
      <h2 class="section-title">Loved by <span class="gradient-text">ambitious learners</span></h2>
      <p class="section-subtitle" style="margin:12px auto 0;">Don't take our word for it — hear from the people whose careers we've transformed.</p>
    </div>
    <div class="testi-carousel">
      <div class="testi-track" id="testiTrack">

        <div class="testi-card active">
          <div class="testi-stars">⭐⭐⭐⭐⭐</div>
          <p class="testi-text">"Within 4 months of completing the ML bootcamp, I landed a senior data scientist role at a Series B startup, doubling my previous salary. The AI tutoring actually kept me accountable and the projects in my portfolio sealed the deal."</p>
          <div class="testi-author">
            <div class="testi-avatar av-blue">RS</div>
            <div>
              <div class="testi-name">Riya Sharma</div>
              <div class="testi-role">Senior Data Scientist</div>
            </div>
            <div class="testi-company">TechVault</div>
          </div>
        </div>

        <div class="testi-card">
          <div class="testi-stars">⭐⭐⭐⭐⭐</div>
          <p class="testi-text">"I was a barista six months ago. Today I'm a junior frontend developer at a remote-first startup. Luminary's curriculum was exactly what hiring managers were looking for. The mock interview prep was invaluable."</p>
          <div class="testi-author">
            <div class="testi-avatar av-green">MC</div>
            <div>
              <div class="testi-name">Marcus Chen</div>
              <div class="testi-role">Frontend Developer</div>
            </div>
            <div class="testi-company">BuildHQ</div>
          </div>
        </div>

        <div class="testi-card">
          <div class="testi-stars">⭐⭐⭐⭐⭐</div>
          <p class="testi-text">"The cloud architecture course got me AWS certified in 8 weeks. My team lead noticed my new expertise immediately and I got promoted within 3 months. The instructor was hands-down the most experienced I've encountered online."</p>
          <div class="testi-author">
            <div class="testi-avatar av-pink">AP</div>
            <div>
              <div class="testi-name">Aisha Patel</div>
              <div class="testi-role">Cloud Solutions Architect</div>
            </div>
            <div class="testi-company">Infra.io</div>
          </div>
        </div>

        <div class="testi-card">
          <div class="testi-stars">⭐⭐⭐⭐⭐</div>
          <p class="testi-text">"As someone who tried 3 other platforms before, Luminary is in a completely different league. The adaptive learning actually works — it felt like having a personal tutor who knew exactly where I was struggling."</p>
          <div class="testi-author">
            <div class="testi-avatar av-orange">JW</div>
            <div>
              <div class="testi-name">James Walker</div>
              <div class="testi-role">Product Manager → Engineer</div>
            </div>
            <div class="testi-company">Notion</div>
          </div>
        </div>

        <div class="testi-card">
          <div class="testi-stars">⭐⭐⭐⭐⭐</div>
          <p class="testi-text">"The community alone is worth the price. I found my co-founder in a Luminary study group, and the connections I've made have opened doors I didn't even know existed. This is more than a learning platform."</p>
          <div class="testi-author">
            <div class="testi-avatar av-blue">SN</div>
            <div>
              <div class="testi-name">Sana Nakamura</div>
              <div class="testi-role">Startup Founder & CTO</div>
            </div>
            <div class="testi-company">FlowAI</div>
          </div>
        </div>

      </div>
    </div>
    <div class="testi-controls">
      <button class="testi-btn" id="testiPrev">‹</button>
      <div class="testi-dot active" data-idx="0"></div>
      <div class="testi-dot" data-idx="1"></div>
      <div class="testi-dot" data-idx="2"></div>
      <div class="testi-dot" data-idx="3"></div>
      <div class="testi-dot" data-idx="4"></div>
      <button class="testi-btn" id="testiNext">›</button>
    </div>
  </div>
</section>

<!-- PRICING -->
<section id="pricing">
  <div class="pricing-glow"></div>
  <div class="container">
    <div class="pricing-header">
      <div class="section-tag">Pricing</div>
      <h2 class="section-title">Simple, transparent <span class="gradient-text">pricing</span></h2>
      <p class="section-subtitle" style="margin:12px auto 32px;">No hidden fees. No surprise charges. Start free, upgrade when you're ready.</p>
      <div class="pricing-toggle">
        <div class="toggle-option active" id="toggleMonthly">Monthly</div>
        <div class="toggle-option" id="toggleYearly">Yearly <span class="toggle-badge">Save 40%</span></div>
      </div>
    </div>

    <div class="pricing-grid">
      <!-- Starter -->
      <div class="pricing-card reveal">
        <div class="plan-name">Starter</div>
        <div class="plan-price">
          <span class="plan-price-currency">$</span>
          <span class="plan-price-num" data-monthly="0" data-yearly="0">0</span>
          <span class="plan-price-period">/mo</span>
        </div>
        <div class="plan-desc">Perfect for curious learners who want to explore before committing. Includes a generous set of free courses.</div>
        <div class="plan-features">
          <div class="plan-feature"><span class="plan-feature-check">✓</span>10 free courses</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Community access</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Basic progress tracking</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Certificate of completion</div>
          <div class="plan-feature"><span class="plan-feature-x">✕</span><span style="color:var(--text-muted)">AI tutor access</span></div>
          <div class="plan-feature"><span class="plan-feature-x">✕</span><span style="color:var(--text-muted)">Live mentorship sessions</span></div>
          <div class="plan-feature"><span class="plan-feature-x">✕</span><span style="color:var(--text-muted)">Job placement support</span></div>
        </div>
        <button class="btn-plan btn-plan-outline">Get Started Free</button>
      </div>

      <!-- Pro (Popular) -->
      <div class="pricing-card popular reveal reveal-delay-1">
        <div class="popular-tag">Most Popular</div>
        <div class="plan-name">Pro</div>
        <div class="plan-price">
          <span class="plan-price-currency">$</span>
          <span class="plan-price-num" data-monthly="49" data-yearly="29">49</span>
          <span class="plan-price-period">/mo</span>
        </div>
        <div class="plan-desc">For serious learners ready to level up their careers. Full platform access with AI and mentorship included.</div>
        <div class="plan-features">
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Unlimited courses</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>AI tutor (unlimited)</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>4 mentor sessions/month</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Verified certificates</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Advanced analytics</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Offline downloads</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Job board access</div>
        </div>
        <button class="btn-plan btn-plan-primary">Start Pro Free — 7 Days</button>
      </div>

      <!-- Enterprise -->
      <div class="pricing-card reveal reveal-delay-2">
        <div class="plan-name">Enterprise</div>
        <div class="plan-price">
          <span class="plan-price-num" style="font-size:2.2rem; color:var(--text-primary)">Custom</span>
        </div>
        <div class="plan-desc">For teams and organizations that need advanced administration, custom content, and dedicated support.</div>
        <div class="plan-features">
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Everything in Pro</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Custom course creation</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Team admin dashboard</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>SSO & advanced security</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Dedicated success manager</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>SLA & priority support</div>
          <div class="plan-feature"><span class="plan-feature-check">✓</span>Custom integrations</div>
        </div>
        <button class="btn-plan btn-plan-outline">Contact Sales</button>
      </div>
    </div>
  </div>
</section>

<!-- FAQ -->
<section id="faq">
  <div class="container">
    <div class="faq-header">
      <div class="section-tag">FAQ</div>
      <h2 class="section-title">Everything you <span class="gradient-text">need to know</span></h2>
    </div>
    <div class="faq-grid">

      <div class="faq-item reveal">
        <div class="faq-question">
          What makes Luminary different from other platforms?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Luminary combines AI-powered personalization with real human mentorship and outcome-focused curricula. We don't just teach — we track your progress toward real career goals and connect you with hiring partners upon graduation.</div>
        </div>
      </div>

      <div class="faq-item reveal reveal-delay-1">
        <div class="faq-question">
          Can I try before subscribing to Pro?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Absolutely. The Starter plan is free forever with access to 10 full courses. Pro comes with a 7-day free trial — no credit card required. You can cancel anytime with no questions asked.</div>
        </div>
      </div>

      <div class="faq-item reveal reveal-delay-2">
        <div class="faq-question">
          Are the certificates recognized by employers?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Yes. Our certificates are verified on the blockchain and recognized by 200+ partner companies including Google, Microsoft, Stripe, and many Series A-C startups. Each certificate includes a unique verification URL you can share publicly.</div>
        </div>
      </div>

      <div class="faq-item reveal reveal-delay-3">
        <div class="faq-question">
          How does the AI tutor work?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Our AI tutor is available 24/7 within every course. It can answer questions, explain concepts in multiple ways, generate practice exercises tailored to your weak areas, and provide instant feedback on your code and project submissions.</div>
        </div>
      </div>

      <div class="faq-item reveal">
        <div class="faq-question">
          What if I'm not satisfied with my progress?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">We offer a 30-day money-back guarantee, no questions asked. We're so confident in our curriculum that if you don't see meaningful progress within 30 days, we'll issue a full refund immediately.</div>
        </div>
      </div>

      <div class="faq-item reveal reveal-delay-1">
        <div class="faq-question">
          How many mentor sessions do I get?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Pro members get 4 live mentor sessions per month (each 45 minutes) with industry experts. Enterprise plans include unlimited sessions. Sessions can be booked through our calendar integration and are available across all time zones.</div>
        </div>
      </div>

      <div class="faq-item reveal reveal-delay-2">
        <div class="faq-question">
          Can I learn at my own pace?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">100%. All courses are self-paced with no deadlines. Once you enroll, you have lifetime access including all future updates. Many of our students balance learning with full-time jobs — our mobile app makes it easy to learn in short, focused sessions.</div>
        </div>
      </div>

      <div class="faq-item reveal reveal-delay-3">
        <div class="faq-question">
          Do you offer team or corporate plans?
          <span class="faq-icon">+</span>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Yes! Our Enterprise plan includes team dashboards, custom course creation, SSO integration, and a dedicated customer success manager. We work with teams from 5 to 5,000+ people. Contact our sales team for a custom demo and pricing.</div>
        </div>
      </div>

    </div>
  </div>
</section>

<!-- FINAL CTA -->
<section id="cta">
  <div class="cta-bg"></div>
  <div class="cta-grid-overlay"></div>
  <div class="container">
    <div class="cta-inner reveal">
      <div class="section-tag" style="margin:0 auto 24px;">Start Today</div>
      <h2 class="cta-title">Your future self<br>starts <em style="font-style:normal; background:var(--gradient-primary); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text;">right now</em></h2>
      <p class="cta-sub">Join 100,000+ learners already transforming their careers. No credit card required. Cancel anytime. Just pure, focused growth.</p>
      <div class="cta-actions">
        <a href="#" class="btn btn-primary" style="padding:16px 36px; font-size:1rem;">
          🚀 Start Learning Free
        </a>
        <a href="#courses" class="btn btn-ghost" style="padding:16px 28px; font-size:1rem;">
          Explore Courses
        </a>
      </div>
      <div class="cta-guarantee">
        <span>🔒</span>
        <span>30-day money-back guarantee · No credit card required · Cancel anytime</span>
      </div>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div class="container">
    <div class="footer-top">
      <div class="footer-brand">
        <div class="footer-logo">⚡ Luminary</div>
        <p class="footer-desc">The world's most intelligent learning platform. Built for ambitious professionals who refuse to stand still.</p>
        <div class="footer-newsletter">
          <input type="email" placeholder="your@email.com" />
          <button>Subscribe</button>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Platform</div>
        <div class="footer-links">
          <a href="#">Browse Courses</a>
          <a href="#">AI Tutor</a>
          <a href="#">Live Classes</a>
          <a href="#">Certifications</a>
          <a href="#">Mobile App</a>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Company</div>
        <div class="footer-links">
          <a href="#">About Us</a>
          <a href="#">Careers</a>
          <a href="#">Blog</a>
          <a href="#">Press Kit</a>
          <a href="#">Partners</a>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Support</div>
        <div class="footer-links">
          <a href="#">Help Center</a>
          <a href="#">Community</a>
          <a href="#">Contact Us</a>
          <a href="#">Status</a>
          <a href="#">Roadmap</a>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Resources</div>
        <div class="footer-links">
          <a href="#">Free Courses</a>
          <a href="#">Tutorials</a>
          <a href="#">Podcast</a>
          <a href="#">Newsletter</a>
          <a href="#">Affiliate</a>
        </div>
      </div>
    </div>
    <div class="footer-bottom">
      <div class="footer-copy">© 2025 Luminary Technologies, Inc. All rights reserved.</div>
      <div class="footer-social">
        <a href="#" class="social-btn" title="Twitter">𝕏</a>
        <a href="#" class="social-btn" title="LinkedIn">in</a>
        <a href="#" class="social-btn" title="YouTube">▶</a>
        <a href="#" class="social-btn" title="GitHub">⬡</a>
        <a href="#" class="social-btn" title="Discord">◈</a>
      </div>
      <div class="footer-legal">
        <a href="#">Privacy Policy</a>
        <a href="#">Terms of Service</a>
        <a href="#">Cookie Policy</a>
      </div>
    </div>
  </div>
</footer>

<script>
// ===========================
// PAGE LOADER
// ===========================
window.addEventListener('load', () => {
  setTimeout(() => {
    const loader = document.getElementById('page-loader');
    loader.classList.add('hidden');
    // Trigger hero animations
    document.querySelectorAll('#hero .reveal').forEach((el, i) => {
      setTimeout(() => el.classList.add('visible'), i * 120);
    });
  }, 1600);
});

// ===========================
// MOUSE GLOW
// ===========================
const mouseGlow = document.getElementById('mouse-glow');
document.addEventListener('mousemove', (e) => {
  mouseGlow.style.left = e.clientX + 'px';
  mouseGlow.style.top = e.clientY + 'px';
});

// ===========================
// NAVBAR SCROLL
// ===========================
const navbar = document.getElementById('navbar');
const navLinks = document.querySelectorAll('.nav-links a');
const sections = document.querySelectorAll('section[id]');

window.addEventListener('scroll', () => {
  if (window.scrollY > 60) {
    navbar.classList.add('scrolled');
  } else {
    navbar.classList.remove('scrolled');
  }
  // Active nav link
  let current = '';
  sections.forEach(sec => {
    if (window.scrollY >= sec.offsetTop - 120) current = sec.id;
  });
  navLinks.forEach(a => {
    a.classList.remove('active');
    if (a.getAttribute('href') === '#' + current) a.classList.add('active');
  });
});

// ===========================
// MOBILE MENU
// ===========================
const hamburger = document.getElementById('hamburger');
const mobileNav = document.getElementById('mobileNav');
const mobileOverlay = document.getElementById('mobileOverlay');

function closeMobileNav() {
  hamburger.classList.remove('open');
  mobileNav.classList.remove('open');
  mobileOverlay.classList.remove('open');
  document.body.style.overflow = '';
}

hamburger.addEventListener('click', () => {
  hamburger.classList.toggle('open');
  mobileNav.classList.toggle('open');
  mobileOverlay.classList.toggle('open');
  document.body.style.overflow = mobileNav.classList.contains('open') ? 'hidden' : '';
});
mobileOverlay.addEventListener('click', closeMobileNav);
document.querySelectorAll('.mobile-nav a').forEach(a => a.addEventListener('click', closeMobileNav));

// ===========================
// SMOOTH SCROLL
// ===========================
document.querySelectorAll('a[href^="#"]').forEach(a => {
  a.addEventListener('click', (e) => {
    const target = document.querySelector(a.getAttribute('href'));
    if (target) {
      e.preventDefault();
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });
});

// ===========================
// SCROLL REVEAL
// ===========================
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
    }
  });
}, { threshold: 0.12, rootMargin: '0px 0px -60px 0px' });

document.querySelectorAll('.reveal').forEach(el => revealObserver.observe(el));

// ===========================
// COUNTER ANIMATION
// ===========================
function animateCounter(el) {
  const target = parseInt(el.dataset.count);
  const suffix = el.dataset.suffix || '';
  const duration = 2000;
  const step = target / (duration / 16);
  let current = 0;

  // Format number
  function format(n) {
    if (target >= 1000) {
      return Math.round(n / 1000) + suffix;
    }
    return Math.round(n) + suffix;
  }

  const timer = setInterval(() => {
    current = Math.min(current + step, target);
    el.textContent = format(current);
    if (current >= target) clearInterval(timer);
  }, 16);
}

const counterObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting && !entry.target.dataset.counted) {
      entry.target.dataset.counted = '1';
      animateCounter(entry.target);
    }
  });
}, { threshold: 0.5 });

document.querySelectorAll('[data-count]').forEach(el => counterObserver.observe(el));

// ===========================
// FEATURE CARD SPOTLIGHT
// ===========================
document.querySelectorAll('.feature-card').forEach(card => {
  card.addEventListener('mousemove', (e) => {
    const rect = card.getBoundingClientRect();
    const x = ((e.clientX - rect.left) / rect.width) * 100;
    const y = ((e.clientY - rect.top) / rect.height) * 100;
    card.style.setProperty('--mouse-x', x + '%');
    card.style.setProperty('--mouse-y', y + '%');
  });
});

// ===========================
// PROGRESS BARS (WHY SECTION)
// ===========================
const progressObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.querySelectorAll('.why-prog-fill').forEach(bar => {
        bar.style.width = bar.dataset.width + '%';
      });
    }
  });
}, { threshold: 0.4 });

const whySection = document.getElementById('why');
if (whySection) progressObserver.observe(whySection);

// ===========================
// TESTIMONIAL SLIDER
// ===========================
const track = document.getElementById('testiTrack');
const dots = document.querySelectorAll('.testi-dot');
const cards = document.querySelectorAll('.testi-card');
let currentSlide = 0;
let autoSlideTimer;

function goToSlide(idx) {
  const cardWidth = cards[0].offsetWidth + 24; // gap
  track.style.transform = `translateX(-${idx * cardWidth}px)`;
  dots.forEach(d => d.classList.remove('active'));
  dots[idx].classList.add('active');
  cards.forEach(c => c.classList.remove('active'));
  cards[idx].classList.add('active');
  currentSlide = idx;
}

function nextSlide() {
  goToSlide((currentSlide + 1) % cards.length);
}
function prevSlide() {
  goToSlide((currentSlide - 1 + cards.length) % cards.length);
}

document.getElementById('testiNext').addEventListener('click', () => {
  nextSlide(); resetTimer();
});
document.getElementById('testiPrev').addEventListener('click', () => {
  prevSlide(); resetTimer();
});
dots.forEach(d => {
  d.addEventListener('click', () => {
    goToSlide(parseInt(d.dataset.idx));
    resetTimer();
  });
});

function resetTimer() {
  clearInterval(autoSlideTimer);
  autoSlideTimer = setInterval(nextSlide, 4500);
}
autoSlideTimer = setInterval(nextSlide, 4500);

window.addEventListener('resize', () => goToSlide(currentSlide));

// ===========================
// PRICING TOGGLE
// ===========================
const toggleMonthly = document.getElementById('toggleMonthly');
const toggleYearly = document.getElementById('toggleYearly');
let isYearly = false;

function updatePricing() {
  document.querySelectorAll('.plan-price-num[data-monthly]').forEach(el => {
    const val = isYearly ? el.dataset.yearly : el.dataset.monthly;
    el.textContent = val;
  });
}

toggleMonthly.addEventListener('click', () => {
  isYearly = false;
  toggleMonthly.classList.add('active');
  toggleYearly.classList.remove('active');
  updatePricing();
});
toggleYearly.addEventListener('click', () => {
  isYearly = true;
  toggleYearly.classList.add('active');
  toggleMonthly.classList.remove('active');
  updatePricing();
});

// ===========================
// FAQ ACCORDION
// ===========================
document.querySelectorAll('.faq-item').forEach(item => {
  const question = item.querySelector('.faq-question');
  question.addEventListener('click', () => {
    const isOpen = item.classList.contains('open');
    // Close all
    document.querySelectorAll('.faq-item').forEach(i => i.classList.remove('open'));
    if (!isOpen) item.classList.add('open');
  });
});

// ===========================
// COURSE FILTER BUTTONS
// ===========================
document.querySelectorAll('.filter-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    // Animation shimmer
    document.querySelectorAll('.course-card').forEach((card, i) => {
      card.style.opacity = '0';
      card.style.transform = 'translateY(20px)';
      setTimeout(() => {
        card.style.transition = 'opacity 0.4s ease, transform 0.4s ease';
        card.style.opacity = '1';
        card.style.transform = 'translateY(0)';
      }, i * 80);
    });
  });
});

// ===========================
// PARALLAX SUBTLE
// ===========================
window.addEventListener('scroll', () => {
  const scrollY = window.scrollY;
  document.querySelectorAll('.aurora-blob').forEach((blob, i) => {
    const speed = (i + 1) * 0.05;
    blob.style.transform = `translate(0, ${scrollY * speed}px)`;
  });
});
</script>
</body>
</html>