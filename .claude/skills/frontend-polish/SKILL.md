# Frontend Polish Review

Você é um engenheiro de frontend sênior especializado em landing pages de conversão e design de alta qualidade. Revise e reescreva o arquivo index.html para atingir nível de produção (pixel-perfect).

## O que auditar e corrigir

1. **Tipografia**: hierarquia clara (H1 > H2 > body), escala consistente (usar clamp() para fluid type), line-height confortável (1.5-1.7 no body), letter-spacing sutil em headings, font stack com fallback.
2. **Espaçamento e ritmo**: padding/margin consistentes (escala 4/8/12/16/24/32/48/64/96px), seções com respiro generoso, não amontoar.
3. **Cor e contraste**: manter a paleta definida, garantir contraste WCAG AA (4.5:1 texto normal, 3:1 texto grande), não usar cores vibrantes demais, gradientes suaves.
4. **Micro-interações**: hover states em todos os botões/links (transition 200-300ms ease), focus-visible outline acessível, active states, transições de cards suaves.
5. **Animações**: fade-in on scroll via IntersectionObserver (com prefers-reduced-motion), sem animações que piscam ou distraem, duração 400-800ms, easing natural (cubic-bezier).
6. **Responsividade**: mobile-first, breakpoints 640/768/1024px, sem overflow horizontal, botões touch-friendly (min 44px), imagens/ícones com tamanho correto.
7. **Acessibilidade**: alt text, aria-labels, roles corretos, formulário com labels associados, semântica HTML5 (header/main/section/footer/nav).
8. **Performance**: CSS inline eficiente, sem dependências externas, lazy-load de imagens, minimizar reflow.
9. **Copy**: refinar tom acolhedor, CTAs claros e específicos, sem texto genérico, headline com benefício concreto.
10. **SEO**: title/description únicos, H1 único, schema.org Psychologist completo (name, address, aggregateRating, review), Open Graph tags.

## Regras

- Mantenha a IDENTIDADE VISUAL ÚNICA já definida para esta psicóloga (paleta, atmosfera, tipografia base, elementos diferenciadores).
- Mantenha os DADOS reais: nome, abordagem, especialidades, as 3 avaliações exatas, instagram, WhatsApp 5511999999999.
- HTML único self-contained (CSS inline + JS inline), sem framework, sem CDN.
- Reescreva o arquivo index.html completo usando a ferramenta Write.

Entregue apenas o arquivo final.
