import { siGithub, siApple, siSwift } from 'simple-icons'
import {
  Sun,
  Moon,
  Monitor,
  Languages,
  Globe,
  ChevronDown,
  ArrowUpRight,
  ArrowRight,
  ArrowLeft,
  ArrowUp,
  ArrowDown,
  Play,
  Box,
  Boxes,
  Network,
  Layers,
  Layers3,
  Smartphone,
  Search,
  Check,
  Menu,
  Rotate3d,
  RotateCcw,
  X,
  Clock,
  ChevronRight,
  Ellipsis,
  List,
  Maximize,
  Minus,
  Plus,
  Home,
  Settings,
  Copy,
  Database,
  BookOpen,
  GitBranch,
  Workflow,
  ChartNoAxesColumn,
  PanelTop,
  FileCode2,
  TestTubeDiagonal,
  Package,
  CodeXml,
  Filter,
  Move3d,
  ChevronLeft,
  Pin,
  Expand,
  Terminal,
  ZoomIn,
  ZoomOut,
  SquareStack,
  ScanLine,
  MousePointerClick,
  Wifi,
  BatteryFull,
  Volume2,
  Contact,
  TriangleAlert,
  History,
  Info,
} from 'lucide'
const icons = {
  Sun,
  Moon,
  Monitor,
  Languages,
  Globe,
  ChevronDown,
  ArrowUpRight,
  ArrowRight,
  ArrowLeft,
  ArrowUp,
  ArrowDown,
  Play,
  Box,
  Boxes,
  Network,
  Layers,
  Layers3,
  Smartphone,
  Search,
  Check,
  Menu,
  Rotate3d,
  RotateCcw,
  X,
  Clock,
  ChevronRight,
  Ellipsis,
  List,
  Maximize,
  Minus,
  Plus,
  Home,
  Settings,
  Copy,
  Database,
  BookOpen,
  GitBranch,
  Workflow,
  ChartNoAxesColumn,
  PanelTop,
  FileCode2,
  TestTubeDiagonal,
  Package,
  CodeXml,
  Filter,
  Move3d,
  ChevronLeft,
  Pin,
  Expand,
  Terminal,
  ZoomIn,
  ZoomOut,
  SquareStack,
  ScanLine,
  MousePointerClick,
  Wifi,
  BatteryFull,
  Volume2,
  Contact,
  TriangleAlert,
  History,
  Info,
}
export function icon(name, size = 18) {
  const logo = { Github: siGithub, Apple: siApple, Swift: siSwift }[name]
  const shape = logo
    ? '<path d="' + logo.path + '"/>'
    : icons[name]
        .map(
          ([tag, attrs]) =>
            '<' +
            tag +
            ' ' +
            Object.entries(attrs)
              .map(([key, value]) => key + '="' + value + '"')
              .join(' ') +
            '/>',
        )
        .join('')
  return (
    '<svg aria-hidden="true" width="' +
    size +
    '" height="' +
    size +
    '" viewBox="0 0 24 24" ' +
    (logo
      ? 'fill="currentColor"'
      : 'fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"') +
    '>' +
    shape +
    '</svg>'
  )
}
export const $ = (s) => document.querySelector(s)
export const $$ = (s) => Array.from(document.querySelectorAll(s))
export const esc = (value) =>
  String(value ?? '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
export const repo = 'https://github.com/JobsKits/JobsSwiftBaseConfigDemo'
export const external = (url, body, style = '') =>
  '<a class="' +
  style +
  '" target="_blank" rel="noopener noreferrer" href="' +
  esc(url) +
  '">' +
  body +
  '</a>'
export function src(file, label, tree = false) {
  if (!file) return ''
  const url = file.startsWith('https://')
    ? file
    : repo + (tree ? '/tree/main/' : '/blob/main/') + file.split('/').map(encodeURIComponent).join('/')
  return external(url, esc(label || file) + ' ' + icon('ArrowUpRight', 15), 'source')
}
export const read = (key, fallback = 'auto') => {
  try {
    return localStorage.getItem('jobs.swift.' + key) ?? fallback
  } catch {
    return fallback
  }
}
export const save = (key, value) => {
  try {
    localStorage.setItem('jobs.swift.' + key, value)
  } catch {}
}
export const btn = (action, name, label, body = '') =>
  '<button data-act="' +
  action +
  '" title="' +
  esc(label) +
  '" aria-label="' +
  esc(label) +
  '">' +
  (name ? icon(name) : '') +
  body +
  '</button>'
let timer
export function notice(text) {
  $('#notice').textContent = text
  clearTimeout(timer)
  timer = setTimeout(() => ($('#notice').textContent = ''), 2200)
}
export function copy(text) {
  navigator.clipboard
    ?.writeText(text)
    .then(() => notice('✓ ' + t('copy')))
    .catch(() => window.prompt(t('copy'), text)) ?? window.prompt(t('copy'), text)
}

const keys =
  'home lab graph docs review try source pods demos groups score rotate search theme language day night auto close back tests architecture podfile workflow scripts build git all copy reset zoomIn zoomOut enlarge noMatch full quick details prev next'.split(
    ' ',
  )
export const locales = {
  'zh-Hans': [
    '🇨🇳 简体中文',
    '概览|交互体验|依赖图谱|工程指南|项目评估|在线体验|查看源码|自研组件|功能示例|功能分组|综合评分|拖动旋转 · 点击体验|搜索|主题|语言|白天|黑夜|跟随系统|关闭|返回|自动化测试|项目架构|Podfile 解耦|安装工作流|脚本清单|构建阶段|Git 过滤器|全部|复制|复位|放大|缩小|全屏查看|未找到匹配项|完整流程 · YES|精简流程|详情|上一个|下一个',
    '为 iOS 开发者打造的 Swift 工程实践库。从 UIKit 交互到跨端集成，在线体验 {n} 个功能示例。',
  ],
  'zh-Hant': [
    '🇨🇳 繁體中文',
    '概覽|互動體驗|依賴圖譜|工程指南|專案評估|線上體驗|檢視原始碼|自研元件|功能範例|功能分組|綜合評分|拖曳旋轉 · 點擊體驗|搜尋|主題|語言|白天|黑夜|跟隨系統|關閉|返回|自動化測試|專案架構|Podfile 解耦|安裝流程|指令碼清單|建置階段|Git 篩選器|全部|複製|重設|放大|縮小|全螢幕|找不到項目|完整流程 · YES|精簡流程|詳情|上一個|下一個',
    '給 iOS 開發者的 Swift 工程實作庫。從 UIKit 互動到跨端整合，探索 {n} 個功能範例。',
  ],
  en: [
    '🇺🇸 English',
    'Overview|Playground|Dependencies|Guide|Review|Try the app|View source|Custom Pods|Demos|Categories|Project score|Drag to rotate · Click to try|Search|Theme|Language|Light|Dark|System|Close|Back|Automated tests|Architecture|Podfile split|Install workflow|Scripts|Build phases|Git filters|All|Copy|Reset|Zoom in|Zoom out|Full screen|No matches|Full · YES|Minimal|Details|Previous|Next',
    'A Swift reference project for iOS developers. Explore {n} examples, from UIKit interactions to cross-platform integration.',
  ],
  ja: [
    '🇯🇵 日本語',
    '概要|体験|依存関係|ガイド|評価|デモを試す|ソース|自作 Pod|デモ|カテゴリ|総合評価|ドラッグで回転・クリックで体験|検索|テーマ|言語|ライト|ダーク|システム|閉じる|戻る|自動テスト|構成|Podfile 分割|インストール|スクリプト|ビルド|Git フィルター|すべて|コピー|リセット|拡大|縮小|全画面|該当なし|完全 · YES|簡易|詳細|前へ|次へ',
    'iOS 開発者向けの Swift 実践集。UIKit の操作からクロスプラットフォーム連携まで、{n} 件のデモを探索できます。',
  ],
  fr: [
    '🇫🇷 Français',
    'Aperçu|Démo|Dépendances|Guide|Évaluation|Essayer|Code source|Pods maison|Démos|Catégories|Note globale|Glisser pour tourner · Cliquer pour tester|Rechercher|Thème|Langue|Clair|Sombre|Système|Fermer|Retour|Tests automatisés|Architecture|Podfile séparé|Installation|Scripts|Compilation|Filtres Git|Tout|Copier|Réinitialiser|Agrandir|Réduire|Plein écran|Aucun résultat|Complet · YES|Minimal|Détails|Précédent|Suivant',
    'Un projet Swift pour les développeurs iOS. Explorez {n} exemples, des interactions UIKit aux intégrations multiplateformes.',
  ],
  es: [
    '🇪🇸 Español',
    'Inicio|Demo|Dependencias|Guía|Evaluación|Probar|Ver código|Pods propios|Demos|Categorías|Puntuación|Arrastra para girar · Pulsa para probar|Buscar|Tema|Idioma|Claro|Oscuro|Sistema|Cerrar|Volver|Pruebas automáticas|Arquitectura|División de Podfile|Instalación|Scripts|Compilación|Filtros Git|Todo|Copiar|Restablecer|Ampliar|Reducir|Pantalla completa|Sin resultados|Completo · YES|Mínimo|Detalles|Anterior|Siguiente',
    'Un proyecto Swift para desarrolladores iOS. Descubre {n} ejemplos, desde UIKit hasta la integración multiplataforma.',
  ],
  de: [
    '🇩🇪 Deutsch',
    'Überblick|Demo|Abhängigkeiten|Handbuch|Bewertung|Ausprobieren|Quellcode|Eigene Pods|Beispiele|Kategorien|Bewertung|Ziehen zum Drehen · Klicken zum Testen|Suche|Design|Sprache|Hell|Dunkel|System|Schließen|Zurück|Automatisierte Tests|Architektur|Podfile-Trennung|Installation|Skripte|Build-Phasen|Git-Filter|Alle|Kopieren|Zurücksetzen|Vergrößern|Verkleinern|Vollbild|Keine Treffer|Vollständig · YES|Kompakt|Details|Zurück|Weiter',
    'Ein Swift-Projekt für iOS-Entwickler. Entdecke {n} Beispiele von UIKit bis zur plattformübergreifenden Integration.',
  ],
  ru: [
    '🇷🇺 Русский',
    'Обзор|Демо|Зависимости|Гид|Оценка|Попробовать|Исходники|Свои модули|Примеры|Категории|Оценка|Тяните для поворота · Нажмите для запуска|Поиск|Тема|Язык|Светлая|Тёмная|Системная|Закрыть|Назад|Автотесты|Архитектура|Разделение Podfile|Установка|Скрипты|Сборка|Фильтры Git|Все|Копировать|Сбросить|Увеличить|Уменьшить|Во весь экран|Нет совпадений|Полный · YES|Краткий|Подробнее|Назад|Далее',
    'Проект Swift для разработчиков iOS. Изучите {n} примеров от UIKit до кроссплатформенной интеграции.',
  ],
  ko: [
    '🇰🇷 한국어',
    '개요|체험|종속성|가이드|평가|체험하기|소스 보기|자체 Pod|예제|분류|종합 점수|드래그하여 회전 · 클릭하여 체험|검색|테마|언어|밝게|어둡게|시스템|닫기|뒤로|자동 테스트|아키텍처|Podfile 분리|설치 과정|스크립트|빌드 단계|Git 필터|전체|복사|초기화|확대|축소|전체 화면|결과 없음|전체 · YES|간소화|상세|이전|다음',
    'iOS 개발자를 위한 Swift 실전 프로젝트. UIKit부터 크로스 플랫폼 통합까지 {n}개 예제를 살펴보세요.',
  ],
  bo: [
    '🇨🇳 བོད་ཡིག',
    'མདོར་བསྡུས།|ཚོད་ལྟ།|འབྲེལ་བ།|ལམ་སྟོན།|དཔྱད་འཇོག|ཚོད་ལྟ།|ཨང་རྟགས།|རང་བཟོ།|དཔེ་མཚོན།|རིགས།|སྐར་གྲངས།|འདྲུད་ནས་སྐོར།|འཚོལ།|བརྗོད་གཞི།|སྐད་ཡིག|དཀར་པོ།|ནག་པོ།|མ་ལག|ཁ་རྒྱག|ཕྱིར་ལོག|རང་འགུལ་ཚོད་ལྟ།|སྒྲོམ་གཞི།|Podfile|སྒྲིག་འཇུག|ཡིག་ཆ།|བཟོ་སྐྲུན།|Git|ཚང་མ།|འདྲ་བཤུས།|བསྐྱར་སྒྲིག|ཆེར་གཏོང་།|ཆུང་གཏོང་།|བརྙན་ཡོལ་གང་།|མ་རྙེད།|ཆ་ཚང་། YES|བསྡུས་པ།|ཞིབ་ཕྲ།|སྔ་མ།|རྗེས་མ།',
    'iOS གསར་སྤེལ་བའི་ Swift དཔེ་མཚོན། UIKit དང་ལས་སྟེགས་མང་པོའི་དཔེ་མཚོན་ {n} ལ་གཟིགས།',
  ],
}
export const preferred = () =>
  navigator.languages
    .map((l) => (/^zh/i.test(l) ? (/Hant|TW|HK|MO/i.test(l) ? 'zh-Hant' : 'zh-Hans') : l.split('-')[0]))
    .find((l) => locales[l]) || 'zh-Hans'
export let lang
export const zh = () => lang.startsWith('zh')
export const tr = (cn, en) => (zh() ? cn : en)
export function localize() {
  const choice = read('language')
  lang = Object.hasOwn(locales, choice) ? choice : preferred()
  document.documentElement.lang = lang
}
export const t = (k) => locales[lang][1].split('|')[keys.indexOf(k)] || k
localize()

// Only the lower playground has shareable URL routes. The hero owns its navigation.
export function goLab(id, origin) {
  const stage = origin?.closest('#stage')
  if (stage) {
    stage.dispatchEvent(new CustomEvent('demo', { detail: id }))
    return
  }
  const hash = '#lab/' + id
  if (location.hash === hash) window.dispatchEvent(new HashChangeEvent('hashchange'))
  else location.hash = hash
}
