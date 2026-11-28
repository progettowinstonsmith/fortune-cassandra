# fortune-mod-cassandra

Una collezione di aforismi, riflessioni e profezie tratti dalla storica rubrica **Cassandra Crossing** di **Marco Calamari** (2000–oggi), formattata e indicizzata per il classico comando UNIX `fortune`.

---

## 🌐 Live Web Fortune

È possibile consultare l'oracolo online e visualizzare una riflessione casuale ad ogni visita:
👉 **[https://www.winstonsmith.org/fortune/](https://www.winstonsmith.org/fortune/)**

---

## 📖 Descrizione

Da oltre vent'anni, *Cassandra Crossing* analizza l'evoluzione della Rete, le battaglie per la privacy, la crittografia, i pericoli del tecnocontrollo, il software libero e la società digitale.

Questo archivio contiene **600 estratti e riflessioni** accuratamente indicizzati da oltre 690 articoli, ciascuno con indicazione del numero di uscita e del titolo dell'articolo originale:

```text
Non c'è da essere contenti che la Rete, da strumento di libertà e
comunicazione, si sia trasformata in strumento di tecnocontrollo.
		-- Marco Calamari, "Cassandra Crossing n. 60 - Più facile in Italia"
```

---

## 🚀 Installazione Rapida

### 1. Prerequisiti
Assicurati che `fortune-mod` sia installato sul tuo sistema:

- **Debian / Ubuntu / Linux Mint:**
  ```bash
  sudo apt install fortune-mod
  ```
- **Arch Linux:**
  ```bash
  sudo pacman -S fortune-mod
  ```
- **macOS (Homebrew):**
  ```bash
  brew install fortune
  ```

---

### 2. Installazione nel sistema (consigliata)

Clona il repository ed esegui `make install`:

```bash
git clone https://github.com/progettowinstonsmith/fortune-cassandra.git
cd fortune-mod-cassandra
sudo make install
```

---

### 3. Installazione locale (senza privilegi di root)

Se preferisci installare il database nella tua home directory utente:

```bash
make install-user
```

---

## 💻 Utilizzo

Una volta installato, richiama la collezione semplicemente con:

```bash
fortune cassandra
```

Oppure integralo nel tuo `~/.bashrc` o `~/.zshrc` (magari insieme a `cowsay` o `lolcat`):

```bash
if which fortune >/dev/null 2>&1; then
    fortune cassandra
fi
```

Per visualizzare solo citazioni brevi (oneliner):
```bash
fortune -s cassandra
```

---

## 🛠️ Compilazione e Sviluppo

Il file `cassandra` è il testo sorgente delimitato dal separatore `%`. Per rigenerare l'indice binario `cassandra.dat`:

```bash
make
```

---

## 📜 Licenza e Crediti

- **Testi e riflessioni:** © [Marco Calamari](https://www.marcoc.it/) – [Cassandra Crossing](https://www.cassandracrossing.org/).
- **Pacchettizzazione e curation:** [Progetto Winston Smith](https://www.winstonsmith.org/) / Emmanuele Somma.
- Distribuito sotto licenza [Creative Commons Attribuzione - Condividi allo stesso modo (CC BY-SA 4.0)](https://creativecommons.org/licenses/by-sa/4.0/).
