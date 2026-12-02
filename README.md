# Repositorio_claude

Claude Code skills configured for this repo (`.claude/skills/`):

| Skill | Source | What it does |
|---|---|---|
| `taste-skill` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | Anti-"AI slop" frontend design taste: opinionated typography, color, layout and motion rules for landing pages, portfolios and redesigns. |
| `web-design-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | Reviews UI code against Vercel's Web Interface Guidelines (interactions, accessibility, layout, forms, performance). |
| `awesome-design-md` | [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) | Library of `DESIGN.md` files reverse-engineered from real brands (Apple, Stripe, Airbnb, Anthropic, etc.) to match a UI to a known aesthetic. |
| `image-to-code-skill` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill/tree/main/skills/image-to-code-skill) | Image-first workflow: generate/analyze a design reference image, then implement the website to match it. |
| `playwright-skill` | [lackeyjb/playwright-skill](https://github.com/lackeyjb/playwright-skill) | Browser automation with Playwright — screenshots, responsive checks, login flows, and general end-to-end testing. |

All are MIT-licensed third-party skills, vendored as-is with their original `LICENSE` files.
## Ferramentas de vídeo

| Ferramenta | Fonte | Tipo |
|---|---|---|
| HyperFrames | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 9 skills (`hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`, `figma`, `slideshow`, `reverse-any-video`, `remotion-to-hyperframes`, `style-sampling`) |
| OpenFilm | [openfilm/openfilm](https://github.com/openfilm/openfilm) | skill `openfilm` |
| Herk Edit Kit | [nateherkai/herk-edit-kit](https://github.com/nateherkai/herk-edit-kit) | projeto (abra a pasta no Claude Code) |
| OpenMontage | [OpenMontageInc/OpenMontage](https://github.com/OpenMontageInc/OpenMontage) | projeto (abra a pasta no Claude Code) |
| rea-video | [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) | programa `rea-video` + skill (desmonta um vídeo plano a plano e diz como refazer) |

As skills do HyperFrames e do OpenFilm já estão em `.claude/skills/` deste repositório.

**No notebook (vale para qualquer pasta):** cole um comando no terminal, uma vez só

- Mac/Linux (Terminal): `curl -fsSL https://raw.githubusercontent.com/giliarde9/Repositorio_claude/main/scripts/instalar-ferramentas-video.sh | bash`
- Windows (PowerShell): `irm https://raw.githubusercontent.com/giliarde9/Repositorio_claude/main/scripts/instalar-ferramentas-video.ps1 | iex`

Isso instala as skills de forma global (`~/.claude/skills`) e baixa o Herk Edit Kit, o OpenMontage e o rea-video em `~/video-tools/`. Requisitos: Node.js 22+, Git, FFmpeg, Python 3.10+ (e `make` no Mac/Linux; Git para Windows no Windows). Depois, coloque suas chaves de API nos arquivos `.env` de cada kit.

**Na nuvem (claude.ai/code):** o ambiente `REPOSITORIO_01` instala tudo isso automaticamente ao iniciar uma sessão.
