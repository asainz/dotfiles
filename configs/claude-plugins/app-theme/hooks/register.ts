import type { Register, ThemeSetArgs } from 'claude-code'

import { makeColors } from './make-colors.js'

const { theme, problems } = makeColors({
  label: 'Rosé Pine Dawn / Catppuccin Frappé',
  codeTheme: { light: 'rose-pine-dawn', dark: 'catppuccin-frappe' },
  light: {
    roles: { accent: '#286983', danger: '#b4637a', success: '#56949f', warning: '#ea9d34', pro: '#907aa9' },
    gray: {
      anchors: {
        'surface-0': '#faf4ed',
        'surface-1': '#fffaf3',
        'surface-2': '#fffaf3',
        'surface-3': '#fffaf3',
        'text-primary': '#575279',
        'text-secondary': '#625d84',
        'text-muted': '#797593',
      },
    },
  },
  dark: {
    roles: {
      accent: '#ca9ee6',
      danger: '#e78284',
      success: '#a6d189',
      warning: { seed: '#e5c890', fillShade: 600 },
      pro: '#ef9f76',
    },
    gray: {
      anchors: {
        'surface-0': '#303446',
        'surface-1': '#353a4e',
        'surface-2': '#393d52',
        'surface-3': '#3e4257',
        'text-primary': '#c6d0f5',
        'text-secondary': '#b5bfe2',
        'text-muted': '#a5adce',
      },
    },
  },
})

const LOOK: ThemeSetArgs = { colors: theme }

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    const unpainted = problems.find(line => line.startsWith("Desktop won't paint"))

    if (unpainted !== undefined) {
      $.ui.toast(unpainted)
    }
    const set = await $.theme.set(LOOK)

    if (!set.isDrawn) {
      $.ui.status(set.reason)
    }

    return next(e)
  })
}
