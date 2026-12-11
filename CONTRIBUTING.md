# 🤝 Contributing to the Ultimate VLSI Roadmap

[⬅️ Back to the Roadmap](README.md)

Thanks for helping make this guide better! 💖 The most useful additions usually come from people who are learning the material right now and notice a gap. A fixed link or one good interview question really does help the next person.

## ✨ Ways to Contribute

- 🔗 **Fix broken or outdated links**
- 📚 **Suggest a resource** (course, playlist, book, tool, or open-source project)
- ❓ **Add interview questions** to [`docs/interview-questions.md`](docs/interview-questions.md)
- 🔤 **Add glossary terms** to [`docs/glossary.md`](docs/glossary.md)
- 🇧🇩 **Share local insight** about the Bangladeshi VLSI industry, universities, or hiring
- 🧪 **Add a hands-on example** to [`examples/`](examples/), such as an SPI master, AXI-Lite slave, or UVM testbench (see [examples/README](examples/README.md#-contributing-examples))
- 📋 **Improve a cheat sheet** in [`docs/cheatsheets/`](docs/cheatsheets/)
- 🧭 **Expand a specialization** in [`docs/specializations.md`](docs/specializations.md)
- 📚 **Add a book** to [`docs/bookshelf.md`](docs/bookshelf.md)
- ✏️ **Fix typos or unclear explanations**

## 🗂️ Where Things Go

| You're adding... | Put it in |
|:--|:--|
| A video/course for a core stage | `README.md`, in that stage's ▶️/🌐 list |
| A book | `docs/bookshelf.md` (and the stage, if it's a ⭐ must-read) |
| A niche or non-core area | `docs/specializations.md` |
| Runnable code | `examples/NN-name/` + add it to `EXAMPLES` in `examples/Makefile` |
| Syntax / command reference | `docs/cheatsheets/` |
| Interview question | `docs/interview-questions.md` |

## ✅ Resource Guidelines

Before adding a resource, please check that it is:

1. 🆓 **Free or widely accessible** (paid books are OK if they're standard references)
2. 🎯 **Relevant** to a specific stage of the roadmap
3. 🕰️ **Current**: not superseded by a newer tool or edition (e.g., use LibreLane rather than the original OpenLane)
4. 🧼 **Not spam**: no affiliate links or low-effort content
5. 🔁 **Not a duplicate** of something already listed

## 🛠️ How to Submit

```mermaid
flowchart LR
    A["🍴 Fork"] --> B["🌿 Branch"]
    B --> C["✏️ Edit"]
    C --> D["👀 Preview on GitHub"]
    D --> E["📬 Open PR"]
    E --> F["💬 Review"]
    F -->|"changes requested"| C
    F --> G(["✅ Merge"])

    classDef you fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef us fill:#b45309,stroke:#fbbf24,color:#fff
    classDef done fill:#15803d,stroke:#4ade80,color:#fff
    class A,B,C,D,E you
    class F us
    class G done
```

1. 🍴 Fork the repository
2. 🌿 Create a branch: `git checkout -b add-new-resource`
3. ✏️ Make your changes and follow the existing formatting (emoji + bold + short description)
4. 🧪 For examples, run `make -C examples` locally and make sure every testbench prints `PASS`
5. 👀 Preview the Markdown on GitHub (your fork's branch view) to check that tables, `<details>` blocks, and Mermaid diagrams render. Mermaid is picky: wrap labels containing `/`, `&`, `:` or parentheses in double quotes.
6. 📬 Open a Pull Request describing **what** you changed and **why**. A link-check workflow runs on every PR that touches Markdown.

## 🎨 Style Notes

- One emoji at the start of list items and headings is enough. Don't overdo it.
- Format books as 📘 *Title*, Author(s), and mark must-reads with ⭐
- Keep descriptions short (one line), and write the way you'd explain it to a junior colleague: concrete and honest, no marketing language
- Section anchors use explicit `<a id="..."></a>` tags. If you add a new section, add one too.

## 📜 Licensing

By contributing, you agree that your text and figures are released under [CC BY 4.0](LICENSE-DOCS) and your code under the [MIT License](LICENSE-CODE), the same terms as the rest of the project.

Thank you! 🚀

<div align="center">

[⬅️ Back to the Roadmap](README.md)

</div>
