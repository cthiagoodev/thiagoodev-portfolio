---
trigger: glob
globs: "apps/web/lib/**/*.dart"
description: "Diretrizes de componentização SOLID em Flutter Web: prefira classes Widget dedicadas a métodos _build para blocos com escopo definido."
---

# Flutter Widget Design & Componentization

Diretriz obrigatória para construção de UI em `apps/web`:

1. **Prefira Widgets dedicados a métodos `Widget _build...()`**:
   - Todo componente denso, reutilizável ou com escopo visual/semântico definido (ex.: seções, cards, headers, footers, empty states, barras de navegação) deve ser extraído para uma classe `StatelessWidget` ou `StatefulWidget` própria.
   - Evite métodos privados que retornam `Widget` carregando árvore complexa ou lógica de apresentação.

2. **SOLID na árvore de widgets**:
   - **Responsabilidade única (SRP)**: cada widget resolve um único bloco visual/comportamental.
   - **Inversão de dependência / acoplamento mínimo**: widgets recebem dados e callbacks (`onTap`, `onOpenUrl`, etc.) explicitamente via construtor (com campos `final` declarados **antes** do construtor).

3. **Quando métodos que retornam `Widget` são aceitáveis**:
   - Apenas para auxiliares triviais e sem estado/escopo complexo: espaçamentos (`SizedBox`), bordas/divisores simples ou `itemBuilder` de `ListView` que delega imediatamente para um Widget Card separado.
