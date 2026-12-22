# 🖥️ Automação de Inventário de Rede em PowerShell

Projeto prático de automação para coleta de informações e diagnóstico de máquinas Windows em rede, evoluindo de relatórios estruturados em **CSV** até um **painel visual em HTML** com atualização automática.

Desenvolvido como extensão do ambiente [`homelab-corporativo`](https://github.com/lucasslvsantanal/homelab-corporativo) (Windows Server 2022 / Active Directory `CORP`).

## 🎯 Objetivo
Automatizar a rotina de inventário e checagem rápida de hosts (sistema operacional, espaço em disco, memória e status), aplicando boas práticas de administração de sistemas e segurança (menor privilégio e uso de CIM/WinRM).

## 🗺️ Roadmap de Evolução
* [ ] **V1 — Base (CSV):** Coleta local de dados no `DC-CORPORATIVO` e exportação para arquivo `.csv` via `Export-Csv`.
* [ ] **V2 — Visual (HTML):** Geração de página `painel.html` com CSS embutido e alertas visuais de status (ex.: espaço em disco).
* [ ] **V3 — Rede & Automação:** Coleta remota em estação Windows no domínio (`WinRM` / `Get-CimInstance`) e execução agendada pelo Agendador de Tarefas do Windows.

## 📂 Estrutura do Repositório
```text
inventario-rede-powershell/
├── scripts/          # Scripts PowerShell (.ps1) das versões V1, V2 e V3
├── output/           # Pasta local para relatórios gerados (ignorada pelo Git)
├── docs/evidencias/  # Capturas de tela dos testes e do painel HTML
├── .gitignore        # Regras para não subir dados locais/sensíveis
└── README.md
