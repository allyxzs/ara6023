# Cronista de Serviços Públicos · ARA 6023

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6023/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6023/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cronista de Serviços Públicos logo">

**Diário de prazos de documentos e contas.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Diário de prazos de documentos e contas. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Escreva o diário da cidade enquanto está quente: a lojinha nova da esquina, a linha de ônibus que mudou e o conserto que você agradecerá no mês que vem.
- A burocracia encolhe quando protocolos, prazos e comprovantes moram num lugar só, no seu aparelho e de mais ninguém.
- Progresso é informação, não pressão: uma semana de cidade mais lenta é dado para o plano, e a vida real dita o ritmo antes de qualquer prazo. Para decisões de saúde ou emergência, procure profissional habilitado ou serviços de emergência.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seus vizinhos, sua casa ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60230> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Eventos da cidade a registrar (serviços e protocolos)** = `72.0`
- **Já registradas** = `18.0`
- **Registradas por semana** = `3.0`
- **Semanas da retrospectiva** = `10.0`

Saídas:

- **Falta registrar**: `54.0`
- **Necessário por semana**: `5.4`
- **Projeção de registradas**: `48.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara6023 demo
Public Services Chronicler
{"agent": "ara6023", "name": "Public Services Chronicler", "inputs": [72.0, 18.0, 3.0, 10.0], "result": [54.0, 5.4, 48.0, 25.0]}
$ ./bin/ara6023 calculate 72.0 18.0 3.0 10.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara6023","port":60230}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. A burocracia encolhe quando protocolos, prazos e comprovantes moram num lugar só, no seu aparelho e de mais ninguém.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (60xx · Bairro, Cidade & Vida Urbana).
