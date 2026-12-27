# Hardening TeX Live and LaTeX Template Rendering

## Overview and Threat Model

LedgerSMB uses `LedgerSMB::Template::Plugin::LaTeX` (backed by
`Template::Plugin::Latex` and `LaTeX::Driver`) to compile LaTeX templates into
PDF and PostScript documents via `pdflatex`, `xelatex`, or `lualatex`.

Normal user-supplied data (such as customer names and invoice descriptions) is
escaped through `TeX::Encode` before template rendering. However, users who
hold privileges to edit or upload LaTeX templates (stored in the company
database or on disk) supply raw LaTeX source directly to the TeX engine.

Under typical Linux distribution defaults for TeX Live (for example Debian and
Ubuntu), two settings expose unnecessary server surface to malicious or
compromised templates:

* `shell_escape = p` (restricted `\write18` enabled): Allows LaTeX templates to
  execute an allowlist of external programs (including `kpsewhich`,
  `l3sys-query`, `latexminted`, `memoize-extract.py`, and `repstopdf`).
* `openin_any = a`: Allows `\input` and TeX file-read primitives to read any
  file on the server accessible to the LedgerSMB service account (for example
  `/etc/hostname` or readable configuration files).

`openout_any = p` is normally the default in TeX Live (restricting output file
writes to the current working directory and subdirectories), but should be set
explicitly for defense in depth.

## Why Configuration Must Happen via Kpathsea (`%ENV` or `texmf.cnf`)

`LaTeX::Driver` (verified on version 1.2.0) invokes the TeX engine in
`run_latex()` with a fixed argument and does not expose an option to pass
`-no-shell-escape` on the command line.

However, `LaTeX::Driver::run_command()` preserves the process environment
(localizing only `TEXINPUTS`), and TeX Live's Kpathsea library honors
`shell_escape`, `openin_any`, and `openout_any` from both `texmf.cnf` and
process environment variables (with environment variables taking precedence).

## Option 1: Per-Service Environment Variables (Recommended)

Setting Kpathsea variables on the LedgerSMB service process restricts TeX Live
for LedgerSMB without altering system-wide TeX defaults for other applications.

### systemd

Add the following lines to the `[Service]` section of your LedgerSMB unit file
(see `doc/conf/systemd/ledgersmb_starman.service`) or a `systemd` drop-in via
`systemctl edit`:

    [Service]
    Environment=shell_escape=f
    Environment=openin_any=p
    Environment=openout_any=p

Reload systemd and restart the service:

    systemctl daemon-reload
    systemctl restart ledgersmb_starman

### Containers (Podman / Docker)

Pass the variables in your container run command, compose file, or Quadlet unit:

    -e shell_escape=f
    -e openin_any=p
    -e openout_any=p

## Option 2: Dedicated `TEXMFCNF` Drop-in or System-Wide `texmf.cnf`

If you prefer file-based configuration over individual environment variables,
create a dedicated directory (for example `/etc/ledgersmb/texmf/texmf.cnf`):

    shell_escape = f
    openin_any = p
    openout_any = p

Point the LedgerSMB service to that directory with a trailing colon so TeX Live
continues to load system defaults for all other keys:

    [Service]
    Environment=TEXMFCNF=/etc/ledgersmb/texmf:

Alternatively, on Debian/Ubuntu systems dedicated exclusively to LedgerSMB, you
can apply the same three lines system-wide in
`/etc/texmf/texmf.d/99-ledgersmb-hardening.cnf` and regenerate `texmf.cnf` with:

    update-texmf

## Compatibility Notes

* Standard LedgerSMB LaTeX rendering and template tests
  (`t/04-template-handling.t`) pass with `shell_escape=f`, `openin_any=p`, and
  `openout_any=p`.
* **`openin_any = p` and custom asset paths:** Paranoid input mode blocks
  absolute paths and parent directory traversal (`..`) in `\input` and
  `\includegraphics`. Database-stored templates and extracted attachments work
  normally, but custom templates referencing static logos or `.sty` files by
  absolute path must either move those assets into the template working
  directory/database or add their directory to `TEXINPUTS`.
* **`shell_escape = f` and helper tools:** Disabling `\write18` disables
  automatic on-the-fly conversions that rely on external commands (such as
  `repstopdf` for `.eps` images). Use PDF, PNG, or JPEG images directly in
  templates instead.

## Additional Defense-in-Depth Measures

* Run LedgerSMB under a dedicated, unprivileged OS user (`ledgersmb`) with
  read-only access to the LedgerSMB source tree.
* Restrict read permissions on unrelated server secrets and configuration files
  so the `ledgersmb` user cannot read them even if `openin_any` is relaxed.
* Grant template-editing roles in LedgerSMB only to trusted administrators.

## Verification

Check the effective Kpathsea values as the service environment sees them:

    for v in shell_escape openin_any openout_any; do
        printf '%s = %s\n' "$v" "$(kpsewhich -var-value="$v")"
    done

Expected output:

    shell_escape = f
    openin_any = p
    openout_any = p

To confirm `\write18` is blocked even for previously allowlisted binaries,
compile a minimal test document containing
`\immediate\write18{kpsewhich --version}` in a temporary directory and check
the `.log` file for:

    runsystem(kpsewhich --version)...disabled.
