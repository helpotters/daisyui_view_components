/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./app/components/**/*.{html,erb,rb}",
    "./app/javascript/**/*.{js,jsx}",
    "./test/dummy/app/views/**/*.{html,erb}",
    "./test/dummy/app/components/**/*.{html,erb,rb}",
    "./daisyui-classes.html" // Backup file with all DaisyUI classes as literal strings
  ],
  theme: { extend: {} },
  plugins: [require("daisyui")],
  daisyui: { themes: true },
  safelist: [
    // Button classes
    'btn',
    { pattern: /^btn-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error|outline|dash|soft|ghost|link|square|circle|wide|block|active|disabled)$/ },
    
    // Card classes
    'card',
    { pattern: /^card-(xs|sm|md|lg|xl|border|dash|side|compact)$/ },
    'card-body',
    'card-actions',
    'image-full',
    'glass',
    'lg:card-side',
    
    // Badge classes
    'badge',
    { pattern: /^badge-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error|outline|dash|soft|ghost)$/ },
    
    // Input classes
    'input',
    { pattern: /^input-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error|ghost|bordered)$/ },
    'appearance-none',
    
    // Textarea classes
    'textarea',
    { pattern: /^textarea-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error|ghost)$/ },
    
    // Select classes
    'select',
    { pattern: /^select-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error|ghost)$/ },
    
    // Toggle classes
    'toggle',
    { pattern: /^toggle-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Checkbox classes
    'checkbox',
    { pattern: /^checkbox-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Radio classes
    'radio',
    { pattern: /^radio-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Range classes
    'range',
    { pattern: /^range-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Rating classes
    'rating',
    { pattern: /^rating-(xs|sm|md|lg|xl|half)$/ },
    
    // File input classes
    'file-input',
    { pattern: /^file-input-(xs|sm|md|lg|xl|primary|secondary|accent|neutral|info|success|warning|error|bordered)$/ },
    
    // Alert classes
    'alert',
    { pattern: /^alert-(primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Toast classes
    'toast',
    { pattern: /^toast-(top|bottom|start|center|end)$/ },
    
    // Tooltip classes
    'tooltip',
    { pattern: /^tooltip-(top|bottom|left|right|primary|secondary|accent|neutral|info|success|warning|error|open)$/ },
    'tooltip-content',
    
    // Progress classes
    'progress',
    { pattern: /^progress-(primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Radial progress classes
    'radial-progress',
    { pattern: /^radial-progress-(primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Loading classes
    'loading',
    { pattern: /^loading-(spinner|dots|ring|ball|bars|infinity)$/ },
    
    // Skeleton classes
    'skeleton',
    'skeleton-text',
    
    // Avatar classes
    'avatar',
    { pattern: /^avatar-(xs|sm|md|lg|xl|online|offline|placeholder)$/ },
    'avatar-group',
    
    // Table classes
    'table',
    { pattern: /^table-(xs|sm|md|lg|xl|zebra|pin-rows|pin-cols)$/ },
    
    // Modal classes
    'modal',
    'modal-box',
    'modal-backdrop',
    'modal-open',
    'modal-action',
    
    // Dropdown classes
    'dropdown',
    'dropdown-content',
    { pattern: /^dropdown-(top|bottom|left|right|end|open)$/ },
    
    // Menu classes
    'menu',
    'menu-item',
    'menu-title',
    { pattern: /^menu-(xs|sm|md|lg|xl|horizontal|vertical|compact|normal)$/ },
    
    // Navbar classes
    'navbar',
    'navbar-start',
    'navbar-center',
    'navbar-end',
    
    // Breadcrumbs classes
    'breadcrumbs',
    
    // Steps classes
    'steps',
    'step',
    { pattern: /^step-(primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Tab classes
    'tabs',
    'tab',
    { pattern: /^tab-(xs|sm|md|lg|xl|bordered|lifted|boxed|active|disabled)$/ },
    
    // Pagination classes
    'pagination',
    
    // Link classes
    'link',
    { pattern: /^link-(primary|secondary|accent|neutral|info|success|warning|error|hover)$/ },
    
    // Accordion classes
    'collapse',
    'collapse-title',
    'collapse-content',
    { pattern: /^(collapse|collapse-title|collapse-content)-(arrow|plus|minus|open|close)$/ },
    
    // Carousel classes
    'carousel',
    'carousel-item',
    { pattern: /^carousel-(vertical|horizontal)$/ },
    
    // Chat bubble classes
    'chat',
    'chat-start',
    'chat-end',
    'chat-bubble',
    { pattern: /^chat-bubble-(primary|secondary|accent|neutral|info|success|warning|error)$/ },
    
    // Stat classes
    'stats',
    'stat',
    'stat-title',
    'stat-value',
    'stat-desc',
    'stat-figure',
    'stat-actions',
    
    // Countdown classes
    'countdown',
    
    // Divider classes
    'divider',
    { pattern: /^divider-(horizontal|vertical|start|end)$/ },
    
    // Drawer classes
    'drawer',
    'drawer-content',
    'drawer-side',
    'drawer-toggle',
    { pattern: /^drawer-(open|end)$/ },
    
    // Footer classes
    'footer',
    { pattern: /^footer-(center|items-center)$/ },
    
    // Hero classes
    'hero',
    'hero-content',
    { pattern: /^hero-(overlay|min-h-screen|min-h-full)$/ },
    
    // Indicator classes
    'indicator',
    'indicator-item',
    { pattern: /^indicator-(start|center|end|top|bottom|middle)$/ },
    
    // Join classes
    'join',
    { pattern: /^join-(vertical|horizontal)$/ },
    
    // Stack classes
    'stack',
    
    // Mask classes
    'mask',
    { pattern: /^mask-(squircle|decagon|diamond|heart|hexagon|hexagon-2|octagon|parallelogram|pentagon|square|star|star-2|triangle|triangle-2|triangle-3|triangle-4)$/ },
    
    // Mockup classes
    'mockup-browser',
    'mockup-code',
    'mockup-phone',
    'mockup-window',
    
    // Swap classes
    'swap',
    'swap-on',
    'swap-off',
    'swap-active',
    'swap-rotate',
    'swap-flip',
    
    // FAB classes
    'fab',
    'fab-horizontal',
    'fab-vertical',
    
    // Dock classes
    'dock',
    'dock-item',
    
    // List classes
    'list',
    'list-item',
    
    // KBD classes
    'kbd',
    { pattern: /^kbd-(xs|sm|md|lg|xl)$/ },
    
    // Status classes
    'status',
    { pattern: /^status-(online|offline|away|busy)$/ },
    
    // Text rotate classes
    'text-rotate',
    
    // Diff classes
    'diff',
    'diff-item-1',
    'diff-item-2',
    'diff-resizer',
    
    // Hover gallery classes
    'hover-gallery',
    
    // Hover 3D card classes
    'hover-3d',
    
    // Calendar classes
    'calendar',
    'picker-calendar',
    
    // Fieldset classes
    'fieldset',
    
    // Label classes
    'label',
    'label-text',
    'label-text-alt',
    'floating-label',
    
    // Filter classes
    'filter',
    
    // Validator classes
    'validator',
    'validator-hint',
    
    // Theme controller classes
    'theme-controller',
    
    // Base color classes (for theme support)
    'bg-base-100',
    'bg-base-200',
    'bg-base-300',
    'text-base-content',
    'text-base-content/70',
    'text-base-content/50',
    'border-base-300',
    
    // Justify classes for card-actions
    'justify-start',
    'justify-center',
    'justify-end',
    
    // Shadow classes
    'shadow-sm',
  ],
}
