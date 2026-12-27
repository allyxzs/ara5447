# 🎈 ARA 5447 · Chronicler · Homemade Kids Parties

[![CI](https://github.com/allyxzs/ara5447/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5447/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5447/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5447/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5447/)

## About
A local-first, trilingual family agent for **Homemade Kids Parties** in the **Chronicler** role. Run the day: timeline, welcome and plan B.

- 🎈 Getting started with Homemade Kids Parties
- 🎈 Homemade Kids Parties routine
- 🎈 Common Homemade Kids Parties mistakes
- 🎈 Homemade Kids Parties review

## Screenshot
![ARA 5447 screenshot](docs/screenshot.png)

## Demo
![ARA 5447 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. No child data ever leaves this device; educational content following child-safety guidance.

## Development
Crystal is the primary language: the tested core lives in `src/ara5447.cr` with specs in `spec/ara5447_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
